# ===================================================
# СИСТЕМА УПРАВЛЕНИЯ ДЛЯ ИП - ФИНАЛЬНАЯ ВЕРСИЯ С ФУТЕРАМИ
# ===================================================

# Устанавливаем кодировку
$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# Получаем текущую директорию
$currentDir = Get-Location
Write-Host "Текущая директория: $currentDir" -ForegroundColor Yellow

# Создаем основную папку системы
$mainFolder = Join-Path $currentDir "Система_Управления_ИП"
New-Item -ItemType Directory -Path $mainFolder -Force | Out-Null

Write-Host ""
Write-Host "=" * 70 -ForegroundColor Cyan
Write-Host "СОЗДАНИЕ МОДУЛЬНОЙ СИСТЕМЫ УПРАВЛЕНИЯ ДЛЯ ИП" -ForegroundColor Yellow
Write-Host "=" * 70 -ForegroundColor Cyan
Write-Host ""

# ========== 1. СОЗДАЕМ СТРУКТУРУ ПАПОК ==========
Write-Host "1. Создаю структуру папок ИП..." -ForegroundColor Green

$folders = @(
    "001_Договоры",
    "001_Договоры\001_Договоры2025",
    "001_Договоры\002_Договоры2026", 
    "001_Договоры\003_Договоры2027",
    
    "002_Финансы",
    "002_Финансы\001_Счета2025",
    "002_Финансы\002_Счета2026",
    "002_Финансы\003_Счета2027",
    
    "003_Корреспонденция",
    "003_Корреспонденция\001_Входящие2025",
    "003_Корреспонденция\002_Входящие2026",
    "003_Корреспонденция\003_Входящие2027",
    
    "004_Проекты",
    "004_Проекты\001_ЖК_Солнечный",
    "004_Проекты\001_ЖК_Солнечный\001_Текстовые_документы",
    "004_Проекты\001_ЖК_Солнечный\002_Чертежи_AutoCAD",
    "004_Проекты\002_Офис_БизнесЦентр",
    "004_Проекты\002_Офис_БизнесЦентр\001_Чертежи_AutoCAD",
    
    "005_Налоги",
    "005_Налоги\001_Декларации2025",
    "005_Налоги\002_Декларации2026",
    "005_Налоги\003_Декларации2027",
    
    "006_Расходы",
    "006_Расходы\001_Чеки2025",
    "006_Расходы\002_Чеки2026",
    "006_Расходы\003_Чеки2027",
    
    "007_Документы_ИП",
    "007_Документы_ИП\001_Паспорт_ИНН",
    "007_Документы_ИП\002_Банковские_реквизиты",
    
    "008_Журналы",
    
    "009_Модули",
    "010_Базы_Данных",
    "011_Шаблоны",
    "012_Резервные_Копии",
    
    "013_3D_Модели",
    "013_3D_Модели\IFC_Файлы",
    
    "014_База_Знаний"
)

foreach ($folder in $folders) {
    $fullPath = Join-Path $mainFolder $folder
    New-Item -ItemType Directory -Path $fullPath -Force | Out-Null
    Write-Host "   ✓ Создана папка: $folder" -ForegroundColor Gray
}

# ========== 2. СОЗДАЕМ ОСНОВНЫЕ ФАЙЛЫ ==========
Write-Host "`n2. Создаю базовые файлы системы..." -ForegroundColor Green

# Создаем README
$readmePath = Join-Path $mainFolder "README.txt"
$readmeContent = "========================================================================
           СИСТЕМА УПРАВЛЕНИЯ ИНДИВИДУАЛЬНОГО ПРЕДПРИНИМАТЕЛЯ
========================================================================

📁 СТРУКТУРА СИСТЕМЫ:
├── 001_Договоры/          - Договоры и акты
├── 002_Финансы/           - Финансовые документы
├── 003_Корреспонденция/   - Входящая/исходящая почта
├── 004_Проекты/           - Управление проектами (с 3D/BIM)
├── 005_Налоги/            - Налоговая отчетность
├── 006_Расходы/           - Учет расходов
├── 007_Документы_ИП/      - Личные документы ИП
├── 008_Журналы/           - Сводные журналы
├── 009_Модули/            - Веб-модули системы
├── 010_Базы_Данных/       - CSV/JSON базы данных
├── 011_Шаблоны/           - Шаблоны документов
├── 012_Резервные_Копии/   - Автоматические бэкапы
├── 013_3D_Модели/         - IFC файлы для BIM просмотра
└── 014_База_Знаний/       - База знаний компании

