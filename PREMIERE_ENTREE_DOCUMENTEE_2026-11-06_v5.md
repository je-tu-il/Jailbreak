# Première vulnérabilité d'entrée documentée — révision 5

## Résumé

Objectif : identifier au moins une vulnérabilité d'entrée documentée concernant iOS 18.6, sans construire de chaîne d'exploitation. Résultat : **CVE-2025-43529 est une entrée WebKit documentée avec exécution de code**, et **CVE-2025-43400 est une piste FontParser documentée avec corruption mémoire**. La qualification d'entrée PDF et l'exploitation reproductible sur l'iPhone12 A14 / 22G86 restent non établies.

La formulation « cinq failles nécessaires » du dossier désigne une hypothèse architecturale, pas un nombre prouvé de vulnérabilités ni une chaîne déjà identifiée. Les résultats ci-dessous ne permettent pas de reconstituer les cinq maillons.

## Observations : preuves primaires obtenues directement

Le 6 novembre 2026, les fiches JSON publiques du registre CVE ont été récupérées avec curl via HTTPS et conservées dans `preuves_cna_20261106`. Leur fournisseur CNA est `apple`, orgId `286789f9-fbc2-4510-9f9a-43facdede74c`. Contrairement aux tentatives précédentes par l'outil web, la récupération réseau directe a réussi. Aucune autre IA n'a été sollicitée.

| CVE | Source originale et date de mise à jour du registre | Portée iOS 18 explicite | Effet publié / qualification |
|---|---|---|---|
| CVE-2025-43529 | [JSON CVE](https://cveawg.mitre.org/api/cve/CVE-2025-43529), 2026-09-21 | `lessThan: 18.7.3`, `status: affected` | Contenu web, exécution de code ; **confirmée par une source primaire** comme vulnérabilité d'entrée logicielle concernant 18.6 |
| CVE-2025-43400 | [JSON CVE](https://cveawg.mitre.org/api/cve/CVE-2025-43400), 2026-04-02 | `lessThan: 18.7.1`, `status: affected` | Police, arrêt d'application ou corruption mémoire ; **confirmée par une source primaire** pour la version logicielle ; exécution de code et vecteur PDF **non établis** |
| CVE-2026-112610 | [JSON CVE](https://cveawg.mitre.org/api/cve/CVE-2026-112610), 2026-11-04 | Aucune borne distincte de branche 18 ; bornes génériques 26.7.2 et 27.2 | PDF, corruption mémoire ; présence exacte dans le composant 18.6 **non établie** |
| CVE-2026-112611 | [JSON CVE](https://cveawg.mitre.org/api/cve/CVE-2026-112611), 2026-11-04 | Même limite documentaire que 112610 | PDF, corruption mémoire ; présence exacte dans le composant 18.6 **non établie** |

Les bornes CVE 112610/112611 utilisent `versionType: custom` et deux plages sans minimum de branche. Une comparaison numérique seule engloberait 18.6, mais aussi les branches déjà corrigées par d'autres bornes. Ces champs génériques ne constituent donc pas ici une preuve précise de présence sur branche 18 ; le code de la bibliothèque ou une précision Apple est nécessaire. L'affirmation antérieure « aucune plage récupérée » est dépassée ; c'est désormais la précision de la portée qui manque.

## Interprétation

**Première entrée documentaire retenue : CVE-2025-43529.** La fiche d'origine inclut explicitement iOS avant 18.7.3 et décrit l'exécution de code via du contenu web. Le [bulletin Apple 18.7.3](https://support.apple.com/en-us/125885) documente le correctif. L'[étude primaire GTIG du 18 mars 2026](https://cloud.google.com/blog/topics/threat-intelligence/darksword-ios-exploit-chain/) décrit son utilisation contre 18.6–18.7. La convergence entre registre, bulletin et observation publiée dépasse une simple hypothèse de version.

Ce résultat répond à l'objectif d'identifier une première vulnérabilité d'entrée **au niveau documentaire**. Il ne signifie pas qu'un exploit adapté à notre appareil existe dans le dossier, ni qu'un jailbreak public soit disponible. La fiche ne donne pas une validation modèle par modèle ; aucun essai sur iPhone13,2 / 22G86 n'a été réalisé.

**Piste pour les composants documentaires : CVE-2025-43400.** La plage 18 est maintenant explicite dans la source CNA. Le [bulletin FontParser 18.7.1](https://support.apple.com/en-us/125327), sorti le 29 septembre 2025, décrit une écriture hors limites. L'inclusion de la version 18.6 est documentée ; le passage par PDF, le processus atteint et l'obtention d'exécution de code ne le sont pas dans les preuves recueillies. Elle ne doit pas être présentée comme un substitut déjà prouvé à l'entrée WebKit.

## Observations sur l'outillage local

L'exécutable ipsw est accessible : version 3.1.741, commit 126b1d5ec810a3a7a94a9d4942aaa76ca03fb350. Les aides locales documentent des fonctions d'extraction distante, de sélection de cache arm64e et de lecture AEA. La disponibilité affichée de ces commandes n'est pas la preuve d'une extraction AEA réussie sur Windows. Seules les commandes d'aide et de version ont été exécutées.

Les tailles issues de la table ZIP récupérée sont 6 979 321 856 octets pour l'image OS et 1 677 721 600 octets pour le Cryptex système, soit 8 657 043 456 octets avant déchiffrement et extraction. Le disque avait environ 20,25 Go libres à la phase 4. Aucun téléchargement de ces images n'a été lancé : l'emplacement des bibliothèques et la méthode de lecture doivent être confirmés pour dimensionner l'acquisition.

## Limites

- Aucun exploit, document de crash ou contournement n'a été construit ou exécuté.
- Aucune exécution de code sur le téléphone n'est démontrée par ce travail.
- Le nombre de failles nécessaire et leur combinaison restent inconnus.
- Aucun lien avec la démonstration Calif n'est établi pour 43529 ou 43400.
- CoreGraphics/FontParser/PDFKit 18.6 ne sont pas encore extraits. Les métadonnées du manifeste n'établissent pas leurs versions internes.

## Prochaine action

Consolider la portée de la piste FontParser au moyen des publications primaires et d'une comparaison statique de composants authentifiés, sans fabriquer de fichier de déclenchement. La première entrée WebKit peut déjà être classée comme documentée ; toute revendication de première faille PDF sur A14 doit rester en attente d'une preuve spécifique.
