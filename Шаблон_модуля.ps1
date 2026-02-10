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
