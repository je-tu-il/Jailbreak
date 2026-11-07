# Journal — phase 4, 6 novembre 2026

- Demande : « Continue » ; acquisition de métadonnées officielles pour préparer la comparaison hors appareil.
- Source : lien CDN Apple obtenu depuis IPSW.me ; HEAD curl confirme taille exacte et empreinte annoncée.
- Acquisition réussie : 4 plages HTTP 206, 212 122 octets au total ; table ZIP et BuildManifest décompressé conservés dans manifest_18_6_2026-11-06T11-30-34-772Z.
- Résultat confirmé localement : ProductVersion 18.6, ProductBuildVersion 22G86, SupportedProductTypes iPhone13,2 et iPhone13,3 ; images système et noyaux référencés exportés.
- Intégrité du manifeste : SHA-256 local calculé ; CRC32 calculé identique à la table ZIP. Signatures Apple et archive complète non vérifiées.
- Script lire_manifeste_18_6.cjs exécuté avec succès puis enrichi d'un contrôle CRC pour les reprises ; ce contrôle a été exécuté séparément sur la première acquisition, résultat dans integrite_manifeste.json.
- Échec préalable API : Invoke-RestMethod n'a pas fourni de métadonnées exploitables ; aucun résultat déduit de cette tentative.
- Aucun téléchargement complet, montage d'image, restauration ou test téléphone. Aucun original ni rapport antérieur remplacé.
- Prochaine vérification : tailles des images, capacités de lecture AEA et espace requis avant acquisition de composants.
