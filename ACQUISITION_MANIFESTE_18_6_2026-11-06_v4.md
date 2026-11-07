# Acquisition du manifeste iPhone 12 / iOS 18.6 — révision 4

## Résumé

Le manifeste de référence iOS 18.6 / 22G86 a été récupéré directement sur le CDN Apple et lu localement. Acquisition partielle par requêtes HTTP Range : 212 122 octets transférés, sans télécharger l'archive entière de 9 176 540 044 octets. Aucun téléphone connecté, aucune restauration ni exécution de firmware.

## Observations

### Origine et transfert

L'adresse a été relevée depuis le lien de téléchargement de la [page IPSW.me](https://ipsw.me/install/iPhone13%2C2/22G86/), puis interrogée directement avec curl sur HTTPS :

https://updates.cdn-apple.com/2025SummerFCS/fullrestores/082-99901/06D1A8BD-92D3-4AB1-93C3-9C084B713E7F/iPhone13%2C2%2CiPhone13%2C3_18.6_22G86_Restore.ipsw

**Confirmée par analyse locale des réponses réseau :** HEAD HTTP 200, taille 9 176 540 044 octets, plages acceptées. Chaque requête partielle a reçu HTTP 206 avec Content-Range correspondant exactement à la plage et à la taille attendues. Le script refuse une réponse complète ou une plage différente et borne chaque récupération à 32 Mio. Le nom et l'adresse sont issus d'une source secondaire ; les octets ont été récupérés sur le domaine Apple avec la validation TLS standard de curl.

L'en-tête Apple annonce SHA-256 `6296aea1eda06c7f5b0a511f326d0a28bf87d5fd0687f1763c40cd073335994d`, conforme à la valeur IPSW.me. **Ce n'est pas une empreinte de l'archive calculée localement** : seul un téléchargement complet permettrait cette vérification.

### Identification interne

**Confirmée par analyse locale**, dans BuildManifest.plist :

| Champ | Valeur |
|---|---|
| ProductVersion | 18.6 |
| ProductBuildVersion | 22G86 |
| SupportedProductTypes | iPhone13,2 ; iPhone13,3 |
| Taille décompressée du manifeste | 995 588 octets |
| SHA-256 local du manifeste | 72409C16E9FED682D696BE04C3FACB3A18380E686607A9D8ADEDF27E428BD8D9 |
| CRC32 calculé / table ZIP | 3084727026 / 3084727026, identiques |

Le contrôle CRC vérifie la cohérence avec la table ZIP, pas l'authenticité cryptographique Apple. Les signatures IMG4 et l'intégrité complète IPSW n'ont pas été vérifiées.

### Composants référencés

Les identités Customer comportent les classes `d53gap` et `d53pap`, chacune avec variantes Erase et Update. Les identités Research sont conservées dans l'export ; leur présence ne signifie pas que le téléphone possédé soit un Security Research Device ni qu'il puisse utiliser un noyau Research.

| Entrée du manifeste | Chemin référencé |
|---|---|
| OS | 043-18510-100.dmg.aea |
| Cryptex1,SystemOS | 043-18969-100.dmg.aea |
| KernelCache, Customer | kernelcache.release.iphone13 |
| RestoreRamDisk, Erase | 043-19142-100.dmg |
| RestoreRamDisk, Update | 043-19520-100.dmg |

**Confirmée par analyse locale :** ces chemins figurent dans le manifeste. Ils ne constituent pas encore un inventaire des fichiers internes aux images système. CoreGraphics, PDFKit et FontParser n'ont pas été extraits de cette version ; leurs UUID et leur correspondance à des CVE restent inconnus.

### Estimation passive des ressources

Lecture de `entries.json` uniquement, sans extraction des entrées :

| Image | Taille déclarée ZIP | Taille lisible |
|---|---:|---:|
| OS (`043-18510-100.dmg.aea`) | 6 979 321 856 octets | 6,50 Gio |
| Cryptex1,SystemOS (`043-18969-100.dmg.aea`) | 1 677 721 600 octets | 1,56 Gio |
| Total des deux conteneurs AEA | 8 657 043 456 octets | 8,06 Gio |

Au relevé du 6 novembre 2026, le volume E: indiquait 20 196 208 640 octets libres (18,81 Gio). Ces tailles sont les valeurs déclarées par l'index ZIP ; elles ne prédisent pas la taille d'éventuelles données transformées et ne valident ni l'accès au contenu ni son authenticité. Aucun conteneur AEA n'a été ouvert, déchiffré ou extrait.

## Preuves et reproductibilité

Répertoire : `manifest_18_6_2026-11-06T11-30-34-772Z` dans le projet.

- `BuildManifest.plist` : octets décompressés du manifeste.
- `central_directory.bin`, `tail.bin`, `manifest_local_header.bin`, `manifest_compressed.bin` : fragments reçus.
- Fichiers `.headers.txt` associés : en-têtes des réponses partielles.
- `entries.json` : inventaire des entrées ZIP, sans extraction système.
- `acquisition.json` : plages et périmètre du premier transfert.
- `integrite_manifeste.json` : CRC32 vérifié après acquisition et empreinte SHA-256 locale.
- `identification.json`, `composants.json` : champs d'identification et composants extraits.

Le premier acquisition.json indiquait à juste titre que le CRC n'avait pas encore été vérifié au moment de sa création ; le résultat positif ultérieur est dans integrite_manifeste.json. Le script `lire_manifeste_18_6.cjs` a depuis été complété pour inclure ce contrôle dans les prochaines acquisitions. Il crée toujours un nouveau répertoire horodaté, sans remplacer les preuves.

Le contrôle d'identité XML a été réalisé dans PowerShell. L'export d'identification initial concatène les deux valeurs SupportedProductTypes dans son champ texte ; le tableau ci-dessus les sépare selon les éléments string du manifeste. Le manifeste original demeure la preuve de référence.

## Interprétation

Une référence matérielle/logicielle correspondant à l'iPhone12 déclaré est maintenant identifiée à partir d'octets récupérés chez Apple. Ce point constitue un progrès par rapport à la simple identification d'un nom de téléchargement.

Il reste impossible de déduire de ce manifeste qu'un PDF provoquera un arrêt d'application, un redémarrage ou une élévation de privilèges. Aucun de ces comportements n'a été testé. La compatibilité d'un jailbreak public A14 / 18.6 demeure non établie.

## Limites

Archive complète non téléchargée ni hachée. Images `.aea` non déchiffrées ou montées. Aucun binaire CoreGraphics 18.6 lu. L'espace libre initial du disque E était 20 253 478 912 octets : le téléchargement et l'extraction d'images complètes nécessiteraient une nouvelle estimation d'espace.

L'essai préalable Invoke-RestMethod sur l'API IPSW.me a échoué avec « Stream was too long » ; cette réponse n'a pas servi de preuve. Le transfert borné curl a ensuite réussi. Aucun réglage réseau ou système changé.

## Prochaine action

À partir de `entries.json`, estimer séparément les tailles des deux images système et identifier une méthode de lecture AEA disponible avant de télécharger plusieurs gigaoctets. Extraire ensuite uniquement les composants nécessaires à la comparaison PDF/polices, en conservant les empreintes et la provenance. Aucune génération de document de déclenchement n'est nécessaire.
