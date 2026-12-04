@echo off
setlocal
cd /d "%~dp0"
title ISC - Realidad Aumentada
color 0B

echo ================================================
echo  ISC - REALIDAD AUMENTADA
echo ================================================
echo.
echo Iniciaremos el servidor local en el puerto 8000.
echo Se abrira http://localhost:8000 en tu navegador.
echo Para detenerlo, presiona Ctrl+C en esta ventana.
echo.
where py >nul 2>&1
if %errorlevel%==0 goto CON_PY
where python >nul 2>&1
if %errorlevel%==0 goto CON_PYTHON

echo ERROR: No se encontro Python instalado.
echo Instala Python o ejecuta la extension Live Server de VS Code.
pause
exit /b 1

:CON_PY
start "" "http://localhost:8000"
py -m http.server 8000
pause
exit /b

:CON_PYTHON
start "" "http://localhost:8000"
python -m http.server 8000
pause
