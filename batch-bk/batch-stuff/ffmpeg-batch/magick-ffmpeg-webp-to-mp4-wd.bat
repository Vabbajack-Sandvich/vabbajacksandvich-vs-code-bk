rem 2026-11-29-14-29-23-PM
rem this requires image magick and ffmpeg
rem this converts every webp in to mp4

rem chdir /D d:

cd C:\vc

rem md c:\vc\t

for %%f in (*.webp) do (
rem magick "%%f" "C:\vc\t\%%~nf.gif"
magick "%%f" "%%~nf.gif"
rem pause
timeout /t 1 /nobreak

rem )

rem cd c:\vc\t

rem for %%f in (*.gif) do (

rem ffmpeg -i "%%f" -movflags faststart -pix_fmt yuv420p -vf "scale=trunc(iw/2)*2:trunc(ih/2)*2" "%%~nf_.mp4"
timeout /t 1 /nobreak

ffmpeg -i "%%~nf.gif" -movflags faststart -pix_fmt yuv420p -vf "scale=trunc(iw/2)*2:trunc(ih/2)*2" "%%~nf_.mp4"

rem pause
timeout /t 1 /nobreak

rem delete original webp
echo "deleting - %%f"
del /f /q "%%f"

rem pause
timeout /t 1 /nobreak

echo "deleting - %%~nf.gif"
del /f /q "%%~nf.gif"

)
