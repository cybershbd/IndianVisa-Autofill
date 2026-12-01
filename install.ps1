# ═══════════════════════════════════════════════════════════════════════════
# SH Indian Autofill — GitHub zip uploader + all-browser installer
# (repo: https://github.com/cybershbd/IndianVisa-Autofill)
#
# ── ADMIN (upload): build.py age chalano (zip banay), tarpor:
#       powershell -File install.ps1 -Upload -Token ghp_xxxxxxxxxxxx
#    → zip-ta GitHub-repo-te commit hoy + RAW LINK print/copy hoy
#
# ── USER (install): ei script-ta GitHub-e push korle userder ke raw link deya jay:
#       powershell -c "irm https://raw.githubusercontent.com/<owner>/<repo>/main/install.ps1 | iex"
#    → zip download kore sob browser-er extension folder-e copy kore,
#      prottek browser-er extensions page khule dey — Developer mode ON → Load unpacked
# ═══════════════════════════════════════════════════════════════════════════
param(
  [switch]$Upload,          # admin mode: zip GitHub-e upload kore
  [string]$Token = $env:GITHUB_TOKEN
)

# ─── CONFIG — nijer repo onujayi change korun ──────────────────────────────
$Owner   = 'cybershbd'                          # GitHub username
$Repo    = 'IndianVisa-Autofill'                 # GitHub repo name
$Branch  = 'main'                               # branch
$ZipPath = 'sh-autofill-extension.zip'         # repo-root-e zip (dist/ nei — raw link: /raw/refs/heads/main/...)
# ────────────────────────────────────────────────────────────────────────────

$ApiBase = "https://api.github.com/repos/$Owner/$Repo"
$RawZip  = "https://raw.githubusercontent.com/$Owner/$Repo/$Branch/$ZipPath"
$RawPs1  = "https://raw.githubusercontent.com/$Owner/$Repo/$Branch/install.ps1"
$AppDir  = Join-Path $env:LOCALAPPDATA 'SHIndianAutofill'

function Info($m)  { Write-Host $m -ForegroundColor Cyan }
function Ok($m)    { Write-Host $m -ForegroundColor Green }
function Warn($m)  { Write-Host $m -ForegroundColor Yellow }
function Die($m)   { Write-Host ('⛔ ' + $m) -ForegroundColor Red; if ($env:SH_NO_EXIT -ne '1') { exit 1 } }

# ══════════════════════════ ADMIN: UPLOAD MODE ═════════════════════════════
if ($Upload) {
  if (-not $Token) { Die 'GitHub Token lagbe:  .\install.ps1 -Upload -Token ghp_xxx  (github.com/settings/tokens → repo scope)' }
  $zip = Join-Path $PSScriptRoot 'sh-autofill-extension.zip'
  if (-not (Test-Path $zip)) { Die "zip nei: $zip  — age 'python build.py' chalano" }

  # zip-er bhitore theke version porha (commit message-er jonno)
  $ver = 'unknown'
  try {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zf = [System.IO.Compression.ZipFile]::OpenRead($zip)
    $entry = $zf.GetEntry('extension/manifest.json')
    if ($entry) {
      $sr = New-Object IO.StreamReader($entry.Open())
      $manifest = $sr.ReadToEnd() | ConvertFrom-Json
      $sr.Close()
      $ver = $manifest.version
    }
    $zf.Dispose()
  } catch {}

  Info "📤 Uploading sh-autofill-extension.zip (v$ver) → github.com/$Owner/$Repo :$Branch"

  $bytes  = [IO.File]::ReadAllBytes($zip)
  $b64    = [Convert]::ToBase64String($bytes)
  $uri    = "$ApiBase/contents/$ZipPath"

  $headers = @{ Authorization = "Bearer $Token"; Accept = 'application/vnd.github+json'; 'X-GitHub-Api-Version' = '2022-11-28' }

  # ager file-er sha lagle overwrite hoy (na hole new file)
  $sha = $null
  try {
    $existing = Invoke-RestMethod -Uri $uri -Headers $headers -Method Get
    $sha = $existing.sha
  } catch {}

  $body = @{
    message = "SH Indian Autofill extension v$ver (obfuscated build)"
    content = $b64
    branch  = $Branch
  }
  if ($sha) { $body.sha = $sha }

  try {
    $resp = Invoke-RestMethod -Uri $uri -Headers $headers -Method Put -Body ($body | ConvertTo-Json) -ContentType 'application/json'
    Ok "✅ Uploaded → $($resp.commit.html_url)"
  } catch {
    Die ('upload fail: ' + $_.Exception.Message)
  }

  try { Set-Clipboard -Value $RawZip; Ok '📋 Raw zip link clipboard-e copy hoyeche' } catch {}
  Ok ''
  Ok "🔗 RAW ZIP LINK (settings-er Update URL e eta din):"
  Ok "   $RawZip"
  Ok ''
  Ok "ℹ️  Note: raw.githubusercontent cache ~5 min — shohoj upay: GitHub-e commit hoyeche kina check korun,"
  Ok '   othoba user-der ke ei link diye zip download kore dite paren.'
  return
}

