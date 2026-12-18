@echo off
cd /d D:\www\chat\site-home
set MODE=proxy
set HOST=127.0.0.1
set PORT=3107
where node >nul 2>&1
if %errorlevel%==0 (
  node server.js
) else (
  "C:\Users\Administrator\.workbuddy\binaries\node\versions\22.23.4-6\node.exe" server.js
)
