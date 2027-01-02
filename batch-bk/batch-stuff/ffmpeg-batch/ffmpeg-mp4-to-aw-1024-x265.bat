rem 2026-12-30-04-07-21-AM
rem this is the auto width version
rem where the auto height wouldnt work
rem to maintain
rem 1280 1024
rem example
rem 1080 1216
rem if i ran the auto height one it would make the larger height already bigger
rem so i have to use this one for ones like those
rem should be
rem 909 1024
rem but ffmpeg will round up to
rem 910 1024
rem which is the point of the auto height version
rem its for odd resolutions
rem have to use the right version for the right aspect ratios
rem basically any non standard above
rem 1280 1024 in either direction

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
rem ffmpeg -i "%%f" -c:a copy -c:v libx265 -preset ultrafast -vf "scale=1280:-2" "%%~nf-re-x265-1280-ah.mp4"
ffmpeg -i "%%f" -c:a copy -c:v libx265 -preset ultrafast -vf "scale=-2:1024" "%%~nf-re-x265-aw-1024.mp4"

rem 2026-11-27-22-52-14-PM
rem this is for no blocks and testing later
rem original wip cmd
rem ffmpeg -i input.mp4 -c:v libx265 -crf 17 -preset slow -pix_fmt yuv420p10le -x265-params "no-sao=1:aq-mode=3:deblock=-1,-1" -c:a copy output.mp4

timeout /t 4 /nobreak

rem move re encoded to temp folder
move /y "%%~nf-re-x265-aw-1024.mp4" "C:\vc\t"

timeout /t 4 /nobreak

rem move original to done folder
move /y "%%f" "C:\vc\d"

timeout /t 4 /nobreak

)

