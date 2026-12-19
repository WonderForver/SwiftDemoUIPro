@echo off
setlocal
cd /d "%~dp0"
set "out=SwiftDemo-V4-Win64.zip"
if exist "%out%" goto verify
copy /b SwiftDemo-V4-Win64.zip.001+SwiftDemo-V4-Win64.zip.002+SwiftDemo-V4-Win64.zip.003+SwiftDemo-V4-Win64.zip.004 "%out%" || goto fail
:verify
powershell.exe -NoProfile -Command "if ((Get-FileHash -LiteralPath 'SwiftDemo-V4-Win64.zip' -Algorithm SHA256 -ErrorAction Stop).Hash -ne '7fbc5d06ebf4abc6de8d9d3621da2304b135027b2aaed870060827680f46ad51') {exit 1}" || goto fail
echo Verified. Extract SwiftDemo-V4-Win64.zip to a new folder.
pause
exit /b 0
:fail
echo Verification failed. Check all four parts and use a fresh directory.
pause
exit /b 1
