@echo off
reg query "HKCU\Software\Google\Chrome\NativeMessagingHosts\com.orca.host" /ve
echo Expected manifest: %~dp0com.orca.host.json
if exist "%~dp0com.orca.host.json" type "%~dp0com.orca.host.json"
pause
