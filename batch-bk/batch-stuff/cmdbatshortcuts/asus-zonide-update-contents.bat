rem 2026-12-08-11-00-20-AM
rem adding asus update
rem for starting zonide.exe
rem this is the for the power shell container
call cbool.bat
timeout /t 2 /nobreak
taskkill /IM zonide.exe
timeout /t 2 /nobreak
chdir /d G:
cd g:\xfer\zonide
robocopy "g:\xfer\zonide" "C:\zonide" /E
timeout /t 2 /nobreak
cd C:\zonide
start zonide.exe
timeout /t 2 /nobreak
exit
