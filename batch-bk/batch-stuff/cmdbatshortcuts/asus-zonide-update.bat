rem 2026-12-08-11-06-09-AM
rem this is for copying the sd zonide folder to the disk
rem then it closes and reopens zonide.exe

powershell -Command "Start-Process cmd -WindowStyle Maximized -ArgumentList '/k asus-zonide-update-contents.bat' -Verb RunAs"
