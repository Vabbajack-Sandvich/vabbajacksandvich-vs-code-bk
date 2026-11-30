rem this converts every webp in to jpg

rem chdir /D d:
cd C:\vc

for %%f in (*.webp) do (
rem ffmpeg -y -i "%%f" "%%~nf.jpg"
ffmpeg -y -i "%%f" -frames:v 1 -vf "format=yuv420p" -q:v 2 "%%~nf.jpg"
rem pause
timeout /t 1 /nobreak
)
