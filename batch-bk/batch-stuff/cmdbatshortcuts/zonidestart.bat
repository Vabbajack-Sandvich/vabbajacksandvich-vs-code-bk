rem 2026-12-08-11-00-20-AM
rem for starting zonide.exe
rem this is the for the power shell container
call cbool.bat
timeout /t 2 /nobreak
cd C:\zonide
taskkill /IM zonide.exe
timeout /t 2 /nobreak
start zonide.exe
timeout /t 2 /nobreak
exit
