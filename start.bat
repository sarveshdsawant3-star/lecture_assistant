@echo off
rem 
rem 

rem 
tasklist /fi "imagename eq ollama.exe" | find /i "ollama.exe" >nul || start "" "%LOCALAPPDATA%\Programs\Ollama\ollama app.exe"

start "Lecture Assistant - Backend" cmd /k "cd /d "%~dp0backend" && venv\Scripts\python -m uvicorn main:app --reload --port 8000"
start "Lecture Assistant - Frontend" cmd /k "cd /d "%~dp0frontend" && npm run dev"

echo Waiting for the backend to load its AI models...
timeout /t 30 /nobreak >nul
start "" http://localhost:5173/workspace
