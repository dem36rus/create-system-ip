@echo off
chcp 65001 >nul
title Система управления ИП
color 0A

echo.
echo ============================================
echo     СИСТЕМА УПРАВЛЕНИЯ ИП
echo ============================================
echo.

cd /d "%~dp0"

echo 📁 Текущая папка: %CD%
echo.

echo ⚡ Проверяю Python...
python --version >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Python не найден!
    echo Установите Python 3.6+ с сайта python.org
    pause
    exit /b 1
)

echo ✅ Python обнаружен
echo.

echo 🚀 Запускаю сервер...
start "Сервер ИП" python server.py

echo ⏳ Жду 3 секунды...
timeout /t 3 >nul

echo 🌐 Открываю в браузере...
start "" "http://localhost:8080"

echo.
echo ============================================
echo ✅ СИСТЕМА ЗАПУЩЕНА!
echo ============================================
echo.
echo 📋 ЧТО ДЕЛАТЬ ДАЛЬШЕ:
echo 1. Изучите главное меню (6 модулей-заглушек)
echo 2. Используйте быстрые действия внизу страницы
echo 3. Создайте модули через PS1 скрипты
echo 4. Загрузите IFC файлы в 013_3D_Модели/
echo 5. Наполните базу знаний
echo.
echo ⚠ ОСТАНОВКА СЕРВЕРА:
echo Закройте окно "Сервер ИП" или нажмите Ctrl+C
echo.
pause
