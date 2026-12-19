rem 2026-12-19-14-49-00-PM
rem this reencodes all mp4s in the directory
rem 960 400

rem chdir /D d:
cd C:\vc

md c:\vc\t

md c:\vc\d

for %%f in (*.mp4) do (

rem this works, reasonably fast, reasonably watchable, a few blocks every once in a while
rem ffmpeg -i "%%f" -c:v copy -c:a copy -c:v libx265 -preset ultrafast "%%~nf-re-x265-copy.mkv"
ffmpeg -i "%%f" -c:a copy -c:v libx265 -preset ultrafast -vf "scale=960:400" "%%~nf-re-x265-960-400.mp4"

rem 2026-11-27-22-52-14-PM
rem this is for no blocks and testing later
rem original wip cmd
rem ffmpeg -i input.mp4 -c:v libx265 -crf 17 -preset slow -pix_fmt yuv420p10le -x265-params "no-sao=1:aq-mode=3:deblock=-1,-1" -c:a copy output.mkv

timeout /t 4 /nobreak

rem move re encoded to temp folder
move /y "%%~nf-re-x265-960-400.mp4" "C:\vc\t"

timeout /t 4 /nobreak

rem move original to done folder
move /y "%%f" "C:\vc\d"

timeout /t 4 /nobreak

)

