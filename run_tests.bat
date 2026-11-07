@echo off
chcp 65001 >nul
echo [TESTS] Verification de l'integrite du manifeste de recherche...
if exist "%~dp0Feuille_de_route.txt" (
    echo [OK] Feuille de route presente.
) else (
    echo [FAIL] Feuille de route manquante.
    exit /b 1
)
exit /b 0
