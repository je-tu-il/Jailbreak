# Journal — phase documentaire 2, 6 novembre 2026

## Résumé

Instruction utilisateur « Go » : poursuite des bulletins manquants et qualification des plages affectées, sans manipulation des appareils.

## Observations

- Relecture de REPRISE_2026-11-06.md et du journal initial.
- Index Apple 100100 consulté ; sorties 18.6–18.7.11 et versions sans CVE publiées relevées.
- Bulletins 124147, 125633, 125885, 126347, 126793, 127003, 127111 et 148287 examinés sur les composants pertinents. Variantes régionales utilisées en cas de 429.
- Registres NVD 43302, 43520 et 20700 lisibles. Registres 43400, 43512 et 46285 non lisibles ; échec conservé comme limite, pas comme verdict.
- Publication primaire GTIG du 18 mars 2026 consultée ; portée iOS 18.6 explicitement documentée. Aucun code ou échantillon téléchargé.
- Essai réseau direct en lecture via Invoke-WebRequest : résolution DNS impossible pour support.apple.com. Utilisation de l'outil web pour les sources ; aucun privilège système demandé.

## Interprétation et décisions

- Distinguer les correctifs déjà inclus dans 18.6, les versions affectées selon un registre, les attaques documentées et la compatibilité d'un outil public.
- Ne pas attribuer l'ensemble des CVE 18.7.7 à DarkSword.
- Ne pas confondre DarkSword et Calif/Hexacon ; aucun lien démontré.
- Conserver le verdict jailbreak A14/18.6 non établi. La présence de vulnérabilités exploitées ne suffit pas à le changer.
- Matrice ciblée, pas catalogue exhaustif ; limites de couverture explicites.

## Fichiers produits

- MATRICE_IOS18_2026-11-06_v2.md : chronologie, qualification renforcée et matrice complémentaire.
- QUESTION_CHATGPT_DYLD_2026-11-06.md : rétroportage dyld et preuves de portée matérielle.
- JOURNAL_PHASE2_2026-11-06.md : présent journal.

## Prochaine action

Résoudre les plages documentaires encore manquantes ; retrouver les preuves UUID/CSV d'origine ; préparer les métadonnées officielles du firmware iPhone 12 sans téléchargement volumineux ni mise à jour de téléphone.
