<#
.SYNOPSIS
  Publie une nouvelle version de StatisFuel sur Firebase App Distribution.

.DESCRIPTION
  1. Calcule la nouvelle version à partir de pubspec.yaml (le numéro de build
     augmente toujours de 1).
  2. Affiche un récapitulatif et demande confirmation.
  3. Met à jour pubspec.yaml, construit l'APK de release, puis l'envoie aux
     testeurs avec la CLI Firebase.
  Si le build ou l'envoi échoue, pubspec.yaml reprend sa version d'origine.

  Configuration : scripts/release.config.json (identifiant de l'app Firebase,
  groupes de testeurs par défaut).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File scripts/release.ps1 -Bump patch -Notes "Corrections"
#>
param(
  # build : même version, nouveau build ; patch : 0.1.0 -> 0.1.1 ;
  # minor : 0.1.0 -> 0.2.0 ; major : 0.1.0 -> 1.0.0.
  [ValidateSet('build', 'patch', 'minor', 'major')]
  [string]$Bump = 'build',

  # Notes de version ; à défaut, la variable d'environnement RELEASE_NOTES.
  [string]$Notes = $env:RELEASE_NOTES,

  # Groupes de testeurs (alias séparés par des virgules) ; à défaut, ceux de
  # la configuration.
  [string]$Groups = $env:RELEASE_GROUPS,

  # N'écrit rien, ne construit rien et n'envoie rien : affiche seulement ce
  # qui serait fait.
  [switch]$DryRun,

  # Ne demande pas de confirmation.
  [switch]$Yes
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

function Write-Step([string]$text) { Write-Host "`n==> $text" -ForegroundColor Cyan }
function Fail([string]$text) { Write-Host "`nErreur : $text" -ForegroundColor Red; exit 1 }

# --- Configuration -----------------------------------------------------------
$configPath = Join-Path $PSScriptRoot 'release.config.json'
if (-not (Test-Path $configPath)) { Fail "configuration introuvable : $configPath" }
$config = Get-Content $configPath -Raw -Encoding UTF8 | ConvertFrom-Json
$appId = $config.firebaseAppId
if ([string]::IsNullOrWhiteSpace($Groups)) { $Groups = $config.testerGroups }
$Groups = ($Groups -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ }) -join ','

if (-not $DryRun) {
  if ([string]::IsNullOrWhiteSpace($appId) -or $appId -like '*A_RENSEIGNER*') {
    Fail "renseigne firebaseAppId dans scripts/release.config.json (Firebase > Paramètres du projet > Vos applications, ou 'firebase apps:list ANDROID')."
  }
  if ([string]::IsNullOrWhiteSpace($Groups) -or $Groups -like '*A_RENSEIGNER*') {
    Fail "renseigne testerGroups dans scripts/release.config.json (alias du groupe, onglet Testeurs et groupes)."
  }
  if (-not (Get-Command firebase -ErrorAction SilentlyContinue)) {
    Fail "la CLI Firebase est introuvable. Installe-la (https://firebase.tools) puis lance 'firebase login'."
  }
}

# --- Version -----------------------------------------------------------------
$pubspecPath = Join-Path $root 'pubspec.yaml'
$pubspec = [IO.File]::ReadAllText($pubspecPath)
$match = [regex]::Match($pubspec, '(?m)^version:\s*(\d+)\.(\d+)\.(\d+)\+(\d+)\s*$')
if (-not $match.Success) { Fail "ligne 'version: x.y.z+n' introuvable dans pubspec.yaml" }
$major = [int]$match.Groups[1].Value
$minor = [int]$match.Groups[2].Value
$patch = [int]$match.Groups[3].Value
$build = [int]$match.Groups[4].Value
$oldVersion = "$major.$minor.$patch+$build"

switch ($Bump) {
  'patch' { $patch++ }
  'minor' { $minor++; $patch = 0 }
  'major' { $major++; $minor = 0; $patch = 0 }
}
$build++
$versionName = "$major.$minor.$patch"
$newVersion = "$versionName+$build"

if ([string]::IsNullOrWhiteSpace($Notes)) { $Notes = "Version $versionName ($build)" }

Write-Host ''
Write-Host 'Publication sur Firebase App Distribution' -ForegroundColor Green
Write-Host "  Version     : $oldVersion -> $newVersion"
Write-Host "  Testeurs    : $Groups"
Write-Host "  Notes       : $Notes"
Write-Host "  App Firebase: $appId"

if (-not (Test-Path (Join-Path $root 'android\key.properties'))) {
  Write-Host "`nAttention : clé de signature absente, l'APK sera signé avec la clé debug de ce PC." -ForegroundColor Yellow
  Write-Host 'Pour créer la clé : scripts/create_signing_key.ps1'
}

if ($DryRun) {
  Write-Host "`nSimulation : rien n'a été modifié, construit ni envoyé." -ForegroundColor Yellow
  exit 0
}

if (-not $Yes) {
  $answer = Read-Host "`nConfirmer ? (o/N)"
  if ($answer -notmatch '^(o|oui|y|yes)$') { Write-Host 'Annulé.'; exit 0 }
}

# --- Flutter (version fixée par .fvmrc) ----------------------------------------
$flutter = Join-Path $root '.fvm\flutter_sdk\bin\flutter.bat'
if (-not (Test-Path $flutter)) {
  $fvmVersion = (Get-Content (Join-Path $root '.fvmrc') -Raw | ConvertFrom-Json).flutter
  $flutter = Join-Path $env:USERPROFILE "fvm\versions\$fvmVersion\bin\flutter.bat"
}
if (-not (Test-Path $flutter)) { Fail "SDK Flutter introuvable ($flutter)" }

$utf8 = New-Object System.Text.UTF8Encoding($false)
function Set-PubspecVersion([string]$version) {
  $content = [regex]::Replace($pubspec, '(?m)^version:.*$', "version: $version")
  [IO.File]::WriteAllText($pubspecPath, $content, $utf8)
}

Set-PubspecVersion $newVersion
try {
  Write-Step "Build de l'APK $newVersion"
  & $flutter build apk --release
  if ($LASTEXITCODE -ne 0) { throw "le build a échoué (code $LASTEXITCODE)" }

  $apk = Join-Path $root 'build\app\outputs\flutter-apk\app-release.apk'
  if (-not (Test-Path $apk)) { throw "APK introuvable : $apk" }

  Write-Step 'Envoi sur Firebase App Distribution'
  & firebase appdistribution:distribute $apk --app $appId --groups $Groups --release-notes $Notes
  if ($LASTEXITCODE -ne 0) { throw "l'envoi a échoué (code $LASTEXITCODE)" }
}
catch {
  Set-PubspecVersion $oldVersion
  Fail "$($_.Exception.Message). pubspec.yaml est revenu à $oldVersion."
}

Write-Host "`nVersion $newVersion publiée. Pense à commiter pubspec.yaml." -ForegroundColor Green
