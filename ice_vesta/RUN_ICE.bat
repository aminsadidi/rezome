@echo off
setlocal
cd /d "%~dp0"
set "CIF=%~dp0ice_Ih.cif"
set "VESTA="

if exist "C:\Program Files\VESTA-win64\VESTA.exe" set "VESTA=C:\Program Files\VESTA-win64\VESTA.exe"
if exist "C:\Program Files\VESTA\VESTA.exe" set "VESTA=C:\Program Files\VESTA\VESTA.exe"
if exist "C:\Program Files (x86)\VESTA\VESTA.exe" set "VESTA=C:\Program Files (x86)\VESTA\VESTA.exe"
if exist "C:\VESTA-win64\VESTA.exe" set "VESTA=C:\VESTA-win64\VESTA.exe"
if exist "C:\VESTA\VESTA.exe" set "VESTA=C:\VESTA\VESTA.exe"
if exist "%USERPROFILE%\Desktop\VESTA-win64\VESTA.exe" set "VESTA=%USERPROFILE%\Desktop\VESTA-win64\VESTA.exe"
if exist "%USERPROFILE%\Downloads\VESTA-win64\VESTA.exe" set "VESTA=%USERPROFILE%\Downloads\VESTA-win64\VESTA.exe"

if defined VESTA goto run

echo VESTA.exe was not found automatically. Searching drive C: ...
for /f "delims=" %%F in ('where /r C:\ VESTA.exe 2^>nul') do (
  set "VESTA=%%F"
  goto run
)

echo VESTA not found. Opening the CIF file with the default program...
start "" "%CIF%"
pause
goto end

:run
echo Opening ice structure in: %VESTA%
start "" "%VESTA%" "%CIF%"

:end
endlocal
