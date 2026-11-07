# QUESTION À TRANSMETTRE À CHATGPT

## 1. Contexte du projet

Projet personnel Windows E:\Reste\PROJET_PERSO\Jailbreak. Cible prioritaire iPhone 12 A14, iPhone13,2, iOS 18.6 build 22G86. Second appareil personnel iPhone 13 Pro A15 sous iOS 26.6, build inconnu, à préserver. Nous vérifions les compatibilités publiques et les correctifs documentés, sans construire de chaîne d'exploitation.

## 2. Travail déjà effectué

Codex a lu TRANSMISSION.txt, Feuille_de_route.txt et les deux rapports Markdown ; listé récursivement les fichiers avec Get-ChildItem et recherché CSV/Python avec rg --files. Les deux IPSW nommés 27.0/24A437 et 27.2/24B119 et les binaires extraits existent. Aucun CSV ni script Python antérieur n'est présent dans ce dossier. Les comparaisons de symboles et manifestes rapportées dans la transmission n'ont pas été relancées. La documentation actuelle de https://github.com/opa334/Dopamine exclut A14/18.6 ; https://github.com/palera1n/palera1n exclut A14/A15. Apple https://support.apple.com/en-us/149227 documente CVE-2026-112610/112611 dans 26.7.2 ; https://support.apple.com/en-us/149225 documente CVE-2026-86950 dans 18.7.11. https://blog.calif.io/p/iphone annonce quatre démonstrations le 16 octobre 2026, sans détailler la chaîne dans son texte.

## 3. Problème ou incertitude

La transmission donne des UUID locaux CoreGraphics CF583D9C-9E49-3959-8C09-1E7141C57781 et 314A6344-864D-33EB-8A8C-F8279D3014C8 ; le rapport utilise 7C28A615-ABF7-4DCB-82B9-BF1F2CB91345 et 418A84E5-A935-45BB-BEF3-31726BD24C5D. Les sorties originales de comparaison et la provenance des seconds UUID manquent. Aucun lien démontré entre symboles nouveaux, CVE et quatre démos Calif n'est disponible ici.

## 4. Hypothèses disponibles

Autre extraction ou autre build ; confusion de bibliothèque/cache ; UUID de rapport erronés ; fichiers originaux conservés ailleurs. Les démonstrations peuvent utiliser des chaînes distinctes et ne doivent pas être fusionnées sans preuve.

## 5. Question exacte pour ChatGPT

Peux-tu retrouver dans l'historique les sorties originales donnant chemins complets, SHA-256, UUID, BuildManifest et méthode d'extraction, ainsi que le contenu ou l'emplacement de inventaire_ios.csv et diff_symbols_coregraphics.csv ? Quelle source primaire précise établit un lien éventuel entre chaque démo Calif, chaque CVE et les changements CoreGraphics ? S'il n'existe pas de preuve, indique explicitement « non établi ».

## 6. Éléments nécessaires pour répondre

L'historique d'origine, les journaux et CSV, le rapport révision 2 et les liens exacts des publications techniques/vidéos avec horodatages. Aucun exploit ou document malveillant n'est demandé. Une réponse d'IA seule ne remplacera pas ces preuves.

## 7. Reprise du travail

Codex confrontera ces éléments aux fichiers et sources primaires ; il corrigera les attributions dans un nouveau rapport versionné. Cette question n'est pas bloquante pour compléter la matrice documentaire iOS 18.
