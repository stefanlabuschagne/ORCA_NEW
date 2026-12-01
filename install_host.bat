@echo off
setlocal
set "ORCA_DIR=%~dp0"
if not exist "%ORCA_DIR%orca_native_host.exe" (echo Bridge EXE missing. & pause & exit /b 1)
if not exist "%ORCA_DIR%ORCA.exe" (echo ORCA.exe missing. & pause & exit /b 1)
set "ORCA_ID="
echo Copy the ID of the corrected extension from chrome://extensions
set /p "ORCA_ID=Chrome extension ID: "
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $id=$env:ORCA_ID; if ($id -cnotmatch '^[a-p]{32}$') { throw 'Invalid extension ID: expected 32 lowercase letters a-p' }; $dir=$env:ORCA_DIR; $m=@{name='com.orca.host';description='ORCA Native Messaging Bridge';path=(Join-Path $dir 'orca_native_host.exe');type='stdio';allowed_origins=@('chrome-extension://'+$id+'/')}; $manifest=Join-Path $dir 'com.orca.host.json'; [IO.File]::WriteAllText($manifest,($m | ConvertTo-Json -Depth 3),(New-Object System.Text.UTF8Encoding($false)));"
if errorlevel 1 (echo Manifest creation failed. & pause & exit /b 1)
reg add "HKCU\Software\Google\Chrome\NativeMessagingHosts\com.orca.host" /ve /t REG_SZ /d "%ORCA_DIR%com.orca.host.json" /f
if errorlevel 1 (echo Registry registration failed. & pause & exit /b 1)
reg query "HKCU\Software\Google\Chrome\NativeMessagingHosts\com.orca.host" /ve
echo Registered. Reload the extension and select Test connection.
pause
