# Buka-Muse.ps1 - pendamping Ayshiteru Office untuk laptop Windows.
# Dipanggil Windows saat tombol "Buka" di website kantor diklik:
#   ayshiteru-office://open?account=<id>&username=<username>
# Membuka https://muse.ai di Chromium/Chrome dengan profil terpisah
# per karyawan. Tidak ada proses latar: tutup jendelanya, selesai.

param([string]$Uri)

$ErrorActionPreference = 'Stop'

# --- Validasi alamat dengan aturan ketat ---
# ID karyawan hanya huruf, angka, titik, garis bawah, strip. Maks 80 huruf.
if (-not $Uri -or $Uri -notmatch '^ayshiteru-office://open\?account=([A-Za-z0-9._-]{1,80})(&username=[A-Za-z0-9._%-]*)?$') {
    Write-Host 'Alamat tidak dikenal. Buka Muse dari tombol Buka di website kantor.'
    exit 1
}
$accountId = $Matches[1]
if ($accountId -eq '.' -or $accountId -eq '..' -or $accountId.StartsWith('.')) {
    Write-Host 'ID karyawan tidak sah.'
    exit 1
}

# --- Profil terpisah per karyawan ---
$baseDir = Join-Path $env:LOCALAPPDATA 'AyshiteruOffice'
$profileDir = Join-Path (Join-Path $baseDir 'profiles') $accountId
New-Item -ItemType Directory -Force -Path $profileDir | Out-Null

# --- Cari Chromium / Chrome ---
$candidates = @()
foreach ($name in @('chrome.exe', 'chromium.exe')) {
    $key = "HKCU:\Software\Microsoft\Windows\CurrentVersion\App Paths\$name"
    if (Test-Path $key) {
        $p = (Get-ItemProperty $key).'(default)'
        if ($p) { $candidates += $p }
    }
    $keyLm = "HKLM:\Software\Microsoft\Windows\CurrentVersion\App Paths\$name"
    if (Test-Path $keyLm) {
        $p = (Get-ItemProperty $keyLm).'(default)'
        if ($p) { $candidates += $p }
    }
}
$candidates += @(
    (Join-Path $env:ProgramFiles 'Google\Chrome\Application\chrome.exe'),
    (Join-Path ${env:ProgramFiles(x86)} 'Google\Chrome\Application\chrome.exe'),
    (Join-Path $env:LOCALAPPDATA 'Google\Chrome\Application\chrome.exe'),
    (Join-Path $env:ProgramFiles 'Chromium\Application\chrome.exe'),
    (Join-Path $env:LOCALAPPDATA 'Chromium\Application\chrome.exe'),
    (Join-Path $env:LOCALAPPDATA 'Chromium\chrome.exe')
)
$browser = $candidates | Where-Object { $_ -and (Test-Path $_) } | Select-Object -First 1

if (-not $browser) {
    Add-Type -AssemblyName System.Windows.Forms
    [System.Windows.Forms.MessageBox]::Show(
        "Chromium/Chrome belum ketemu di laptop ini.`n`nPasang Google Chrome atau Chromium dulu, lalu klik Buka lagi di website kantor.",
        'Ayshiteru Office') | Out-Null
    exit 1
}

# --- Buka Muse dengan profil karyawan ini ---
# Tanpa --keep-alive: tidak ada yang jalan di latar sesudah jendela ditutup.
$args = @(
    "--user-data-dir=$profileDir",
    '--no-first-run',
    '--no-default-browser-check',
    'https://muse.ai'
)
Start-Process -FilePath $browser -ArgumentList $args
