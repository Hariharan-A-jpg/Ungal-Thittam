@echo off
cd /d "%~dp0backend"
echo Starting FastAPI Backend Server on port 9000...
py -m uvicorn app.main:app --reload --port 9000 --host 127.0.0.1
pause
