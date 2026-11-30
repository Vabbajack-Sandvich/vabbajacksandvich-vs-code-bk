@echo off
rem 2026-11-30-03-31-33-AM
rem ssm
rem start scrap mechanic
rem going to need to
rem run it as its own
rem admin window

cd C:\
cls

powershell -Command "Start-Process cmd -WindowStyle Maximized -ArgumentList '/k ssmaw.bat' -Verb RunAs"
