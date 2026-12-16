# ChatGPT Zapret — диагностика доступности сервисов
# Только DNS + TCP/443. Скрипт не меняет настройки сети и не обходит блокировки.

$targets = @(
    @{ Name = "YouTube"; Host = "www.youtube.com" },
    @{ Name = "YouTube API"; Host = "youtubei.googleapis.com" },
    @{ Name = "Discord"; Host = "discord.com" },
    @{ Name = "Discord API"; Host = "discord.com" },
    @{ Name = "ChatGPT"; Host = "chatgpt.com" },
    @{ Name = "OpenAI"; Host = "openai.com" },
    @{ Name = "OpenAI API"; Host = "api.openai.com" }
)

Write-Host ""
Write-Host "CHATGPT ZAPRET — ПРОВЕРКА СОЕДИНЕНИЯ" -ForegroundColor Cyan
Write-Host "Проверка DNS и TCP-порта 443. Это НЕ тест обхода блокировки."
Write-Host ""

foreach ($target in $targets) {
    try {
        $resolved = Resolve-DnsName -Name $target.Host -ErrorAction Stop | Select-Object -First 1
        $tcp = Test-NetConnection -ComputerName $target.Host -Port 443 -InformationLevel Quiet -WarningAction SilentlyContinue
        if ($tcp) {
            Write-Host ("[OK]   {0}: DNS найден, TCP/443 доступен" -f $target.Name) -ForegroundColor Green
        } else {
            Write-Host ("[FAIL] {0}: DNS найден, TCP/443 недоступен" -f $target.Name) -ForegroundColor Red
        }
    } catch {
        Write-Host ("[FAIL] {0}: не удалось разрешить DNS-имя {1}" -f $target.Name, $target.Host) -ForegroundColor Red
    }
}

Write-Host ""
Read-Host "Нажми Enter, чтобы закрыть окно"
