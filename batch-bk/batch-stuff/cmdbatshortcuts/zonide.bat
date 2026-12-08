rem 2026-07-28-23-16-09-PM
rem adding a zonide.exe start bat
rem base directory
rem c:\zonide
rem zonide.exe
rem c:\zonide\zonide.exe

rem cd C:\zonide\

rem start zonide.exe

rem powershell -Command "Start-Process cmd -WindowStyle Maximized -ArgumentList '/k cbool.bat & cd C:\zonide & start zonide.exe & exit' -Verb RunAs"

powershell -Command "Start-Process cmd -WindowStyle Maximized -ArgumentList '/k zonidestart.bat' -Verb RunAs"
