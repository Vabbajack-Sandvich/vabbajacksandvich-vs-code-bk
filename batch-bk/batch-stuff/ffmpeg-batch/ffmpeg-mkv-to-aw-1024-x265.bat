rem 2026-12-30-18-22-47-PM
rem when to use map:
rem scale whichever the larger number
rem above the target height or width
rem to where both will be in range
rem using the larger number to decide
rem should always work
rem example test
rem 1080 1920
rem if i used the auto height
rem it would be 1280 width 2276 height
rem so i would have to use the auto width version
rem the 1024 height

rem simple version
rem between width or height, pick the larger number
rem that is above the either target number
rem then scale using if the height or width was higher
rem dont use numbers below target numbers
rem use copy for that

rem 2026-12-30-04-16-26-AM
rem mkv version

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
rem this reencodes all mkvs in the directory
rem max screen res second screen
rem 1280 1024
rem 5:4

rem making this batch resize all the max widths to the max screen
rem and letting it recalculate the height
rem try to only use for downscaling

rem # Resize to 720p height and auto-calculate width
rem ffmpeg -i source.mkv -vf "scale=-2:720" -c:a copy resized.mkv
rem using -2 auto calculates the other scale
rem # Resize to 1280px width and auto-calculate height
rem ffmpeg -i source.mkv -vf "scale=1280:-2" -c:a copy resized.mkv

rem chdir /D d:
cd C:\vc

md c:\vc\t

md c:\vc\d

for %%f in (*.mkv) do (

rem this works, reasonably fast, reasonably watchable, a few blocks every once in a while
rem ffmpeg -i "%%f" -c:v copy -c:a copy -c:v libx265 -preset ultrafast "%%~nf-re-x265-copy.mkv"
rem ffmpeg -i "%%f" -c:a copy -c:v libx265 -preset ultrafast -vf "scale=1280:-2" "%%~nf-re-x265-1280-ah.mkv"
ffmpeg -i "%%f" -c:a copy -c:v libx265 -preset ultrafast -vf "scale=-2:1024" "%%~nf-re-x265-aw-1024.mkv"

rem 2026-11-27-22-52-14-PM
rem this is for no blocks and testing later
rem original wip cmd
rem ffmpeg -i input.mkv -c:v libx265 -crf 17 -preset slow -pix_fmt yuv420p10le -x265-params "no-sao=1:aq-mode=3:deblock=-1,-1" -c:a copy output.mkv

timeout /t 4 /nobreak

rem move re encoded to temp folder
move /y "%%~nf-re-x265-aw-1024.mkv" "C:\vc\t"

timeout /t 4 /nobreak

rem move original to done folder
move /y "%%f" "C:\vc\d"

timeout /t 4 /nobreak

)

