@echo off
chcp 65001 >nul
cls

REM Establecer colores
color F0

:start
cls
echo Menu de opciones
echo.
echo 1. Suspender
echo 2. Apagar
echo 3. Reiniciar
echo 4. Abrir Edge
echo 5. Ver parrot en vivo
echo 6. Salir
echo.

REM Restablecer colores después del menú
color

set /p choice=Selecciona una opcion: 

if "%choice%"=="1" goto suspend
if "%choice%"=="2" goto shutdown
if "%choice%"=="3" goto restart
if "%choice%"=="4" goto open_edge
if "%choice%"=="5" goto parrot_live
if "%choice%"=="6" goto exit

echo Opcion no valida.
timeout 2 >nul
goto start

:suspend
echo Suspender el sistema...
timeout 2 >nul
choice /m "¿Deseas continuar suspendiendo? (S/N)"
if "%errorlevel%"=="1" (
    color 0A
    rundll32.exe powrprof.dll,SetSuspendState 0,1,0
) else (
    goto start
)
goto start

:shutdown
echo Apagar el sistema...
timeout 2 >nul
choice /m "¿Deseas continuar apagando? (S/N)"
if "%errorlevel%"=="1" (
    color 0B
    shutdown.exe /s /t 0
) else (
    goto start
)
goto start

:restart
echo Reiniciar el sistema...
timeout 2 >nul
choice /m "¿Deseas continuar reiniciando? (S/N)"
if "%errorlevel%"=="1" (
    color 0C
    shutdown.exe /r /t 0
) else (
    goto start
)
goto start

:open_edge
echo Abriendo Microsoft Edge...
timeout 2 >nul
color 0D
start microsoft-edge:
goto start

:parrot_live
echo Mostrando el parrot en vivo...
timeout 2 >nul
curl parrot.live
goto start

:exit
echo Saliendo del menu.
timeout 2 >nul
