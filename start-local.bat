@echo off
title Little Kingdom Chess - Made by Kamlesh Singh Kotwal
cd /d "%~dp0"
if not exist "node_modules" (
  echo Installing dependencies...
  call npm install
)
echo Starting Little Kingdom Chess locally...
call npm run dev
