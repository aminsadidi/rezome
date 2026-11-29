@echo off
echo Ice crystal - VESTA
set VESTA="C:\Program Files\VESTA-win64\VESTA.exe"
if exist %VESTA% (
  start "" %VESTA% "%~dp0ice.cif"
) else (
  echo VESTA peyda nashod. file ice.cif ra dasti dar VESTA baz konid.
  pause
)
