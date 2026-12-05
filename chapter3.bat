@echo off
chcp 65001 >nul
setlocal EnableExtensions EnableDelayedExpansion
:weights
echo WSM: скорость, плагины, экономичность.
echo Большая оценка лучше. Экономичность 5 означает меньшие затраты.
echo Веса - целые числа от 0 до 100, сумма 100.
call :number "Вес скорости" 0 100 w1
call :number "Вес плагинов" 0 100 w2
call :number "Вес экономичности" 0 100 w3
set /a sum=w1+w2+w3
if !sum! neq 100 (
 echo Ошибка: сумма !sum!, требуется 100. Повторите.
 goto weights
)
for %%T in (s a n) do (
 if "%%T"=="s" echo Sublime Text
 if "%%T"=="a" echo Atom
 if "%%T"=="n" echo Notepad++
 call :number "Скорость, 1-5" 1 5 %%T1
 call :number "Плагины, 1-5" 1 5 %%T2
 call :number "Экономичность, 1-5" 1 5 %%T3
)
set /a ss=w1*s1+w2*s2+w3*s3,aa=w1*a1+w2*a2+w3*a3,nn=w1*n1+w2*n2+w3*n3
echo Критерий       ^| Вес ^| Sublime ^| Atom ^| Notepad++
echo Скорость       ^| !w1! ^| !s1! ^| !a1! ^| !n1!
echo Плагины        ^| !w2! ^| !s2! ^| !a2! ^| !n2!
echo Экономичность  ^| !w3! ^| !s3! ^| !a3! ^| !n3!
echo Сумма W*X      ^| 100 ^| !ss! ^| !aa! ^| !nn!
echo Веса заданы в процентах. Нормированный балл равен сумме / 100.
set /a best=ss
if !aa! gtr !best! set /a best=aa
if !nn! gtr !best! set /a best=nn
set "winner="
if !ss! equ !best! set "winner=Sublime Text"
if !aa! equ !best! set "winner=!winner! Atom"
if !nn! equ !best! set "winner=!winner! Notepad++"
echo Лидер или лидеры при равенстве: !winner!
if not defined LAB_AUTO pause
endlocal & set "RESULT3=%winner%; weighted_sum=%best%"
exit /b
:number
set "raw="
set /p "raw=%~1: "
if not defined raw goto invalid
if not "!raw:~3!"=="" goto invalid
set "bad="
for /f "delims=0123456789" %%Z in ("!raw!") do set "bad=1"
if defined bad goto invalid
rem Prefix avoids octal interpretation of 08 and 09.
set "padded=00!raw!"
set /a value=1!padded:~-3!-1000
if !value! lss %2 goto invalid
if !value! gtr %3 goto invalid
set "%4=!value!"
exit /b
:invalid
echo Введите целое число от %2 до %3.
goto number
