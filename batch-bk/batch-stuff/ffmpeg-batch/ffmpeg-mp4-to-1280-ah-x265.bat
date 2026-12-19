rem 2026-12-19-14-49-00-PM
rem this reencodes all mp4s in the directory
rem max screen res second screen
rem 1280 1024
rem 5:4

rem making this batch resize all the max widths to the max screen
rem and letting it recalculate the height
rem try to only use for downscaling

rem # Resize to 720p height and auto-calculate width
rem ffmpeg -i source.mp4 -vf "scale=-2:720" -c:a copy resized.mp4
rem using -2 auto calculates the other scale
rem # Resize to 1280px width and auto-calculate height
rem ffmpeg -i source.mp4 -vf "scale=1280:-2" -c:a copy resized.mp4

rem chdir /D d:
cd C:\vc

md c:\vc\t

md c:\vc\d

for %%f in (*.mp4) do (

rem this works, reasonably fast, reasonably watchable, a few blocks every once in a while
rem ffmpeg -i "%%f" -c:v copy -c:a copy -c:v libx265 -preset ultrafast "%%~nf-re-x265-copy.mp4"
ffmpeg -i "%%f" -c:a copy -c:v libx265 -preset ultrafast -vf "scale=1280:-2" "%%~nf-re-x265-1280-ah.mp4"

rem 2026-11-27-22-52-14-PM
rem this is for no blocks and testing later
rem original wip cmd
rem ffmpeg -i input.mp4 -c:v libx265 -crf 17 -preset slow -pix_fmt yuv420p10le -x265-params "no-sao=1:aq-mode=3:deblock=-1,-1" -c:a copy output.mp4

timeout /t 4 /nobreak

rem move re encoded to temp folder
move /y "%%~nf-re-x265-1280-ah.mp4" "C:\vc\t"

timeout /t 4 /nobreak

rem move original to done folder
move /y "%%f" "C:\vc\d"

timeout /t 4 /nobreak

)

