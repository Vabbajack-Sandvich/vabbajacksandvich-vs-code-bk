rem 2026-12-21-01-10-42-AM
rem this is to start an admin window
rem to start 7 days to die
rem ===========
rem runs a backup first
rem it runs the unblocking firewall rules registry file
rem then uses power shell to click yes
rem then space for the prompts
rem then starts the 7 days to die

cd c:\
cls
powershell -Command "Start-Process cmd -WindowStyle Maximized -ArgumentList '/k 7days-start-interior.bat' -Verb RunAs"