# ═══════════════════════════ USER: INSTALL MODE ════════════════════════════
Info '🛂 SH Indian Autofill — installer'
Info "📥 Downloading: $RawZip"

$tmpZip = Join-Path $env:TEMP 'sh-autofill-extension.zip'
try {
  Invoke-WebRequest -Uri $RawZip -OutFile $tmpZip -UseBasicParsing
} catch {
  Die ('download fail: ' + $_.Exception.Message + '  — net check korun / admin ke zip link update korte bolun')
}
Ok '✅ Downloaded'

# age theke thakle remove (notun version clean install)
if (Test-Path $AppDir) { Remove-Item $AppDir -Recurse -Force -ErrorAction SilentlyContinue }
New-Item -ItemType Directory -Path $AppDir -Force | Out-Null
Expand-Archive -Path $tmpZip -DestinationPath $AppDir -Force
Remove-Item $tmpZip -Force -ErrorAction SilentlyContinue

$extDir = Join-Path $AppDir 'extension'
if (-not (Test-Path (Join-Path $extDir 'manifest.json'))) { Die 'zip-er bhitore extension/manifest.json nei — zip bhanga ache' }

# manifest theke version
$manifest = Get-Content (Join-Path $extDir 'manifest.json') -Raw | ConvertFrom-Json
Ok "✅ Extracted → $extDir  (v$($manifest.version))"

# ─── browser detection + extension folder-e copy ───────────────────────────
# chromium family browser gulor User Data dir er bhitore SHIndianAutofill/extension copy hoy
$browsers = @(
  @{ Name = 'Google Chrome';  Exe = 'chrome.exe';     UserData = Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data' },
  @{ Name = 'Microsoft Edge'; Exe = 'msedge.exe';     UserData = Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\User Data' },
  @{ Name = 'Brave';          Exe = 'brave.exe';      UserData = Join-Path $env:LOCALAPPDATA 'BraveSoftware\Brave-Browser\User Data' },
  @{ Name = 'Opera';          Exe = 'opera.exe';      UserData = Join-Path $env:APPDATA 'Opera Software\Opera Stable' },
  @{ Name = 'Vivaldi';        Exe = 'vivaldi.exe';    UserData = Join-Path $env:LOCALAPPDATA 'Vivaldi\User Data' }
)

$found = @()
foreach ($b in $browsers) {
  $exePath = $null
  foreach ($root in @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths', 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths')) {
    $k = Join-Path $root $b.Exe
    if (Test-Path $k) { $exePath = (Get-ItemProperty $k -ErrorAction SilentlyContinue).'(default)'; break }
  }
  if ($exePath -and (Test-Path $b.UserData)) {
    $dest = Join-Path $b.UserData 'SHIndianAutofill\extension'
    New-Item -ItemType Directory -Path (Split-Path $dest) -Force | Out-Null
    if (Test-Path $dest) { Remove-Item $dest -Recurse -Force -ErrorAction SilentlyContinue }
    Copy-Item $extDir $dest -Recurse -Force
    $found += @{ Name = $b.Name; Exe = $exePath; Dest = $dest }
    Ok ("📁 {0,-15} → {1}" -f $b.Name, $dest)
  } elseif ($exePath) {
    Warn ("📁 {0,-15} browser ache kintu User Data folder paoya jayni" -f $b.Name)
  }
}

if (-not $found.Count) { Die 'kono Chromium browser (Chrome/Edge/Brave/Opera/Vivaldi) paoya jayni.' }

# ─── prottek browser-er extensions page khola ─────────────────────────────
Info ''
Info '🌐 Browser-er extensions page khola hocche…'
foreach ($b in $found) {
  try { Start-Process $b.Exe -ArgumentList 'chrome://extensions/' } catch {}
}

try { Set-Clipboard -Value $found[0].Dest } catch {}

Ok ''
Ok '════════════════════════════════════════════════════════════'
Ok ("✅ v$($manifest.version) install-ready — " + $found.Count + ' ta browser-e copy hoyeche')
Ok '════════════════════════════════════════════════════════════'
Ok '📌 EKHON SHUDHU 2 TA KAJ (prottek browser-e):'
Ok '   1. khola extensions page-er upor jane 🔧 Developer mode ON korun'
Ok '   2. "Load unpacked" → ei folder select korun (clipboard-e copy ache):'
foreach ($b in $found) { Ok ('      • ' + $b.Name + ': ' + $b.Dest) }
Ok ''
Ok '♻️  Update: notun version eshe abar ei script run korlei folder overwrite hobe —'
Ok '   extensions page-e extension-tar ↻ Reload button chapun, kicu harabe na.'
