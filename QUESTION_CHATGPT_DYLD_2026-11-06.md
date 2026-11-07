# QUESTION À TRANSMETTRE À CHATGPT

## 1. Contexte du projet

Recherche documentaire sur iPhone 12 A14, iPhone13,2, iOS 18.6 build 22G86. Nous recherchons les vulnérabilités documentées et les compatibilités de jailbreak publiques. Aucun exploit, contournement de protection ou mécanisme de persistance ne doit être construit. L'iPhone 13 Pro personnel sous 26.6 est préservé.

## 2. Travail déjà effectué

La matrice MATRICE_IOS18_2026-11-06_v2.md complète les bulletins Apple de 18.6 à 18.7.11 par une sélection ciblée. https://support.apple.com/en-us/126793 indique une extension de disponibilité de 18.7.7 pour les protections DarkSword. https://nvd.nist.gov/vuln/detail/CVE-2026-20700 documente dyld et un correctif 26.3. Le relevé https://support.apple.com/fr-fr/126347 ne contient aucune occurrence de 20700 selon la recherche textuelle. Les pages NVD pour 43512/46285 sont illisibles dans l'outil ; aucun statut d'applicabilité nouveau n'en a été déduit.

## 3. Problème ou incertitude

La version et la date exactes d'un éventuel rétroportage dyld vers iOS 18 ne sont pas établies. Le numéro 26.3 dans le registre ne doit pas être transformé en une date de correctif sur branche 18.

## 4. Hypothèses disponibles

Correctif rétroporté mais non nommé dans le bulletin ; correction publiée dans une autre mise à jour de branche 18 ; documentation incomplète ; absence de rétroportage au moment considéré. Aucune hypothèse n'est retenue sans preuve.

## 5. Question exacte pour ChatGPT

Peux-tu fournir une source primaire datée qui indique précisément dans quelle version iOS 18 CVE-2026-20700 a été corrigée, ou confirmer que ce point n'est pas documenté ? Dispose-t-on de plages CNA et de restrictions matérielles vérifiables pour CVE-2025-43512 et CVE-2025-46285 sur iOS 18.6/A14 ? Ne fournis ni procédure d'exploitation ni code : uniquement versions, preuves, URL et limites.

## 6. Éléments nécessaires pour répondre

Bulletin Apple exact, historique du registre CVE/CNA avec dates et champs affected, éventuel erratum officiel ou publication des chercheurs. Une réponse d'IA sans source primaire ne suffira pas. Le fichier local de matrice peut être joint pour contexte.

## 7. Reprise du travail

Les sources seront revérifiées puis intégrées à une nouvelle révision conservant les rapports antérieurs. En attendant, les travaux de provenance des fichiers et d'inventaire hors appareil peuvent continuer.
