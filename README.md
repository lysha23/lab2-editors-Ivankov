# Лабораторная работа №2

**Выполнил:** Иванков Илья Александрович  
**Группа:** 3525 П1ИН3  
**Вариант:** 2 — выбор текстового редактора для команды из восьми разработчиков с ограниченным бюджетом.

Кандидаты: Sublime Text, Atom, Notepad++.

## Репозиторий

Планируемый адрес: https://github.com/lysha23/lab2-editors-Ivankov

## Цель работы

Разработать три самостоятельных BAT-модуля: выбор технологии, инспекцию кода и сравнительный анализ методом WSM. Объединить их главным меню с сохранением общего отчёта.

## Структура и запуск

| Файл | Назначение |
|---|---|
| chapter1.bat | Выбор редактора по профилю проекта |
| chapter2.bat | Инспекция пяти фрагментов кода |
| chapter3.bat | Матрица решений WSM |
| lab_system.bat | Общее меню и последовательный запуск |
| report.txt | Итог фактического запуска |
| images/ | Скриншоты работы |

Скачать репозиторий, распаковать полностью в доступную для записи папку Windows и открыть lab_system.bat двойным щелчком. Пункты 1–3 запускают отдельные модули, 4 — все последовательно, 5 — выход. Каждый chapter*.bat также можно запускать отдельно. Для выбора ответа нажать цифру; веса и оценки вводить с Enter. На паузе нажать любую клавишу. После пункта 4 report.txt создаётся рядом с файлами и заменяет предыдущий отчёт. Дополнительные программы и компилятор не нужны.

## 1. Выбор технологии

Модуль задаёт вопросы о масштабе файлов, бюджете, сроках, квалификации команды и главном приоритете. Ответы сохраняются числовыми значениями; кандидатам начисляются баллы. Это учебная экспертная модель, а не измеренный рейтинг продуктов. При равенстве приоритет: Notepad++, Sublime Text, Atom.

При проверке выбраны небольшие файлы, бесплатное решение, начало работы сегодня, начинающие пользователи и простота Windows — ответы 1, 1, 1, 1, 1. Получены баллы: Sublime Text — 1, Atom — 3, Notepad++ — 16. Рекомендация: **Notepad++**.

![Выбор редактора](images/chapter1.png)

## 2. Инспекция кода

Показаны фрагменты Python, связанные с плагинами и конфигурацией редактора. Основные дефекты: неинициализированная переменная, мёртвое присваивание, утечка ресурса, магическое число, отсутствие обработки ошибок. За правильный ответ начисляется 10 баллов, за неправильный снимается 5.

Ответы 1, 2, 3, 4, 5 дали **5 правильных ответов из 5, точность 100%, 50 баллов, Senior**. Уровни: Junior — менее 50%, Middle — от 50% до 79%, Senior — от 80%.

![Инспекция кода](images/chapter2.png)

## 3. Сравнение WSM

Пользователь назначает целые веса 0–100 с суммой 100 и оценки 1–5. Буквы, отрицательные значения, выход за диапазон и неверная сумма отклоняются. Большая оценка лучше; экономичность 5 означает меньшие затраты.

| Критерий | Вес | Sublime Text | Atom | Notepad++ |
|---|---:|---:|---:|---:|
| Скорость | 40 | 5 | 3 | 4 |
| Плагины | 30 | 4 | 5 | 3 |
| Экономичность | 30 | 2 | 5 | 5 |
| Сумма W×X | 100 | **380** | **420** | **400** |

Sublime Text: 40×5 + 30×4 + 30×2 = 380. Atom: 40×3 + 30×5 + 30×5 = 420. Notepad++: 40×4 + 30×3 + 30×5 = 400.

Веса заданы в процентах: нормированные результаты равны 3,80; 4,20; 4,00. Победитель по введённым оценкам — **Atom**. При равенстве выводятся все лидеры.

![Матрица WSM](images/chapter3.png)

Atom включён по условию задания. Пользовательские оценки в этом примере учебные; перед реальным внедрением необходимо проверить поддержку, лицензирование и совместимость кандидатов. Разные результаты первого и третьего модулей объясняются разными моделями: в первом используются правила и профиль проекта, в третьем — самостоятельно введённые веса и оценки.

## 4. Интеграция и общий отчёт

Главный файл вызывает модули командой call. Результаты возвращаются через RESULT1, RESULT2 и RESULT3 после endlocal. Итоговый файл содержит реальные значения, а не сообщения-заглушки.

![Главное меню](images/menu.png)

![Последовательное прохождение и общий отчёт](images/all.png)

Фактический report.txt:

```text
Лабораторная 2. Вариант 2. Иванков Илья Александрович.
Дата: 05.12.2026 12:17:13,15
Рекомендация: Notepad++
Ревьюер: Senior; accuracy=100%; points=50
WSM:  Atom; weighted_sum=420
```

## Результаты проверки и вывод

Проверены отдельные модули и последовательное прохождение через пункт 4. Программа сформировала рекомендацию Notepad++, определила уровень Senior и выбрала Atom по матрице WSM. Общий отчёт успешно сохранён. Дополнительно при проверке ввода были отклонены буквы, отрицательный вес, вес 101, сумма весов 80 и оценка 0.

Система показывает, как ответы пользователя превращаются в формальную рекомендацию, как рассчитывается результат ревью и как веса влияют на выбор альтернативы. Меню позволяет отдельно проверить каждый этап; общий отчёт удобен для сравнения результатов. Ограничение модели — зависимость вывода от назначенных правил и субъективных оценок.

## Листинги с комментариями

### chapter1.bat

choice принимает допустимые варианты; errorlevel немедленно сохраняется. set /a начисляет баллы, if выбирает максимум с явным правилом равенства.

```bat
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
```

### chapter2.bat

Подпрограмма answer проверяет ответ, увеличивает счётчик правильных решений и изменяет баллы. Точность рассчитывается как correct×100/total.

```bat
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
```

### chapter3.bat

Подпрограмма number проверяет ввод до вычислений. goto weights повторяет ввод неверной суммы. После расчёта выводится таблица и все альтернативы с максимальным результатом.

```bat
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
```

### lab_system.bat

pushd задаёт рабочую папку. call запускает модули с возвратом в меню. После последовательного запуска перенаправление вывода сохраняет report.txt.

```bat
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
```

