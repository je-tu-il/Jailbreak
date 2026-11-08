# iOS 18 Security Lab 🔬 — Recherche de Vulnérabilités & Patch Diffing

Ce laboratoire documente les méthodologies de rétro-ingénierie, d'analyse différentielle de correctifs de sécurité (*patch diffing*) et d'extraction de composants système iOS 18 (builds 24A437 vs 24B119 sur architecture `iPhone14,2`).

## 🎯 Objectifs de Recherche
1. **Patch Diffing Binaire** : Identification des CVE corrigées silencieusement entre les versions mineures d'iOS 18 via comparaison de symboles Mach-O et désassemblage (Ghidra / IDA / Hopper).
2. **Extraction de Kernelcaches & Kexts** : Décompression des noyaux XNU (`kernel_27_0`, `kernel_27_2`) et analyse des extensions de noyau (AppleMobileFileIntegrity, Sandbox, IOKit).
3. **Analyse dyld shared cache** : Inspection des bibliothèques système (`CoreGraphics`, `WebKit`, `IOKit`) et extraction des UUIDs de build.
4. **Audit de Sécurité CNA** : Structuration des preuves et matrices de vulnérabilités pour divulgation responsable (*Responsible Disclosure*).

## 📂 Structure du Répertoire
- `RAPPORT_PATCH_DIFF_IOS27.md` : Synthèse complète des divergences binaires et fonctions modifiées.
- `MATRICE_IOS18_2026-11-06_v2.md` : Matrice d'évaluation des surfaces d'attaque et privilèges.
- `HEXACON_CALIF_IOS_RESEARCH.md` : Notes de recherche avancées présentées sous standard académique/conférence offensive.
- `lire_manifeste_18_6.cjs` : Analyseur automatisé des manifestes de build IPSW.
- `audit_reprise_20261106.ps1` : Script de vérification d'intégrité de l'environnement de recherche.

## ⚠️ Avertissement & Éthique
Ce dépôt est un recueil de recherche en cybersécurité offensive purement défensive et analytique. Aucune exploitation malveillante n'est fournie. Les images de restauration complètes (`.ipsw` de 22 Go) sont strictement exclues du suivi Git via `.gitignore`.