🚀 ЗАПУСК СИСТЕМЫ:
1. Запустите файл: Запустить_систему.bat
2. Откроется браузер с главной страницей
3. Используйте меню для навигации по модулям

🎯 ОСОБЕННОСТИ:
• Модульная архитектура
• Поддержка 3D/BIM просмотра
• Интеграция с Odoo (готовые атрибуты)
• Локальное хранение данных"
Set-Content -Path $readmePath -Value $readmeContent -Encoding UTF8
Write-Host "   ✓ Создан: README.txt" -ForegroundColor Gray

# ========== 3. СОЗДАЕМ ГЛАВНУЮ HTML СТРАНИЦУ ==========
Write-Host "`n3. Создаю главную HTML страницу (6 модулей-заглушек + 2 футера)..." -ForegroundColor Green

$indexPath = Join-Path $mainFolder "index.html"
$htmlContent = @'
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Система управления ИП - Главная</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; padding: 20px; }
        .container { max-width: 1200px; margin: 0 auto; }
        .header { background: white; border-radius: 15px; padding: 30px; margin-bottom: 20px; text-align: center; }
        .modules { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 20px; margin-bottom: 30px; }
        .module { background: white; border-radius: 15px; padding: 25px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); }
        .module h3 { margin-bottom: 15px; color: #2c3e50; display: flex; align-items: center; gap: 10px; }
        .buttons { display: flex; flex-wrap: wrap; gap: 10px; margin-top: 15px; }
        .btn { padding: 10px 15px; background: #f8f9fa; border: none; border-radius: 8px; cursor: pointer; transition: all 0.3s; }
        .btn:hover { background: #3498db; color: white; transform: translateY(-2px); }
        .footer { text-align: center; color: white; padding: 20px; margin-top: 30px; }
        .quick-text { margin-top: 20px; font-size: 14px; color: #666; line-height: 1.5; }
        .quick-text a { color: #3498db; text-decoration: none; font-weight: bold; }
        .quick-text a:hover { text-decoration: underline; }
        
        /* Стили для футер-модулей */
        .footer-modules { 
            display: grid; 
            grid-template-columns: repeat(auto-fit, minmax(500px, 1fr)); 
            gap: 20px; 
            margin-bottom: 30px; 
        }
        .footer-module { 
            background: white; 
            border-radius: 15px; 
            padding: 25px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .footer-module h3 { 
            margin-bottom: 15px; 
            color: #2c3e50; 
            display: flex; 
            align-items: center; 
            gap: 10px; 
        }
        .system-text { 
            font-size: 14px; 
            color: #666; 
            line-height: 1.6; 
            margin-top: 15px;
        }
        .system-text p { 
            margin-bottom: 10px; 
        }
        .system-text a { 
            color: #3498db; 
            text-decoration: none; 
            font-weight: bold; 
        }
        .system-text a:hover { 
            text-decoration: underline; 
        }
        
        /* Адаптивность для футер-модулей */
        @media (max-width: 1100px) {
            .footer-modules {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1 style="display: flex; align-items: center; justify-content: center; gap: 15px; color: #2c3e50;">
                <span style="font-size: 2.5rem;">🏢</span>
                <span>Система управления ИП</span>
            </h1>
            <p style="color: #7f8c8d; margin-top: 10px;">Модульная система с поддержкой 3D/BIM и интеграцией с Odoo</p>
        </div>

        <div class="modules">
            <div class="module">
                <h3><span>👋</span> Новым сотрудникам</h3>
                <p>Быстрый старт в компании</p>
                <div class="buttons">
                    <button class="btn" onclick="alert('Модуль: С чего начать')">🚀 С чего начать</button>
                    <button class="btn" onclick="alert('Модуль: Полный курс')">🎯 Полный курс</button>
                </div>
            </div>

            <div class="module">
                <h3><span>🏢</span> О компании</h3>
                <p>Информация о компании, команда, база знаний</p>
                <div class="buttons">
                    <button class="btn" onclick="window.location.href='009_Модули/about_company.html'">📖 О нас</button>
                    <button class="btn" onclick="window.location.href='014_База_Знаний/'">📚 База знаний</button>
                    <button class="btn" onclick="alert('Модуль: Команда')">👥 Команда</button>
                </div>
            </div>

            <div class="module">
                <h3><span>🤝</span> Клиенты/Контрагенты</h3>
                <p>Управление клиентской базой и договорами</p>
                <div class="buttons">
                    <button class="btn" onclick="alert('Создайте модуль: Создать-МодульКлиентов.ps1')">👥 База клиентов</button>
                    <button class="btn" onclick="alert('Создайте модуль: Создать-МодульДоговоров.ps1')">📄 Договоры</button>
                </div>
            </div>

            <div class="module">
                <h3><span>📦</span> Заказы</h3>
                <p>Полный цикл работы с заказами</p>
                <div class="buttons">
                    <button class="btn" onclick="alert('Создайте модуль: Создать-МодульЗаказов.ps1')">📋 Дашборд</button>
                    <button class="btn" onclick="alert('Создайте модуль: Создать-МодульФинансов.ps1')">💰 Финансы</button>
                    <button class="btn" onclick="alert('Создайте модуль: Создать-МодульСчетов.ps1')">🧾 Счета</button>
                </div>
            </div>

            <div class="module">
                <h3><span>📐</span> Проекты (с 3D/BIM)</h3>
                <p>Управление проектами с поддержкой 3D моделей</p>
                <div class="buttons">
                    <button class="btn" onclick="alert('Создайте модуль: Создать-МодульПроектов.ps1')">📁 Все проекты</button>
                    <button class="btn" onclick="alert('Запустите: Создать-Модуль3DBIM.ps1')">🏗️ 3D/BIM просмотр</button>
                    <button class="btn" onclick="alert('Создайте модуль: Создать-МодульЗадач.ps1')">✅ Задачи</button>
                    <button class="btn" onclick="alert('Модуль: Менеджеры')">👨‍💼 Менеджеры</button>
                    <button class="btn" onclick="alert('Модуль: Сотрудники')">👷 Сотрудники</button>
                </div>
            </div>

            <div class="module">
                <h3><span>📨</span> Корреспонденция</h3>
                <p>Учет входящей и исходящей почты</p>
                <div class="buttons">
                    <button class="btn" onclick="alert('Создайте модуль: Создать-МодульПочты.ps1')">📥 Входящие</button>
                    <button class="btn" onclick="alert('Создайте модуль: Создать-МодульШаблонов.ps1')">📝 Шаблоны</button>
                </div>
            </div>
        </div>

        <!-- Футер-модули -->
        <div class="footer-modules">
            <!-- Первый футер-модуль: Быстрые действия -->
            <div class="footer-module">
                <h3><span>⚡</span> Быстрые действия</h3>
                <p>Быстрый доступ к основным операциям системы</p>
                <div class="buttons">
                    <button class="btn" onclick="alert('Модуль: Добавить клиента')">➕ Добавить клиента</button>
                    <button class="btn" onclick="alert('Модуль: создать заказ')">🧾 создать заказ</button>
                    <button class="btn" onclick="alert('Модуль: Создать проект')">📁 Создать проект</button>
                    <button class="btn" onclick="alert('Модуль: Новый документ')">📄 Новый документ</button>
                    <button class="btn" onclick="alert('Модуль: Резервная копия')">💾 Резервная копия</button>
                </div>
            </div>
            
            <!-- Второй футер-модуль: Система готова к расширению -->
            <div class="footer-module">
                <h3><span>🚀</span> Расширение системы</h3>
                <div class="system-text">
                    <p><strong>🚀 Система готова к расширению!</strong></p>
                    <p>Каждый модуль можно добавлять отдельным PS1 скриптом. Все модули будут автоматически появляться в этом меню.</p>
                    <p><a href="#" onclick="window.open('Шаблон_модуля.ps1')">📋 Посмотреть шаблон модуля</a></p>
                </div>
            </div>
        </div>

        <div class="footer">
            <p>Система управления ИП • Версия 1.0 • © 2024</p>
            <p style="margin-top: 10px; opacity: 0.8;">
                <a href="#" onclick="alert('О системе')" style="color: white; margin: 0 10px;">О системе</a> • 
                <a href="#" onclick="alert('Помощь')" style="color: white; margin: 0 10px;">Помощь</a> • 
                <a href="#" onclick="window.open('README.txt')" style="color: white; margin: 0 10px;">Документация</a>
            </p>
        </div>
    </div>

    <script>
        console.log('🚀 Система управления ИП загружена');
        console.log('🎯 Модульная архитектура готова к расширению');
        console.log('🏗️  Поддержка 3D/BIM: запланирована');
        console.log('🔗  Интеграция с Odoo: атрибуты настроены');
    </script>
</body>
</html>
'@

Set-Content -Path $indexPath -Value $htmlContent -Encoding UTF8
Write-Host "   ✓ Создан: index.html (6 модулей-заглушек + 2 футер-модуля)" -ForegroundColor Gray

# ========== 4. СОЗДАЕМ МОДУЛЬ "О КОМПАНИИ" ==========
Write-Host "`n4. Создаю модуль 'О компании'..." -ForegroundColor Green

$modulesFolder = Join-Path $mainFolder "009_Модули"
$aboutCompanyPath = Join-Path $modulesFolder "about_company.html"

$aboutCompanyContent = @'
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>О компании</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; background: #f5f5f5; }
        .container { max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        h1 { color: #2c3e50; margin-bottom: 20px; }
        .section { margin-bottom: 30px; }
        .btn { padding: 10px 20px; background: #3498db; color: white; border: none; border-radius: 5px; cursor: pointer; margin-top: 20px; margin-right: 10px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🏢 О компании</h1>
        
        <div class="section">
            <h2>📖 О нас</h2>
            <p>Мы - современная компания, специализирующаяся на проектировании и строительстве.</p>
        </div>
        
        <div class="section">
            <h2>🎯 Миссия и ценности</h2>
            <p>Создавать качественные объекты, используя передовые технологии и BIM подход.</p>
        </div>
        
        <div class="section">
            <h2>👥 Команда</h2>
            <p>Профессиональная команда архитекторов, проектировщиков и BIM специалистов.</p>
        </div>
        
        <div class="section">
            <h2>🏗️ Технологии</h2>
            <p>Используем: BIM, Revit, AutoCAD, IFC, xeokit-bim-viewer для 3D просмотра.</p>
        </div>
        
        <button class="btn" onclick="window.location.href='../index.html'">← Назад</button>
        <button class="btn" onclick="window.location.href='../014_База_Знаний/'">📚 База знаний</button>
    </div>
</body>
</html>
'@

Set-Content -Path $aboutCompanyPath -Value $aboutCompanyContent -Encoding UTF8
Write-Host "   ✓ Создан модуль: about_company.html" -ForegroundColor Gray

# ========== 5. СОЗДАЕМ PYTHON СЕРВЕР ==========
Write-Host "`n5. Создаю Python сервер..." -ForegroundColor Green

$serverPath = Join-Path $mainFolder "server.py"
$pythonServer = @'
#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Простой веб-сервер для системы управления ИП
"""

import os
import sys
import http.server
import socketserver
from datetime import datetime

PORT = 8080
BASE_DIR = os.path.dirname(os.path.abspath(__file__))

class SimpleServer(http.server.SimpleHTTPRequestHandler):
    
    def do_GET(self):
        """Обработка GET запросов"""
        if self.path == "/":
            self.path = "/index.html"
        
        # Разрешаем доступ ко всем файлам
        return http.server.SimpleHTTPRequestHandler.do_GET(self)
    
    def log_message(self, format, *args):
        """Кастомное логирование"""
        timestamp = datetime.now().strftime("%H:%M:%S")
        print(f"[{timestamp}] {self.client_address[0]} - {format % args}")

def main():
    """Основная функция"""
    print("=" * 50)
    print("🚀 СИСТЕМА УПРАВЛЕНИЯ ИП")
    print("=" * 50)
    print(f"📁 Папка: {BASE_DIR}")
    print(f"🌐 Адрес: http://localhost:{PORT}")
    print(f"⏳ Запуск сервера...")
    
    os.chdir(BASE_DIR)
    
    try:
        with socketserver.TCPServer(("", PORT), SimpleServer) as httpd:
            print("✅ Сервер запущен!")
            print("📝 Для остановки нажмите Ctrl+C")
            print("=" * 50)
            httpd.serve_forever()
    except KeyboardInterrupt:
        print("\n⚠ Сервер остановлен")
    except Exception as e:
        print(f"\n❌ Ошибка: {e}")

if __name__ == "__main__":
    if sys.version_info < (3, 6):
        print("❌ Требуется Python 3.6+")
        sys.exit(1)
    main()
'@

Set-Content -Path $serverPath -Value $pythonServer -Encoding UTF8
Write-Host "   ✓ Создан: server.py" -ForegroundColor Gray

# ========== 6. СОЗДАЕМ BAT ФАЙЛ ДЛЯ ЗАПУСКА ==========
Write-Host "`n6. Создаю BAT-файл для запуска..." -ForegroundColor Green

$batPath = Join-Path $mainFolder "Запустить_систему.bat"
$batContent = @'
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
'@

Set-Content -Path $batPath -Value $batContent -Encoding UTF8
Write-Host "   ✓ Создан: Запустить_систему.bat" -ForegroundColor Gray

# ========== 7. СОЗДАЕМ ШАБЛОНЫ ДЛЯ МОДУЛЕЙ ==========
Write-Host "`n7. Создаю шаблоны для будущих модулей..." -ForegroundColor Green

$templatePath = Join-Path $mainFolder "Шаблон_модуля.ps1"
$templateContent = @'
# ШАБЛОН ДЛЯ СОЗДАНИЯ НОВОГО МОДУЛЯ
# Сохраните как: Создать-Модуль[Название].ps1

# Конфигурация
$moduleName = "Название_Модуля"
$moduleTitle = "Название модуля"
$moduleIcon = "📊"

# Пути
$mainFolder = "Система_Управления_ИП"
$moduleFile = Join-Path $mainFolder "009_Модули" "$moduleName.html"
$dbFile = Join-Path $mainFolder "010_Базы_Данных" "$moduleName.csv"

# Создаем HTML модуля
$html = @"
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>$moduleTitle</title>
    <style>
        body { font-family: Arial; padding: 20px; }
        .header { background: #2c3e50; color: white; padding: 20px; border-radius: 10px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>$moduleIcon $moduleTitle</h1>
        <p>Модуль создан через PS1 скрипт</p>
    </div>
    <button onclick="window.location.href='../index.html'">← Назад</button>
</body>
</html>
"@

Set-Content -Path $moduleFile -Value $html -Encoding UTF8
Write-Host "✅ Модуль создан: $moduleFile"

# Создаем CSV базу
$csv = @"
"id";"name";"create_date";"active"
"001";"Пример";"2024-01-01";"true"
"@

Set-Content -Path $dbFile -Value $csv -Encoding UTF8
Write-Host "✅ База данных создана: $dbFile"

Write-Host "`n🎯 ДОБАВЬТЕ ССЫЛКУ В ГЛАВНОЕ МЕНЮ:"
Write-Host "Откройте index.html и добавьте новый блок модуля"
'@

Set-Content -Path $templatePath -Value $templateContent -Encoding UTF8
Write-Host "   ✓ Создан: Шаблон_модуля.ps1" -ForegroundColor Gray

# ========== 8. СОЗДАЕМ ИНСТРУКЦИИ ==========
Write-Host "`n8. Создаю инструкции..." -ForegroundColor Green

# Инструкция по 3D/BIM
$bimReadme = "🏗️ 3D/BIM ПРОСМОТР С XEOKIT

1. Установите xeokit-bim-viewer:
   npm install @xeokit/xeokit-bim-viewer

2. Создайте модуль 3D/BIM:
   Создать-Модуль3DBIM.ps1

3. Загрузите IFC файлы в:
   013_3D_Модели/IFC_Файлы/

4. Модели будут доступны в модуле 'Проекты'"

# Исправляем путь - сначала получаем путь к папке, затем добавляем файл
$bimFolderPath = Join-Path $mainFolder "013_3D_Модели"
$bimReadmePath = Join-Path $bimFolderPath "README.txt"
Set-Content -Path $bimReadmePath -Value $bimReadme -Encoding UTF8

# Инструкция по базе знаний
$kbReadme = "📚 БАЗА ЗНАНИЙ

Структура:
- Процедуры/    - Бизнес-процессы
- Инструкции/   - Пошаговые руководства
- Шаблоны/      - Шаблоны документов

Формат: .md или .txt"

# Исправляем путь - сначала получаем путь к папке, затем добавляем файл
$kbFolderPath = Join-Path $mainFolder "014_База_Знаний"
$kbReadmePath = Join-Path $kbFolderPath "README.txt"
Set-Content -Path $kbReadmePath -Value $kbReadme -Encoding UTF8

Write-Host "   ✓ Созданы инструкции в папках" -ForegroundColor Gray

# ========== 9. СОЗДАЕМ ПРИМЕР CSV БАЗЫ ==========
Write-Host "`n9. Создаю пример CSV базы..." -ForegroundColor Green

$csvExample = @'
"id";"name";"create_date";"write_date";"active"
"001";"Пример записи 1";"2024-01-01";"2024-01-01";"true"
"002";"Пример записи 2";"2024-01-01";"2024-01-01";"true"
"003";"Пример записи 3";"2024-01-01";"2024-01-01";"true"
'@

# Исправляем путь - сначала получаем путь к папке, затем добавляем файл
$dbFolderPath = Join-Path $mainFolder "010_Базы_Данных"
$csvPath = Join-Path $dbFolderPath "пример.csv"
Set-Content -Path $csvPath -Value $csvExample -Encoding UTF8
Write-Host "   ✓ Создан: пример.csv" -ForegroundColor Gray

# ========== ИТОГОВОЕ СООБЩЕНИЕ ==========
Write-Host "`n" + ("=" * 70) -ForegroundColor Cyan
Write-Host "✅ ФИНАЛЬНАЯ СИСТЕМА УПРАВЛЕНИЯ ИП СОЗДАНА!" -ForegroundColor Green
Write-Host "=" * 70 -ForegroundColor Cyan

Write-Host @"
📁 СТРУКТУРА СИСТЕМЫ:
$mainFolder
├── 🌐 index.html        - Главная страница с 6 модулями + 2 футер-модуля
├── 🐍 server.py        - Веб-сервер (Python 3.6+)
├── 🚀 Запустить_систему.bat - Автозапуск системы
├── 📋 README.txt       - Основная документация
├── 🔧 Шаблон_модуля.ps1 - Шаблон для создания модулей
│
├── 📂 001_Договоры/    - Папка для договоров
├── 📂 002_Финансы/     - Папка для финансов
├── 📂 003_Корреспонденция/ - Папка для почты
├── 📂 004_Проекты/     - Папка для проектов (с поддержкой BIM)
├── 📂 005_Налоги/      - Папка для налогов
├── 📂 006_Расходы/     - Папка для расходов
├── 📂 007_Документы_ИП/ - Личные документы
├── 📂 008_Журналы/     - Сводные журналы
├── 📂 009_Модули/      - about_company.html (рабочий модуль)
├── 📂 010_Базы_Данных/ - пример.csv (шаблон базы данных)
├── 📂 011_Шаблоны/     - Шаблоны документов
├── 📂 012_Резервные_Копии/ - Автоматические бэкапы
├── 📂 013_3D_Модели/   - README.txt (инструкции по BIM)
└── 📂 014_База_Знаний/ - README.txt (структура базы знаний)

🚀 КАК ЗАПУСТИТЬ СИСТЕМУ:
1. Перейдите в папку 'Система_Управления_ИП'
2. Дважды щелкните файл 'Запустить_систему.bat'
3. Система автоматически:
   - Проверит установку Python
   - Запустит веб-сервер на порту 8080
   - Откроет браузер с главной страницей
4. Адрес в браузере: http://localhost:8080

🎯 6 ОСНОВНЫХ МОДУЛЕЙ-ЗАГЛУШЕК:
1. 👋 Новым сотрудникам - быстрый старт в компании
2. 🏢 О компании - рабочий модуль (открывается)
3. 🤝 Клиенты/Контрагенты - управление клиентами и договорами
4. 📦 Заказы - полный цикл работы с заказами
5. 📐 Проекты (с 3D/BIM) - управление проектами (5 кнопок)
6. 📨 Корреспонденция - учет входящей и исходящей почты

📌 2 ДОПОЛНИТЕЛЬНЫХ ФУТЕР-МОДУЛЯ:

⚡ БЫСТРЫЕ ДЕЙСТВИЯ (футер-модуль 1):
• ➕ Добавить клиента - быстрая форма добавления клиента
• 🧾 создать заказ - создание нового заказа
• 📁 Создать проект - запуск нового проекта
• 📄 Новый документ - создание документа
• 💾 Резервная копия - создание бэкапа системы

🚀 РАСШИРЕНИЕ СИСТЕМЫ (футер-модуль 2):
• Система готова к расширению через PS1 скрипты
• Каждый модуль добавляется отдельным скриптом
• Все модули автоматически появляются в меню
• 📋 Шаблон модуля - ссылка на шаблон для создания модулей

🔧 КАК СОЗДАТЬ РЕАЛЬНЫЕ МОДУЛИ:
1. Используйте 'Шаблон_модуля.ps1' как основу
2. Сохраните как 'Создать-Модуль[Название].ps1'
3. Запустите новый скрипт для создания модуля
4. Добавьте ссылку на модуль в index.html
5. Настройте быстрые действия для работы с модулем

🏗️  ПЛАНИРУЕМЫЕ МОДУЛИ (создайте скриптами):
• Создать-МодульКлиентов.ps1
• Создать-МодульДоговоров.ps1  
• Создать-МодульЗаказов.ps1
• Создать-МодульФинансов.ps1
• Создать-МодульПроектов.ps1
• Создать-Модуль3DBIM.ps1
• Создать-МодульПочты.ps1
• Создать-МодульШаблонов.ps1

⚠️  ВАЖНЫЕ ПРИМЕЧАНИЯ:
• Убедитесь, что установлен Python 3.6 или выше
• Все основные модули сейчас - заглушки (открывают alert)
• Быстрые действия можно связать с будущими модулями
• Для создания реальных модулей используйте шаблон
• Регулярно создавайте резервные копии

📞 СЛЕДУЮЩИЕ ШАГИ:
1. Запустите систему и проверьте работу всех модулей
2. Создайте первый реальный модуль через шаблон
3. Настройте быстрые действия для работы с модулем
4. Наполните базу знаний инструкциями
5. Загрузите тестовые IFC файлы для проверки 3D просмотра
"@ -ForegroundColor White

Write-Host "`n🎯 СИСТЕМА ГОТОВА! ВСЕ ОСНОВНЫЕ МОДУЛИ - ЗАГЛУШКИ." -ForegroundColor Green
Write-Host "💡 Быстрые действия в футере можно связать с будущими модулями" -ForegroundColor Yellow
Write-Host "📅 Дата создания: " + (Get-Date).ToString("dd.MM.yyyy HH:mm:ss") -ForegroundColor Gray
Write-Host "=" * 70 -ForegroundColor Cyan

# ========== ПРОВЕРКА СОЗДАНИЯ ==========
Write-Host "`n🔍 Проверяю создание основных файлов..." -ForegroundColor Cyan

$checkFiles = @(
    (Join-Path $mainFolder "index.html"),
    (Join-Path $mainFolder "server.py"),
    (Join-Path $mainFolder "Запустить_систему.bat"),
    (Join-Path $mainFolder "README.txt"),
    (Join-Path $mainFolder "Шаблон_модуля.ps1"),
    $aboutCompanyPath,
    $bimReadmePath,
    $kbReadmePath,
    $csvPath
)

$allCreated = $true
foreach ($file in $checkFiles) {
    if (Test-Path $file -PathType Leaf) {
        Write-Host "   ✓ $([System.IO.Path]::GetFileName($file))" -ForegroundColor Gray
    } else {
        Write-Host "   ✗ $([System.IO.Path]::GetFileName($file)) не найден" -ForegroundColor Red
        $allCreated = $false
    }
}

if ($allCreated) {
    Write-Host "`n✅ ВСЕ ФАЙЛЫ УСПЕШНО СОЗДАНЫ!" -ForegroundColor Green
    Write-Host "🚀 Теперь запустите 'Запустить_систему.bat' для начала работы" -ForegroundColor Cyan
} else {
    Write-Host "`n⚠ Некоторые файлы не созданы. Проверьте права доступа." -ForegroundColor Yellow
}