rem 2026-12-07-18-54-14-PM
rem loops mp4 5 times keeping scale resolution etc

rem chdir /D d:
cd C:\vc

md c:\vc\t

md c:\vc\d

for %%f in (*.mp4) do (

rem ffmpeg -stream_loop 3 -i input.mp4 -c copy output.mp4

rem ffmpeg -i "%%f" -c:a copy -c:v libx265 -preset ultrafast "%%~nf-loop-5x.mp4"

ffmpeg -stream_loop 5 -i "%%f" -c copy -preset ultrafast "%%~nf-loop-5x.mp4"

timeout /t 4 /nobreak

rem move re encoded to temp folder
move /y "%%~nf-loop-5x.mp4" "C:\vc\t"

timeout /t 4 /nobreak

rem move original to done folder
move /y "%%f" "C:\vc\d"

timeout /t 4 /nobreak

)

