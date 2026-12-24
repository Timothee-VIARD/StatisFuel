<#
.SYNOPSIS
  Crée la clé de signature de StatisFuel (à lancer une seule fois).

.DESCRIPTION
  Demande un mot de passe, crée la clé hors du dépôt, puis écrit
  android/key.properties, lu par le build et ignoré par git.
  La clé et son mot de passe sont à sauvegarder : ils sont nécessaires pour
  chaque mise à jour. Pour construire l'app sur un autre PC, y copier la clé et
  android/key.properties (en adaptant le chemin de la clé).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File scripts/create_signing_key.ps1
#>
param(
  [string]$KeyPath = (Join-Path $env:USERPROFILE 'statisfuel-cle\statisfuel-upload.jks')
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$propertiesPath = Join-Path $root 'android\key.properties'

function Fail([string]$text) { Write-Host "`nErreur : $text" -ForegroundColor Red; exit 1 }

# Jamais de remplacement : une clé perdue bloque les mises à jour.
if (Test-Path $propertiesPath) { Fail "android/key.properties existe déjà : la clé est déjà configurée." }
if (Test-Path $KeyPath) { Fail "une clé existe déjà : $KeyPath" }

$candidates = @(
  (Join-Path $env:LOCALAPPDATA 'Programs\Android Studio\jbr\bin\keytool.exe'),
  (Join-Path $env:ProgramFiles 'Android\Android Studio\jbr\bin\keytool.exe')
)
$keytool = $candidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $keytool) {
  $command = Get-Command keytool -ErrorAction SilentlyContinue
  if (-not $command) { Fail 'keytool est introuvable. Il est fourni avec Android Studio ou un JDK.' }
  $keytool = $command.Source
}

function Read-Password([string]$prompt) {
  $secure = Read-Host $prompt -AsSecureString
  return (New-Object System.Net.NetworkCredential('', $secure)).Password
}

Write-Host "La clé sera créée ici : $KeyPath"
$password = Read-Password 'Mot de passe de la clé (6 caractères minimum)'
if ($password -cnotmatch '^[\x21-\x7E]{6,}$') {
  Fail 'il faut au moins 6 caractères, sans espace ni accent.'
}
if ($password -cne (Read-Password 'Le même mot de passe')) { Fail 'les deux mots de passe sont différents.' }

New-Item -ItemType Directory -Force (Split-Path -Parent $KeyPath) | Out-Null
# Par l'environnement : un argument serait visible des autres programmes.
$env:STATISFUEL_KEY_PASSWORD = $password
try {
  & $keytool -genkeypair -keystore $KeyPath -storetype PKCS12 -alias upload `
    -keyalg RSA -keysize 4096 -validity 10000 -dname 'CN=StatisFuel' `
    -storepass:env STATISFUEL_KEY_PASSWORD
  if ($LASTEXITCODE -ne 0) { Fail "keytool a échoué (code $LASTEXITCODE)" }
}
finally {
  Remove-Item Env:\STATISFUEL_KEY_PASSWORD
}

# Dans un fichier .properties, l'antislash s'écrit en double.
$lines = @(
  "storeFile=$($KeyPath.Replace('\', '/'))",
  'keyAlias=upload',
  "password=$($password.Replace('\', '\\'))"
)
[IO.File]::WriteAllLines($propertiesPath, $lines, (New-Object System.Text.UTF8Encoding($false)))

Write-Host "`nClé créée et configurée." -ForegroundColor Green
Write-Host 'Sauvegarde maintenant, ailleurs que sur ce PC :' -ForegroundColor Yellow
Write-Host "  - le fichier $KeyPath"
Write-Host '  - son mot de passe (gestionnaire de mots de passe)'
