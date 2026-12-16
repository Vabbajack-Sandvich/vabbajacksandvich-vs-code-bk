rem 2026-12-15-18-37-16-PM
rem updating to scale all output to
rem 1280 720
rem meant for 16 : 9
rem 1920 1080
rem 2026-11-28-15-34-07-PM
rem changing to mp4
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

for %%f in (*.mp4) do (

rem this works, reasonably fast, reasonably watchable, a few blocks every once in a while
rem ffmpeg -i "%%f" -c:v copy -c:a copy -c:v libx265 -preset ultrafast "%%~nf-re-x265-copy.mkv"
ffmpeg -i "%%f" -c:a copy -c:v libx265 -preset ultrafast -vf "scale=1280:720" "%%~nf-re-x265-1280-720.mp4"

rem 2026-11-27-22-52-14-PM
rem this is for no blocks and testing later
rem original wip cmd
rem ffmpeg -i input.mp4 -c:v libx265 -crf 17 -preset slow -pix_fmt yuv420p10le -x265-params "no-sao=1:aq-mode=3:deblock=-1,-1" -c:a copy output.mkv

timeout /t 4 /nobreak

rem move re encoded to temp folder
move /y "%%~nf-re-x265-1280-720.mp4" "C:\vc\t"

timeout /t 4 /nobreak

rem move original to done folder
move /y "%%f" "C:\vc\d"

timeout /t 4 /nobreak

)

