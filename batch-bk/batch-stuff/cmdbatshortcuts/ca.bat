rem 2026-11-21-22-10-14-PM
rem this opens an admin prompt
rem with a short bat name
cd c:\
cls
rem cpoot
rem powershell -Command "Start-Process cmd -WindowStyle Maximized -ArgumentList '/k cpoot.bat' -Verb RunAs"
rem cbool
powershell -Command "Start-Process cmd -WindowStyle Maximized -ArgumentList '/k cbool.bat' -Verb RunAs"
