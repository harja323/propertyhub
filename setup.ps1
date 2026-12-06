# setup.ps1 - Pembersihan & Setup Struktur Folder
# Jalankan: powershell -ExecutionPolicy Bypass -File .\setup.ps1

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "  SETUP STRUKTUR PROPERTIHUB" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

# ---------- 1. Pastikan folder utama ada ----------
Set-Location "D:\fonder"
foreach ($f in @("backend", "frontend", "docs")) {
    if (-not (Test-Path $f)) {
        New-Item -ItemType Directory -Path $f -Force | Out-Null
        Write-Host "  [+] Folder dibuat: $f" -ForegroundColor Green
    } else {
        Write-Host "  [=] Folder sudah ada: $f" -ForegroundColor Gray
    }
}

# ---------- 2. Pindahkan yang nyasar ke backend ----------
Write-Host ""
Write-Host "Memindahkan file yang nyasar ke backend\..." -ForegroundColor Yellow
$itemsToMove = @("prisma", "public", "src", ".env.example", ".gitignore")
foreach ($item in $itemsToMove) {
    $src = "D:\fonder\$item"
    $dst = "D:\fonder\backend\$item"
    if (Test-Path $src) {
        if (-not (Test-Path $dst)) {
            Move-Item -Path $src -Destination $dst -Force
            Write-Host "  [+] Dipindah: $item -> backend\" -ForegroundColor Green
        } else {
            Write-Host "  [!] $item sudah ada di backend, dilewati" -ForegroundColor Yellow
        }
    }
}

# ---------- 3. Pindahkan D:\docs yang nyasar ----------
Write-Host ""
Write-Host "Memeriksa D:\docs yang nyasar..." -ForegroundColor Yellow
if (Test-Path "D:\docs") {
    if (-not (Test-Path "D:\fonder\docs")) {
        Move-Item -Path "D:\docs" -Destination "D:\fonder\docs" -Force
        Write-Host "  [+] Dipindah: D:\docs -> D:\fonder\docs" -ForegroundColor Green
    } else {
        Get-ChildItem "D:\docs" -Force | Move-Item -Destination "D:\fonder\docs" -Force
        Remove-Item "D:\docs" -Force
        Write-Host "  [+] Digabung: D:\docs -> D:\fonder\docs" -ForegroundColor Green
    }
} else {
    Write-Host "  [=] Tidak ada D:\docs, aman" -ForegroundColor Gray
}

# ---------- 4. Lengkapi struktur di backend ----------
Write-Host ""
Write-Host "Melengkapi struktur backend\..." -ForegroundColor Yellow
Set-Location "D:\fonder\backend"

$dirs = @(
    "public", "public\images", "public\css", "public\js",
    "prisma",
    "src", "src\config", "src\middlewares", "src\jobs", "src\utils",
    "src\modules",
    "src\modules\auth", "src\modules\users", "src\modules\properties",
    "src\modules\units", "src\modules\ota-sources", "src\modules\bookings",
    "src\modules\calendar", "src\modules\dashboard", "src\modules\ical"
)
foreach ($d in $dirs) {
    if (-not (Test-Path $d)) {
        New-Item -ItemType Directory -Path $d -Force | Out-Null
    }
}
Write-Host "  [+] Semua folder backend siap" -ForegroundColor Green

# ---------- 5. File kosong di backend ----------
$files = @(
    "src\modules\auth\auth.routes.js", "src\modules\auth\auth.controller.js", "src\modules\auth\auth.service.js",
    "src\modules\users\user.routes.js", "src\modules\users\user.controller.js", "src\modules\users\user.service.js",
    "src\modules\properties\property.routes.js", "src\modules\properties\property.controller.js", "src\modules\properties\property.service.js",
    "src\modules\units\unit.routes.js", "src\modules\units\unit.controller.js", "src\modules\units\unit.service.js",
    "src\modules\ota-sources\otaSource.routes.js", "src\modules\ota-sources\otaSource.controller.js", "src\modules\ota-sources\otaSource.service.js",
    "src\modules\bookings\booking.routes.js", "src\modules\bookings\booking.controller.js", "src\modules\bookings\booking.service.js",
    "src\modules\calendar\calendar.routes.js", "src\modules\calendar\calendar.controller.js",
    "src\modules\dashboard\dashboard.routes.js", "src\modules\dashboard\dashboard.controller.js",
    "src\modules\ical\ical.routes.js", "src\modules\ical\ical.parser.js", "src\modules\ical\ical.generator.js", "src\modules\ical\ical.sync.js",
    "src\config\prisma.js",
    "src\middlewares\auth.middleware.js", "src\middlewares\role.middleware.js", "src\middlewares\error.middleware.js",
    "src\jobs\sync-ical.job.js",
    "src\utils\response.js", "src\utils\logger.js",
    "src\app.js", "src\server.js",
    "prisma\seed.js",
    ".gitignore", ".env.example"
)
foreach ($f in $files) {
    if (-not (Test-Path $f)) {
        New-Item -ItemType File -Path $f -Force | Out-Null
    }
}
Write-Host "  [+] Semua file backend siap" -ForegroundColor Green

# ---------- 6. File docs ----------
Set-Location "D:\fonder"
$docFiles = @("01-scope.md", "02-erd.md", "03-api-contract.md", "04-state-machine.md", "05-edge-cases.md")
foreach ($f in $docFiles) {
    $path = "docs\$f"
    if (-not (Test-Path $path)) {
        New-Item -ItemType File -Path $path -Force | Out-Null
    }
}
Write-Host "  [+] File docs siap" -ForegroundColor Green

# ---------- 7. Verifikasi ----------
Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "  VERIFIKASI STRUKTUR" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan

Write-Host ""
Write-Host "D:\fonder\" -ForegroundColor Yellow
Get-ChildItem "D:\fonder" -Force | Select-Object Name, Mode | Format-Table -AutoSize

Write-Host "D:\fonder\backend\" -ForegroundColor Yellow
Get-ChildItem "D:\fonder\backend" -Force | Select-Object Name, Mode | Format-Table -AutoSize

Write-Host "D:\fonder\backend\src\modules\" -ForegroundColor Yellow
Get-ChildItem "D:\fonder\backend\src\modules" -Force | Select-Object Name, Mode | Format-Table -AutoSize

Write-Host "D:\fonder\docs\" -ForegroundColor Yellow
Get-ChildItem "D:\fonder\docs" -Force | Select-Object Name, Mode | Format-Table -AutoSize

Write-Host ""
Write-Host "================================================" -ForegroundColor Green
Write-Host "  SETUP SELESAI!" -ForegroundColor Green
Write-Host "================================================" -ForegroundColor Green
Write-Host ""
