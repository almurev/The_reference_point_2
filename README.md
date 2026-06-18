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
5. Проверить установленные зависимости:
   pip list
   Package                Version
   ---------------------- -------
   mysql-connector-python 9.7.0
   pip                    25.0.1
   PyQt6                  6.11.0
   PyQt6-Qt6              6.11.1
   PyQt6_sip              13.11.1
6. Создать базу данных MySQL:
   oil_auto
7. Импортировать файл: (Заходим в MySQL Workbench -> Serever -> Data Import)
   Пункты которые нужны:
   Import Self-Contained File - указываем сам файл дампа с форматом .sql
   oil_auto.sql
   Default Target Schema - выбираем созданную ранее БД (пункт 6)
8. Изменить данные для подключения к БД:
   def db_connection():
    return mysql.connector.connect(
        user="введите_пользователя",
        password="введите_пароль",
        host="localhost",
        database="oil_auto"
    )
9. Запустить приложение:
   python main.py
