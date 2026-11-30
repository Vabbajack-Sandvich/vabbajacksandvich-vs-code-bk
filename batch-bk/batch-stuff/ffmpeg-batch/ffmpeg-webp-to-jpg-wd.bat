rem 2026-11-29-13-43-37-PM
rem wemp to jpg with delete
cd C:\vc
rem cd C:\downloads
for %%f in (*.webp) do (
rem ffmpeg -y -i "%%f" "%%~nf.mp3"
echo "file - %%f"
ffmpeg -y -i "%%f" "%%~nf.jpg"
rem pause
rem delete original png
echo "deleting - %%f"
del /f /q "%%f"
timeout /t 1 /nobreak
)

