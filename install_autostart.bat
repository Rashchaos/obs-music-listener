@echo off
cd /d "%~dp0"
powershell -NoProfile -Command "$s=(New-Object -COM WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Startup')+'\MusicWatcher.lnk');$s.TargetPath='%~dp0music_watcher.vbs';$s.WorkingDirectory='%~dp0';$s.Save()"
start "" wscript.exe "%~dp0music_watcher.vbs"
echo Gotovo! Avtozapusk nastroen i zapushen.
pause
