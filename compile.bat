@echo off
echo ============================================
echo    IHEC Campus Manager - Compilation
echo ============================================
echo.

REM Définir les chemins
set SRC_DIR=src\main\java
set OUT_DIR=out
set MAIN_CLASS=com.ihec.IHECCampusManager

REM Créer le dossier de sortie
if not exist %OUT_DIR% mkdir %OUT_DIR%

echo [1/2] Compilation des fichiers Java...
echo.

REM Compiler tous les fichiers Java
javac -encoding UTF-8 -d %OUT_DIR% -sourcepath %SRC_DIR% ^
    %SRC_DIR%\com\ihec\util\DesignConstants.java ^
    %SRC_DIR%\com\ihec\model\Personne.java ^
    %SRC_DIR%\com\ihec\model\Etudiant.java ^
    %SRC_DIR%\com\ihec\model\ResponsableClub.java ^
    %SRC_DIR%\com\ihec\model\Club.java ^
    %SRC_DIR%\com\ihec\model\Evenement.java ^
    %SRC_DIR%\com\ihec\controller\CampusController.java ^
    %SRC_DIR%\com\ihec\view\IHECButton.java ^
    %SRC_DIR%\com\ihec\view\RoundedPanel.java ^
    %SRC_DIR%\com\ihec\view\panels\AccueilPanel.java ^
    %SRC_DIR%\com\ihec\view\panels\EtudiantsPanel.java ^
    %SRC_DIR%\com\ihec\view\panels\ClubsPanel.java ^
    %SRC_DIR%\com\ihec\view\panels\EvenementsPanel.java ^
    %SRC_DIR%\com\ihec\view\MainFrame.java ^
    %SRC_DIR%\com\ihec\IHECCampusManager.java

if %ERRORLEVEL% neq 0 (
    echo.
    echo [ERREUR] La compilation a échoué!
    pause
    exit /b 1
)

echo [OK] Compilation réussie!
echo.

echo [2/2] Lancement de l'application...
echo.
echo ============================================

REM Exécuter l'application
java -cp %OUT_DIR% %MAIN_CLASS%

pause
