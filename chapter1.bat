@echo off
chcp 65001 >nul
setlocal EnableExtensions EnableDelayedExpansion
set /a s=0,a=0,n=0
echo ВАРИАНТ 2. Выбор редактора для команды из 8 разработчиков.
echo Учебная балльная модель, не измерение продуктов.
echo Atom оставлен по заданию; для нового внедрения его поддержку следует проверить.
echo Масштаб файлов: 1 - небольшие, 2 - крупные проекты
choice /c 12 /n
set "scale=!errorlevel!"
if !scale! equ 1 (set /a n+=3,a+=1) else (set /a s+=3)
echo Бюджет: 1 - только бесплатные решения, 2 - лицензии допустимы
choice /c 12 /n
set "budget=!errorlevel!"
if !budget! equ 1 (set /a n+=3,a+=2) else (set /a s+=3)
echo Сроки: 1 - начать сегодня, 2 - есть время настройки
choice /c 12 /n
set "deadline=!errorlevel!"
if !deadline! equ 1 (set /a n+=3,s+=1) else (set /a a+=2,s+=2)
echo Квалификация: 1 - начинающие, 2 - опытные разработчики
choice /c 12 /n
set "skill=!errorlevel!"
if !skill! equ 1 (set /a n+=3) else (set /a s+=2,a+=2)
echo Приоритет: 1 - простота Windows, 2 - скорость, 3 - настройка плагинов
choice /c 123 /n
set "priority=!errorlevel!"
if !priority! equ 1 set /a n+=4
if !priority! equ 2 set /a s+=4
if !priority! equ 3 set /a a+=4,s+=1
echo Профиль: масштаб=!scale!, бюджет=!budget!, сроки=!deadline!, опыт=!skill!, приоритет=!priority!
echo Баллы: Sublime Text=!s!, Atom=!a!, Notepad++=!n!
set /a best=n
set "result=Notepad++"
if !s! gtr !best! (set /a best=s& set "result=Sublime Text")
if !a! gtr !best! (set /a best=a& set "result=Atom")
echo При равенстве: Notepad++, затем Sublime Text, затем Atom.
echo Рекомендация: !result!
if not defined LAB_AUTO pause
endlocal & set "RESULT1=%result%"
exit /b
