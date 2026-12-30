@echo off
rem Creates "House Copy.lnk" in this folder: a shortcut that opens House Copy and has its icon.
rem Keep this file, house-copy.ico and house-copy.html in the same folder.
rem Nothing is installed. If you move the folder, run this again.
setlocal DisableDelayedExpansion
set "APP_HOME=%~dp0"
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; try { $d=$env:APP_HOME.TrimEnd('\'); $i=Join-Path $d 'house-copy.ico'; $p=Join-Path $d 'house-copy.html'; foreach($f in 'house-copy.ico','house-copy.html'){ if(-not (Test-Path -LiteralPath (Join-Path $d $f))){ throw ($f+' was not found next to this file.') } }; $n=Join-Path $d 'House Copy.lnk'; $t=Join-Path (New-Object -ComObject Scripting.FileSystemObject).GetFolder($env:TEMP).ShortPath ('app-'+$PID+'.lnk'); $b=(New-Object -ComObject WScript.Shell).CreateShortcut($t); $b.TargetPath=$env:ComSpec; $b.Description='House Copy'; $b.Save(); Move-Item -LiteralPath $t -Destination $n -Force; $l=(New-Object -ComObject Shell.Application).NameSpace($d).ParseName('House Copy.lnk').GetLink; $l.Path=$p; $l.WorkingDirectory=$d; $l.ShowCommand=1; $l.SetIconLocation($i,0); $l.Save(); Write-Host 'Done. Created House Copy.lnk. You can move it to your Desktop.' } catch { Write-Host $_.Exception.Message; exit 1 }"
set "APP_RESULT=%errorlevel%"
if not defined APP_QUIET pause
exit /b %APP_RESULT%
