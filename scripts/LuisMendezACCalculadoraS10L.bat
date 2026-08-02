@echo off

echo === Calculadora ===

REM Solicitar numeros al usuario
set /p num1=Ingrese el primer nÃºmero: 
set /p num2=Ingrese el segundo nÃºmero: 

REM Mostrar opciones de operaciÃ³n al usuario
echo Seleccione la operaciÃ³n a realizar:
echo 1. Suma
echo 2. Resta
echo 3. MultiplicaciÃ³n
echo 4. DivisiÃ³n

REM Solicitar la opciÃ³n al usuario
set /p opcion=Ingrese el nÃºmero de la operaciÃ³n deseada: 

REM Realizar la operaciÃ³n seleccionada por el usuario
if %opcion% equ 1 (
    set /a resultado=%num1% + %num2%
    echo El resultado de la suma es: %resultado%
) else if %opcion% equ 2 (
    set /a resultado=%num1% - %num2%
    echo El resultado de la resta es: %resultado%
) else if %opcion% equ 3 (
    set /a resultado=%num1% * %num2%
    echo El resultado de la multiplicaciÃ³n es: %resultado%
) else if %opcion% equ 4 (
    set /a resultado=%num1% / %num2%
    echo El resultado de la divisiÃ³n es: %resultado%
) else (
    echo OpciÃ³n invÃ¡lida.
)

pause
