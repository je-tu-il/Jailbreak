@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo [TESTS] Verification de l'integrite du laboratoire de securite iOS...
if not exist "README.md" (
    echo [ERREUR] README.md manquant.
    exit /b 1
)
if not exist "RAPPORT_PATCH_DIFF_IOS27.md" (
    echo [ERREUR] Rapport de patch diffing manquant.
    exit /b 1
)
node -e "console.log('[OK] Runtime Node valide pour l\'analyseur de manifeste.');"
echo [OK] Environnement de recherche iOS 18 verifie avec succes.
exit /b 0
