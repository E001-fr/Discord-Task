@echo off
chcp 65001 > nul

powershell -Command ^
  "$path = \"$env:APPDATA\discord\settings.json\"; " ^
  "if (Test-Path $path) { " ^
  "  $json = Get-Content $path -Raw | ConvertFrom-Json; " ^
  "  if ($json.DANGEROUS_ENABLE_DEVTOOLS_ONLY_ENABLE_IF_YOU_KNOW_WHAT_YOURE_DOING -ne $true) { " ^
  "    Stop-Process -Name 'Discord' -Force -ErrorAction SilentlyContinue; " ^
  "    Start-Sleep -Seconds 2; " ^
  "    $json | Add-Member -MemberType NoteProperty -Name 'DANGEROUS_ENABLE_DEVTOOLS_ONLY_ENABLE_IF_YOU_KNOW_WHAT_YOURE_DOING' -Value $true -Force; " ^
  "    $json | ConvertTo-Json -Depth 10 | Set-Content $path -Encoding UTF8; " ^
  "  } " ^
  "}"

type ".\index.js" | clip

start "" "discord://https://discord.com"

timeout /t 6 /nobreak > nul

powershell -Command ^
  "$code = '[DllImport(\"user32.dll\")] public static extern bool SetForegroundWindow(IntPtr hWnd);'; " ^
  "$win = Add-Type -MemberDefinition $code -Name 'Win32' -Namespace 'Win32' -PassThru; " ^
  "$proc = Get-Process Discord | Where-Object { $_.MainWindowHandle -ne 0 } | Select-Object -First 1; " ^
  "$win::SetForegroundWindow($proc.MainWindowHandle); " ^
  "Start-Sleep -Milliseconds 700; " ^
  "$wshell = New-Object -ComObject wscript.shell; " ^
  "$wshell.SendKeys('^+I'); " ^
  "Start-Sleep -Seconds 2; " ^
  "$wshell.SendKeys('^v'); " ^
  "Start-Sleep -Milliseconds 500; " ^
  "$wshell.SendKeys('{ENTER}');"
