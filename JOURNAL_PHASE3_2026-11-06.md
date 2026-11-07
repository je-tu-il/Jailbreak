# Journal — phase 3, 6 novembre 2026

- Instruction utilisateur : « Fait », suite à la proposition de vérifications documentaires et hors appareil.
- Sources : Apple 125327/149227, iVerify, IPSW.me ; tentatives de registre NVD/CVEProject/API CVE. Certains registres non récupérables ; aucun résultat inventé.
- Résultat nouveau local : UUID CoreGraphics lus dans LC_UUID, conformes à la transmission ; valeurs contradictoires du rapport antérieur non conformes aux fichiers actuels. SHA-256 identiques à l'audit initial.
- Méthode : PowerShell en lecture, pas de désassemblage. Script reproductible ajouté ; export JSON horodaté prévu par ce script. Absence d'outils REA constatée ; aucune configuration changée.
- Recherche locale ciblée : absence de nom de firmware 22G86 dans le projet et des CSV de symboles d'origine.
- Résultat documentaire : correctifs PDF/polices confirmés, déclenchement PDF sur 18.6 non établi ; rétroportage dyld 18 non résolu après vérification directe.
- Préparation firmware : nom et SHA-256 annoncé par IPSW.me enregistrés, sans téléchargement volumineux ; origine et manifeste à authentifier.
- Livrables : VERIFICATION_HORS_APPAREIL_2026-11-06_v3.md, verifier_uuid_coregraphics.ps1, présent journal et JSON horodaté après exécution.
- Aucun téléphone, IPSW original ou ancien rapport modifié. Aucun fichier de crash créé.
