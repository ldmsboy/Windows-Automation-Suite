@echo off
chcp 65001 >nul

echo === Calculadora ===

REM Solicitar números al usuario
set /p num1=Ingrese el primer número: 
set /p num2=Ingrese el segundo número: 

REM Mostrar opciones de operación al usuario
echo Seleccione la operación a realizar:
echo 1. Suma
echo 2. Resta
echo 3. Multiplicación
echo 4. División

REM Solicitar la opción al usuario
set /p opcion=Ingrese el número de la operación deseada: 

REM Realizar la operación seleccionada por el usuario
if "%opcion%"=="1" (
    set /a resultado=%num1% + %num2%
    echo El resultado de la suma es: %resultado%
) else if "%opcion%"=="2" (
    set /a resultado=%num1% - %num2%
    echo El resultado de la resta es: %resultado%
) else if "%opcion%"=="3" (
    set /a resultado=%num1% * %num2%
    echo El resultado de la multiplicación es: %resultado%
) else if "%opcion%"=="4" (
    if "%num2%"=="0" (
        echo Error: no se puede dividir entre cero.
    ) else (
        set /a resultado=%num1% / %num2%
        echo El resultado de la división es: %resultado%
    )
) else (
    echo Opción inválida.
)

pause
