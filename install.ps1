# install.ps1 - Install dependency PropertyHub Backend
# Jalankan: powershell -ExecutionPolicy Bypass -File .\install.ps1

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "  INSTALL DEPENDENCY PROPERTIHUB" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

Set-Location "D:\fonder\backend"

# ---------- 1. npm init ----------
if (-not (Test-Path "package.json")) {
    Write-Host "[1/4] Menjalankan npm init..." -ForegroundColor Yellow
    npm init -y
    Write-Host "  [+] package.json dibuat" -ForegroundColor Green
} else {
    Write-Host "[1/4] package.json sudah ada, dilewati" -ForegroundColor Gray
}
Write-Host ""

# ---------- 2. Install dependency production ----------
Write-Host "[2/4] Install dependency production..." -ForegroundColor Yellow
Write-Host "      (Ini butuh 1-3 menit, jangan tutup terminal)" -ForegroundColor Gray
Write-Host ""
npm install express prisma @prisma/client bcryptjs jsonwebtoken cors dotenv node-cron node-ical ical-generator
Write-Host ""
Write-Host "  [+] Dependency production terinstall" -ForegroundColor Green
Write-Host ""

# ---------- 3. Install dev dependency ----------
Write-Host "[3/4] Install dev dependency (nodemon)..." -ForegroundColor Yellow
npm install --save-dev nodemon
Write-Host "  [+] nodemon terinstall" -ForegroundColor Green
Write-Host ""

# ---------- 4. Prisma init ----------
if (-not (Test-Path ".env") -or -not (Test-Path "prisma\schema.prisma")) {
    Write-Host "[4/4] Menjalankan prisma init..." -ForegroundColor Yellow
    npx prisma init --datasource-provider sqlite
    Write-Host "  [+] .env dan schema.prisma dibuat" -ForegroundColor Green
} else {
    Write-Host "[4/4] .env dan schema.prisma sudah ada, dilewati" -ForegroundColor Gray
}
Write-Host ""

# ---------- Verifikasi ----------
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "  VERIFIKASI" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

$checks = @(
    @{Name="package.json";        Path="package.json"},
    @{Name="node_modules";         Path="node_modules"},
    @{Name=".env";                 Path=".env"},
    @{Name="prisma\schema.prisma"; Path="prisma\schema.prisma"}
)

$allOk = $true
foreach ($c in $checks) {
    if (Test-Path $c.Path) {
        Write-Host "  [OK] $($c.Name)" -ForegroundColor Green
    } else {
        Write-Host "  [X]  $($c.Name)  <-- MASIH BELUM ADA" -ForegroundColor Red
        $allOk = $false
    }
}

Write-Host ""
if ($allOk) {
    Write-Host "================================================" -ForegroundColor Green
    Write-Host "  SEMUA PRASYARAT LENGKAP!" -ForegroundColor Green
    Write-Host "  Lanjut ke Sesi 2: isi file inti." -ForegroundColor Green
    Write-Host "================================================" -ForegroundColor Green
} else {
    Write-Host "================================================" -ForegroundColor Red
    Write-Host "  ADA YANG GAGAL. Cek error di atas." -ForegroundColor Red
    Write-Host "================================================" -ForegroundColor Red
}
Write-Host ""