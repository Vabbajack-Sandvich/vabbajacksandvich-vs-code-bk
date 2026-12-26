rem 2026-12-26-08-17-18-AM
rem general paste bin
rem to do text to speech
rem uses:
rem c:\tts
rem ts.txt
rem this expects ffmpeg to be installed
rem openwhispr to be installed
rem the local libraries to be installed
rem espeak to be installed
rem winamp to be installed
rem and all of the paths to be added
rem to the environment variables
rem C:\Program Files\OpenWhispr
rem C:\Program Files\eSpeak NG
rem C:\ffmpeg\bin

cd c:\tts

rem start "" "C:\Program Files (x86)\Winamp\winamp.exe" /ADD "C:\Music\song.mp3"

del /f /q "ts.mp3"

timeout /t 1 /nobreak

rem espeak-ng -f "ts.txt" --stdout | ffmpeg -i - -ar 44100 -ac 2 -ab 192k -f mp3 ts.mp3

rem espeak-ng -v en-us -f "ts.txt" --stdout | ffmpeg -i - -ar 44100 -ac 2 -ab 192k -f mp3 ts.mp3

espeak-ng -v en-us+klatt2 -f "ts.txt" --stdout | ffmpeg -i - -ar 44100 -ac 2 -ab 192k -f mp3 ts.mp3

rem espeak-ng -v it -f "ts.txt" --stdout | ffmpeg -i - -ar 44100 -ac 2 -ab 192k -f mp3 ts.mp3

timeout /t 1 /nobreak

start winamp C:\tts\ts.mp3
