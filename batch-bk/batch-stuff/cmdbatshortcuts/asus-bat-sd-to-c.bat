chdir /d G:

rem cd c:\cmdbatshortcuts
cd g:\xfer\cmdbatshortcuts

robocopy "g:\xfer\cmdbatshortcuts" "C:\cmdbatshortcuts" /E /XO

rem cd C:\ffmpeg-batch
cd g:\xfer\ffmpeg-batch

robocopy "g:\xfer\ffmpeg-batch" "C:\ffmpeg-batch" /E /XO

chdir /d c:\
cd c:\

pause
