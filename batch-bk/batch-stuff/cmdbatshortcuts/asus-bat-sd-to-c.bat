chdir /d G:

rem cd c:\cmdbatshortcuts
cd g:\xfer\cmdbatshortcuts

rem robocopy "g:\xfer\cmdbatshortcuts" "C:\cmdbatshortcuts" /E /XO
robocopy "g:\xfer\cmdbatshortcuts" "C:\cmdbatshortcuts" /E

rem cd C:\ffmpeg-batch
cd g:\xfer\ffmpeg-batch

rem robocopy "g:\xfer\ffmpeg-batch" "C:\ffmpeg-batch" /E /XO
robocopy "g:\xfer\ffmpeg-batch" "C:\ffmpeg-batch" /E

chdir /d c:\
cd c:\

pause
