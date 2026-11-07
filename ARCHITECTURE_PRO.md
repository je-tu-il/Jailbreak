# Architecture de Recherche — iOS 18 Security Lab

## 1. Méthodologie
- **Patch Diffing Binaire** : Analyse comparative de binaires Mach-O entre 24A437 et 24B119.
- **Cartographie CNA & CoreGraphics** : Détection de primitives mémoire et vérification de conformité de sécurité.
- **Exclusion stricte des images IPSW (22 Go)** pour garantir un dépôt Git léger et rapide.
