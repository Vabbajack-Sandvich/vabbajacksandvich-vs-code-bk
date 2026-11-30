rem 2026-11-29-14-29-23-PM
rem this converts every gif in to mp4

rem chdir /D d:

cd C:\vc

rem md c:\vc\t

for %%f in (*.gif) do (

ffmpeg -i "%%f" -movflags faststart -pix_fmt yuv420p -vf "scale=trunc(iw/2)*2:trunc(ih/2)*2" "%%~nf_.mp4"

rem pause
timeout /t 1 /nobreak

rem delete original file
rem echo "deleting - %%f"
rem del /f /q "%%f"

rem pause
rem timeout /t 1 /nobreak

)
