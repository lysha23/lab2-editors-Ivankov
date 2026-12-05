@echo off
chcp 65001 >nul
setlocal EnableExtensions EnableDelayedExpansion
pushd "%~dp0"
set "RESULT1=не выполнен"
set "RESULT2=не выполнен"
set "RESULT3=не выполнен"
:menu
echo.
echo ЛАБОРАТОРНАЯ 2. ВАРИАНТ 2. ИВАНКОВ
echo 1. Выбор редактора
echo 2. Инспекция кода
echo 3. Сравнение WSM
echo 4. Все модули и отчёт
echo 5. Выход
choice /c 12345 /n
set "selection=!errorlevel!"
if !selection! equ 5 goto done
if !selection! equ 1 call "%~dp0chapter1.bat"
if !selection! equ 2 call "%~dp0chapter2.bat"
if !selection! equ 3 call "%~dp0chapter3.bat"
if !selection! equ 4 goto all
goto menu
:all
for %%F in (chapter1.bat chapter2.bat chapter3.bat) do if not exist "%~dp0%%F" (
 echo Отсутствует %%F. Восстановите файл.
 goto menu
)
call "%~dp0chapter1.bat"
call "%~dp0chapter2.bat"
call "%~dp0chapter3.bat"
>"%~dp0report.txt" (
 echo Лабораторная 2. Вариант 2. Иванков Илья Александрович.
 echo Дата: !date! !time!
 echo Рекомендация: !RESULT1!
 echo Ревьюер: !RESULT2!
 echo WSM: !RESULT3!
)
if errorlevel 1 (
 echo Не удалось записать report.txt.
) else (
 type "%~dp0report.txt"
 echo Отчёт: %~dp0report.txt
)
pause
goto menu
:done
popd
endlocal
exit /b
