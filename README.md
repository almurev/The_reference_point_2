# Проект "Автозаправки"

## Используемые технологии
* Python 3.12
* PyQt6
* MySQL
* mysql-connector-python

## Структура проекта
* main.py — основной файл приложения
* requirements.txt — список зависимостей
* oil_auto.sql — дамп базы данных

## Установка и запуск
1. Клонировать репозиторий:
   git clone <ссылка_на_репозиторий> далее ссылка: (https://github.com/almurev/The_reference_point_2)
2. Создать виртуальное окружение:
   python -m venv .venv
3. Активировать окружение:
   .venv\Scripts\activate
4. Установить зависимости:
   pip install -r requirements.txt
5. Создать базу данных MySQL:
   oil_auto
6. Импортировать файл:
   oil_auto.sql
7. Запустить приложение:
   python main.py
