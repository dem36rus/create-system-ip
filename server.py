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
