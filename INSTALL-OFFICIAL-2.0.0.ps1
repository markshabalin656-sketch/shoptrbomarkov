# ChatGPT Zapret - pinned installer
# Windows 11 x64. Downloads only the explicitly pinned 2.0.0 release.
# This script does not check for or install newer versions.

$ErrorActionPreference = "Stop"
$Version = "2.0.0"
$Url = "https://github.com/Flowseal/zapret-discord-youtube/releases/download/2.0.0/zapret-discord-youtube-2.0.0.zip"
$ExpectedSha256 = "d684dd566ff286a4c4fc5615e06455058859f01e98142e2853468a9509ac3d70"
$Root = Join-Path $PSScriptRoot "Zapret-$Version"
$Zip = Join-Path $PSScriptRoot "zapret-$Version.zip"
$Extract = Join-Path $Root "package"

Write-Host "ChatGPT Zapret - установка закреплённой версии $Version" -ForegroundColor Cyan
Write-Host "Будет загружен официальный архив Flowseal; автоматических обновлений нет."
Write-Host "Папка установки: $Root"
if (Test-Path $Root) {
  Write-Host "Папка $Root уже существует. Удалите или переименуйте её вручную, если хотите переустановить."
  exit 1
}
try {
  Invoke-WebRequest -Uri $Url -OutFile $Zip
  $Actual = (Get-FileHash -Path $Zip -Algorithm SHA256).Hash.ToLowerInvariant()
  if ($Actual -ne $ExpectedSha256) {
    throw "SHA-256 не совпадает. Архив не будет распакован. Получено: $Actual"
  }
  New-Item -ItemType Directory -Path $Extract -Force | Out-Null
  Expand-Archive -LiteralPath $Zip -DestinationPath $Extract -Force
  Remove-Item -LiteralPath $Zip -Force
  Write-Host ""
  Write-Host "Архив проверен и распакован." -ForegroundColor Green
  Write-Host "Откройте папку: $Extract"
  Write-Host "Прочитайте README и используйте штатный запуск из комплекта. Для системных драйверов Windows может запросить права администратора."
  Write-Host "Если SmartScreen или антивирус предупреждает, не отключайте защиту; сначала проверьте источник и содержимое."
} catch {
  Write-Host "Ошибка установки: $($_.Exception.Message)" -ForegroundColor Red
  if (Test-Path $Zip) { Remove-Item -LiteralPath $Zip -Force }
  exit 1
}
