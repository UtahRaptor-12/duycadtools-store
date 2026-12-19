# Pure PowerShell 5.1 Auto-Deployer for UtahRaptor-12/duycadtools-store (No Git / No Python / No Admin required)
param(
  [string]$Owner = "UtahRaptor-12",
  [string]$Repo = "duycadtools-store",
  [string]$Token = ""
)
if (-not $Token) {
  $Token = Read-Host "Dan GitHub Personal Access Token (co quyen repo/contents)"
}
$headers = @{
  Authorization = "Bearer $Token"
  Accept = "application/vnd.github+json"
  "User-Agent" = "DuyCadTools-Deployer"
}

# 1. Tao repo neu chua ton tai
try {
  Invoke-RestMethod -Uri "https://api.github.com/repos/$Owner/$Repo" -Headers $headers -Method Get | Out-Null
  Write-Host "Repo $Owner/$Repo da ton tai." -ForegroundColor Cyan
} catch {
  Write-Host "Dang tao repo moi $Owner/$Repo ..." -ForegroundColor Yellow
  $body = @{ name = $Repo; description = "DuyCadTools Store - AutoCAD & Inventor Tools"; private = $false } | ConvertTo-Json
  Invoke-RestMethod -Uri "https://api.github.com/user/repos" -Headers $headers -Method Post -Body $body -ContentType "application/json" | Out-Null
}

# 2. Upload cac file len nhanh main
$files = @("index.html", "robots.txt", "sitemap.xml", "firestore.rules")
foreach ($file in $files) {
  if (-not (Test-Path $file)) { continue }
  $bytes = [System.IO.File]::ReadAllBytes((Resolve-Path $file))
  $b64 = [Convert]::ToBase64String($bytes)
  $url = "https://api.github.com/repos/$Owner/$Repo/contents/$file"
  $sha = $null
  try {
    $existing = Invoke-RestMethod -Uri $url -Headers $headers -Method Get
    $sha = $existing.sha
  } catch {}
  $payload = @{ message = "Deploy $file"; content = $b64 }
  if ($sha) { $payload.sha = $sha }
  Invoke-RestMethod -Uri $url -Headers $headers -Method Put -Body ($payload | ConvertTo-Json) -ContentType "application/json" | Out-Null
  Write-Host "Da upload: $file" -ForegroundColor Green
}
Write-Host "Hoan tat! Vao Cloudflare Pages ket noi repo $Owner/$Repo (Output directory: /)." -ForegroundColor Cyan
