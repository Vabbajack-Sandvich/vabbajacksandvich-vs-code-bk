rem 2026-11-29-13-43-37-PM
rem wemb to mp4 with delete
cd C:\vc
rem cd C:\downloads
for %%f in (*.webm) do (
rem ffmpeg -y -i "%%f" "%%~nf.mp3"
echo "file - %%f"
ffmpeg -y -i "%%f" "%%~nf.mp4"
rem pause
rem delete original png
echo "deleting - %%f"
del /f /q "%%f"
timeout /t 1 /nobreak
)

