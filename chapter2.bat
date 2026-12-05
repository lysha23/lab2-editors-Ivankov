@echo off
chcp 65001 >nul
setlocal EnableExtensions EnableDelayedExpansion
set /a points=0,correct=0,total=5
echo ИНСПЕКЦИЯ КОДА. Фрагменты плагинов редактора на Python.
echo В каждом фрагменте ищем указанный основной дефект.
echo 1 - неинициализированная переменная
echo 2 - мёртвое присваивание
echo 3 - утечка ресурса
echo 4 - магическое число
echo 5 - отсутствие обработки ошибок
echo.
echo Фрагмент 1: def plugin_title^(^): return title
echo Переменная title нигде не определена.
call :answer 1
echo Фрагмент 2:
echo theme = 'dark'
echo theme = 'light'
echo print^(theme^)
call :answer 2
echo Фрагмент 3:
echo def load_config^(^):
echo     f = open^('editor.cfg'^)
echo     return f.read^(^)
echo Проверяем управление открытым файлом.
call :answer 3
echo Фрагмент 4: autosave_seconds = minutes * 60 + 17
echo Число 17 - неизвестная поправка без имени и объяснения.
call :answer 4
echo Фрагмент 5: timeout = int^(input^('Timeout: '^)^)
echo Пользователь может ввести буквы; требуется повтор ввода при ошибке.
call :answer 5
set /a accuracy=correct*100/total
set "level=Junior"
if !accuracy! geq 50 set "level=Middle"
if !accuracy! geq 80 set "level=Senior"
echo Просмотрено: !total!, правильных: !correct!, точность: !accuracy!%%
echo Баллы: !points!, уровень: !level!
if not defined LAB_AUTO pause
endlocal & set "RESULT2=%level%; accuracy=%accuracy%%%; points=%points%"
exit /b
:answer
choice /c 12345 /n /m "Тип дефекта: "
set "answer=!errorlevel!"
if !answer! equ %1 (
 set /a correct+=1,points+=10
 echo Верно, +10.
) else (
 set /a points-=5
 echo Неверно, -5. Правильный ответ: %1.
)
exit /b
