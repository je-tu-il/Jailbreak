# Vérification hors appareil — 6 novembre 2026, révision 3

## Résumé

Poursuite autonome après instruction « Fait » : vérifier les sources et les composants locaux sans produire de PDF de déclenchement. Ce rapport conserve les matrices v1/v2 et les fichiers d'origine. Aucun téléphone n'a été connecté, modifié ou soumis à un document de test.

## Observations locales

**Confirmée par analyse locale.** Lecture indépendante de LC_UUID dans les deux Mach-O CoreGraphics actuels, justifiée par la contradiction des rapports. Il ne s'agit pas d'une nouvelle comparaison de symboles ni d'une preuve d'exécution.

| Fichier | UUID directement lu | SHA-256 |
|---|---|---|
| extracted_27_0/CoreGraphics | CF583D9C-9E49-3959-8C09-1E7141C57781 | F913D22FEB4429853DF87D1D601129E3870D3659B01ACF2B19C536530604B254 |
| extracted_27_2/CoreGraphics | 314A6344-864D-33EB-8A8C-F8279D3014C8 | F6B5CCF33D9A17137788AC680B69567ACED5485FC11E7E8B923D1BE3CAED098E |

Les UUID de la transmission correspondent aux fichiers actuels. Les UUID 7C28A615-ABF7-4DCB-82B9-BF1F2CB91345 et 418A84E5-A935-45BB-BEF3-31726BD24C5D du rapport antérieur ne correspondent pas à ces deux fichiers : **contredite par les données**, si l'affirmation porte sur ces mêmes fichiers. Leur provenance réelle reste **non établie** ; ne pas conclure qu'ils ont nécessairement été inventés.

Le script verifier_uuid_coregraphics.ps1 conserve les empreintes et les résultats dans un nouveau JSON horodaté. Il vérifie les bornes des commandes Mach-O et n'exécute pas le binaire. Observation obtenue par PowerShell, sans désassemblage ni résultat REA. Aucun outil REA n'est connecté dans cette session ; le lanceur rea n'est pas présent. Aucune installation ou modification de configuration n'a été entreprise.

**Confirmée par analyse locale.** Aucune archive nommée avec 22G86 trouvée dans le projet. Les seuls résultats d'inventaire retrouvés sont ceux de la reprise ; les CSV de symboles originaux restent absents ici. Le contenu interne des archives non nommées 22G86 n'a pas été réaudité.

## Observations documentaires : PDF et composants

| Élément | Ce qui est vérifié | Ce qui reste inconnu |
|---|---|---|
| CoreGraphics / PDF | [Apple 26.7.2, 26 octobre 2026](https://support.apple.com/en-us/149227) attribue à CVE-2026-112610/112611 des corruptions mémoire lors du traitement PDF | Présence du défaut sur 18.6 et correspondance avec les symboles locaux |
| FontParser | [Apple 18.7.1, 29 septembre 2025](https://support.apple.com/en-us/125327) documente CVE-2025-43400, écriture hors limites lors du traitement d'une police | Conditions de déclenchement, lecteur concerné, applicabilité exacte sur 22G86 |
| Conséquence appareil | Aucun test ni journal de crash de notre iPhone 12 disponible | Arrêt d'application, redémarrage système et reproductibilité non établis |

Les correctifs ci-dessus sont **confirmés par une source primaire**. L'hypothèse qu'une police embarquée dans un document atteigne un composant vulnérable ne permet pas, à elle seule, d'établir un déclenchement PDF concret. Ni l'UUID ni le nom d'un symbole ne constituent une preuve de vulnérabilité.

## Observations documentaires : questions restantes traitées directement

### dyld / CVE-2026-20700

La [publication d'iVerify](https://iverify.io/blog/darksword-ios-exploit-kit-explained), consultée le 6 novembre 2026, cite un correctif 26.3 dans son tableau sans donner de version 18 correspondante. Elle indique aussi les limites et l'instabilité observées lors de ses propres essais sous 18.6.x. Ce sont des observations des chercheurs, pas des essais de notre appareil. Sa recommandation globale de version à jour ne prouve pas quel correctif dyld précis une build 18 contient.

Conclusion : **non établie**, version exacte de rétroportage dyld vers 18. Ne pas remplir arbitrairement ce champ par 18.7.5 ou 18.7.6. La question a été examinée directement ; aucune transmission à une autre IA n'est nécessaire pour poursuivre.

### CVE-2025-43512 et CVE-2025-46285

NVD reste illisible dans l'outil ; les API CVE et fichiers du dépôt CVEProject essayés n'ont pas été récupérés. Les miroirs affichent des bornes divergentes, notamment 18.7 et 18.7.3 : [miroir 43512](https://vulnerability.circl.lu/vuln/CVE-2025-43512), [miroir 46285](https://vulnerability.circl.lu/vuln/CVE-2025-46285). Ils servent uniquement à repérer une incohérence à vérifier, pas à fixer la borne officielle. Les deux bornes incluraient 18.6, mais cette observation ne prouve ni le matériel affecté ni l'exploitabilité.

Conclusion conservée : **confirmée par une source primaire quant au correctif publié dans le bulletin 18.7.3** ; plage exacte et validation A14 **non établies** dans cette phase. Ne pas attribuer une preuve primaire à un miroir sans vérifier le registre d'origine.

## Préparation du firmware de référence iPhone 12

**Corroborée par une source secondaire fiable :** [IPSW.me, page iPhone13,2 / 22G86](https://ipsw.me/download/iPhone13%2C2/22G86/) donne :

- Nom : iPhone13,2,iPhone13,3_18.6_22G86_Restore.ipsw.
- Version/build : 18.6 / 22G86 ; sortie 29 juillet 2025.
- Taille affichée arrondie : 8,5 GiB, pas une taille exacte vérifiée.
- SHA-256 annoncé : 6296aea1eda06c7f5b0a511f326d0a28bf87d5fd0687f1763c40cd073335994d.
- État annoncé : non signé pour restauration au moment de la consultation.

L'empreinte n'a pas été calculée localement puisque le fichier n'est pas disponible. L'URL CDN Apple exacte, les en-têtes, la taille exacte et le manifeste restent à authentifier. Aucun téléchargement de 8,5 GiB ni restauration n'a été lancé. Un firmware non signé peut servir de référence statique ; son acquisition ne promet pas un retour vers cette version sur téléphone.

## Interprétation

**Non établie :** capacité à produire un PDF qui fait planter l'iPhone 12 sous 18.6. Les preuves disponibles établissent des correctifs publiés et l'identité de deux binaires d'autres versions. Elles ne démontrent pas le comportement du lecteur PDF de l'appareil.

La distinction entre vulnérabilités documentées et jailbreak compatible reste inchangée. L'exposition documentée à des attaques WebKit n'établit aucun lien avec une entrée PDF. Aucun fichier de déclenchement n'a été généré ou exécuté.

## Limites

Firmware 18.6 absent, sources CVE d'origine partiellement inaccessibles, provenance des extractions non authentifiée, aucun journal de crash de l'appareil. Les autres fichiers et les anciennes sorties n'ont pas été recherchés hors du projet. Le lecteur PDF exact utilisé sur le téléphone n'est pas identifié.

## Prochaine action

Acquérir et authentifier une référence officielle 18.6 hors appareil, puis relever uniquement les métadonnées des composants PDF/polices pour une comparaison de versions. Le contenu interne et les signatures doivent être validés avant toute attribution de CVE aux binaires. L'analyse des documents et métadonnées existants reste possible sans mise à jour ni essai sur téléphone.
