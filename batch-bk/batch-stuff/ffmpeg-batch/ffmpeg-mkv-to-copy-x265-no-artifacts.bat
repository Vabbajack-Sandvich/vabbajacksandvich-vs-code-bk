rem 2026-11-24-08-45-25-AM
rem changing to just copy whatever mkv scale etc
rem to reencode with x265 for compression
rem 2026-11-24-08-43-15-AM
rem changing to 406 720
rem 2026-11-20-19-42-46-PM
rem making mkv only version
rem 2026-11-20-19-41-37-PM
rem changing to mkv to mp4
rem 2026-11-20-07-15-44-AM
rem changing to x265
rem 2026-11-20-06-47-10-AM
rem changing to 960 400
rem 2026-11-20-06-41-39-AM
rem changing to 1280 720
rem 2026-11-20-06-32-12-AM
rem changing to 24 fps
rem ading 2 mb flag
rem 3-7-2025
rem this reencodes all mp4s in the directory
rem 960 540

rem chdir /D d:
cd C:\vc

md c:\vc\t

md c:\vc\d

for %%f in (*.mkv) do (

rem this works, reasonably fast, reasonably watchable, a few blocks every once in a while
rem ffmpeg -i "%%f" -c:v copy -c:a copy -c:v libx265 -preset ultrafast "%%~nf-re-x265-copy.mkv"

rem 2026-11-27-22-52-14-PM
rem this is for no blocks and testing later
rem original wip cmd
rem ffmpeg -i input.mp4 -c:v libx265 -crf 17 -preset slow -pix_fmt yuv420p10le -x265-params "no-sao=1:aq-mode=3:deblock=-1,-1" -c:a copy output.mkv
rem ffmpeg -i "%%f" -c:a copy -c:v libx265 -crf 17 -preset ultrafast -pix_fmt yuv420p10le -x265-params "no-sao=1:aq-mode=3:deblock=-1,-1" "%%~nf-re-x265-copy-na.mkv"

rem ffmpeg -i "%%f" -c:a copy -c:v libx265 -crf 17 -preset slow -pix_fmt yuv420p10le -x265-params "no-sao=1:aq-mode=3:deblock=-1,-1" "%%~nf-re-x265-copy-na.mkv"

rem ffmpeg -i "%%f" -c:a copy -c:v libx265 -crf 20 -preset slow -pix_fmt yuv420p10le -x265-params "no-sao=1:aq-mode=3:deblock=-1,-1" "%%~nf-re-x265-copy-na.mkv"

ffmpeg -i "%%f" -c:a copy -c:v libx265 -crf 17 -preset slow -pix_fmt yuv420p10le -x265-params "no-sao=1:aq-mode=3:deblock=-1,-1" "%%~nf-re-x265-copy-na.mkv"

timeout /t 4 /nobreak

rem move re encoded to temp folder
move /y "%%~nf-re-x265-copy-na.mkv" "C:\vc\t"

timeout /t 4 /nobreak

rem move original to done folder
move /y "%%f" "C:\vc\d"

timeout /t 4 /nobreak

)

