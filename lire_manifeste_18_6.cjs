// Acquisition bornée des métadonnées ZIP publiques ; aucune extraction système.
const fs = require('fs');
const path = require('path');
const zlib = require('zlib');
const cp = require('child_process');
const url = 'https://updates.cdn-apple.com/2025SummerFCS/fullrestores/082-99901/06D1A8BD-92D3-4AB1-93C3-9C084B713E7F/iPhone13%2C2%2CiPhone13%2C3_18.6_22G86_Restore.ipsw';
const total = 9176540044;
const out = path.join(__dirname, 'manifest_18_6_' + new Date().toISOString().replace(/[:.]/g, '-'));
fs.mkdirSync(out);
const ranges = [];
function range(start, length, label) {
  if (!Number.isSafeInteger(start) || start < 0 || length < 1 || length > 32*1024*1024 || start+length>total) throw Error('Range outside bounds');
  const file = path.join(out, label + '.bin');
  const head = path.join(out, label + '.headers.txt');
  const r = cp.spawnSync('curl.exe', ['--silent','--show-error','--fail','--connect-timeout','10','--max-time','45','--max-filesize',String(length),'--range',`${start}-${start+length-1}`,'--dump-header',head,'--output',file,url], {encoding:'utf8',timeout:50000,windowsHide:true});
  if (r.status!==0) throw Error(`curl ${label}: ${r.stderr || r.error || r.status}`);
  const headers = fs.readFileSync(head,'utf8');
  if (!/HTTP\/\S+ 206\b/.test(headers) || !headers.toLowerCase().includes(`content-range: bytes ${start}-${start+length-1}/${total}`)) throw Error('Server did not honor exact range');
  const b=fs.readFileSync(file); if(b.length!==length) throw Error('Wrong response length');
  ranges.push({start,length,label}); return b;
}
function number(b, off) { const n=Number(b.readBigUInt64LE(off)); if(!Number.isSafeInteger(n)) throw Error('Unsafe ZIP64 number'); return n; }
const tailStart=total-131072;
const tail=range(tailStart,131072,'tail');
let eocd=-1;
for(let i=tail.length-22;i>=0;i--) if(tail.readUInt32LE(i)===0x06054b50 && i+22+tail.readUInt16LE(i+20)===tail.length){eocd=i;break;}
if(eocd<0) throw Error('EOCD missing');
let size=tail.readUInt32LE(eocd+12), offset=tail.readUInt32LE(eocd+16);
if(size===0xffffffff || offset===0xffffffff){
  if(eocd<20 || tail.readUInt32LE(eocd-20)!==0x07064b50) throw Error('ZIP64 locator missing');
  const zo=number(tail,eocd-12); const zb=(zo>=tailStart && zo+56<=total)?tail.subarray(zo-tailStart,zo-tailStart+56):range(zo,56,'zip64');
  if(zb.readUInt32LE(0)!==0x06064b50) throw Error('ZIP64 EOCD missing');
  size=number(zb,40); offset=number(zb,48);
}
const cd=range(offset,size,'central_directory');
const entries=[];
for(let p=0;p<cd.length;){
  if(cd.readUInt32LE(p)!==0x02014b50) throw Error('Invalid central directory');
  const nl=cd.readUInt16LE(p+28), xl=cd.readUInt16LE(p+30), cl=cd.readUInt16LE(p+32);
  let compressed=cd.readUInt32LE(p+20), uncompressed=cd.readUInt32LE(p+24), local=cd.readUInt32LE(p+42);
  const name=cd.toString('utf8',p+46,p+46+nl);
  for(let q=p+46+nl;q<p+46+nl+xl;){const id=cd.readUInt16LE(q), len=cd.readUInt16LE(q+2); if(id===1){let k=q+4; if(uncompressed===0xffffffff){uncompressed=number(cd,k);k+=8;} if(compressed===0xffffffff){compressed=number(cd,k);k+=8;} if(local===0xffffffff)local=number(cd,k);} q+=4+len;}
  entries.push({name,compressed,uncompressed,local,crc32:cd.readUInt32LE(p+16),method:cd.readUInt16LE(p+10),flags:cd.readUInt16LE(p+8)});
  p+=46+nl+xl+cl;
}
const entry=entries.find(x=>x.name==='BuildManifest.plist');
if(!entry || entry.flags&1 || entry.uncompressed>32*1024*1024) throw Error('Unsupported manifest');
const lh=range(entry.local,30,'manifest_local_header');
if(lh.readUInt32LE(0)!==0x04034b50)throw Error('Invalid local header');
const data=range(entry.local+30+lh.readUInt16LE(26)+lh.readUInt16LE(28),entry.compressed,'manifest_compressed');
const raw=entry.method===0?data:entry.method===8?zlib.inflateRawSync(data,{maxOutputLength:32*1024*1024}):null;
if(!raw || raw.length!==entry.uncompressed)throw Error('Invalid manifest size');
let crc=0xffffffff;
for(const value of raw){crc^=value;for(let i=0;i<8;i++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}
crc=(crc^0xffffffff)>>>0;
if(crc!==entry.crc32)throw Error('Manifest CRC32 mismatch');
fs.writeFileSync(path.join(out,'BuildManifest.plist'),raw);
fs.writeFileSync(path.join(out,'entries.json'),JSON.stringify(entries,null,2));
fs.writeFileSync(path.join(out,'acquisition.json'),JSON.stringify({url,totalBytes:total,ranges,downloadedBytes:ranges.reduce((n,r)=>n+r.length,0),manifest:entry,crc32Verified:true,scope:'Partial ZIP ranges; manifest CRC verified; not full IPSW authentication; signatures not verified'},null,2));
console.log(out);
