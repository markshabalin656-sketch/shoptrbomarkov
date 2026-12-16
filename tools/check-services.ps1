# ChatGPT Zapret — HTTPS connectivity diagnostics
# This script only checks TCP/443 reachability. It does NOT bypass blocking.

$targets = @(
    @{ Name = "YouTube"; Host = "www.youtube.com" },
    @{ Name = "Discord"; Host = "discord.com" },
    @{ Name = "Discord API"; Host = "discord.com" },
    @{ Name = "ChatGPT"; Host = "chatgpt.com" },
    @{ Name = "OpenAI API"; Host = "api.openai.com" }
)

Write-Host ""
Write-Host "ChatGPT Zapret — connection check" -ForegroundColor Cyan
Write-Host "Checking TCP port 443. This is not a bypass test."
Write-Host ""

foreach ($target in $targets) {
    $result = Test-NetConnection -ComputerName $target.Host -Port 443 -WarningAction SilentlyContinue
    if ($result.TcpTestSucceeded) {
        Write-Host ("[OK]   {0} ({1})" -f $target.Name, $target.Host) -ForegroundColor Green
    } else {
        Write-Host ("[FAIL] {0} ({1})" -f $target.Name, $target.Host) -ForegroundColor Red
    }
}

Write-Host ""
Read-Host "Press Enter to close"
