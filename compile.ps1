# Script PowerShell pour compiler et exécuter IHEC Campus Manager
# ============================================

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "   IHEC Campus Manager - Compilation" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Définir les chemins
$SRC_DIR = "src\main\java"
$OUT_DIR = "out"
$MAIN_CLASS = "com.ihec.IHECCampusManager"

# Créer le dossier de sortie
if (-not (Test-Path $OUT_DIR)) {
    New-Item -ItemType Directory -Path $OUT_DIR | Out-Null
}

Write-Host "[1/2] Compilation des fichiers Java..." -ForegroundColor Yellow
Write-Host ""

# Liste des fichiers à compiler dans l'ordre
$javaFiles = @(
    "$SRC_DIR\com\ihec\util\DesignConstants.java",
    "$SRC_DIR\com\ihec\model\Personne.java",
    "$SRC_DIR\com\ihec\model\Etudiant.java",
    "$SRC_DIR\com\ihec\model\ResponsableClub.java",
    "$SRC_DIR\com\ihec\model\Club.java",
    "$SRC_DIR\com\ihec\model\Evenement.java",
    "$SRC_DIR\com\ihec\controller\CampusController.java",
    "$SRC_DIR\com\ihec\view\IHECButton.java",
    "$SRC_DIR\com\ihec\view\RoundedPanel.java",
    "$SRC_DIR\com\ihec\view\panels\AccueilPanel.java",
    "$SRC_DIR\com\ihec\view\panels\EtudiantsPanel.java",
    "$SRC_DIR\com\ihec\view\panels\ClubsPanel.java",
    "$SRC_DIR\com\ihec\view\panels\EvenementsPanel.java",
    "$SRC_DIR\com\ihec\view\MainFrame.java",
    "$SRC_DIR\com\ihec\IHECCampusManager.java"
)

# Compiler
$compileArgs = @("-encoding", "UTF-8", "-d", $OUT_DIR, "-sourcepath", $SRC_DIR) + $javaFiles
& javac $compileArgs

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "[ERREUR] La compilation a échoué!" -ForegroundColor Red
    Read-Host "Appuyez sur Entrée pour continuer"
    exit 1
}

Write-Host "[OK] Compilation réussie!" -ForegroundColor Green
Write-Host ""

Write-Host "[2/2] Lancement de l'application..." -ForegroundColor Yellow
Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan

# Exécuter l'application
& java -cp $OUT_DIR $MAIN_CLASS
