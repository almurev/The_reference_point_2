import sys
import mysql.connector
from PyQt6 import QtWidgets


def db_connection():
    return mysql.connector.connect(
        user="root",
        password="1910",
        host="localhost",
        database="oil_auto"
    )


class AuthWindow(QtWidgets.QWidget):
    def __init__(self):
        super().__init__()
        self.resize(400, 400)
        self.setWindowTitle("Топливо")

        self.layout = QtWidgets.QVBoxLayout()

        self.label_login = QtWidgets.QLabel("Введите логин")
        self.input_login = QtWidgets.QLineEdit()
        self.input_login.setPlaceholderText("Введите ваш логин")

        self.label_password = QtWidgets.QLabel("Введите пароль")
        self.input_password = QtWidgets.QLineEdit()
        self.input_password.setPlaceholderText("Введите ваш пароль")
        self.input_password.setEchoMode(QtWidgets.QLineEdit.EchoMode.Password)

        self.button_click = QtWidgets.QPushButton("Войти")
        self.button_click.clicked.connect(self.check_user_if_exists)

        self.layout.addWidget(self.label_login)
        self.layout.addWidget(self.input_login)
        self.layout.addWidget(self.label_password)
        self.layout.addWidget(self.input_password)
        self.layout.addWidget(self.button_click)

        self.setLayout(self.layout)

    def check_user_if_exists(self):
        login = self.input_login.text()
        password = self.input_password.text()

        if login == "" or password == "":
            QtWidgets.QMessageBox.warning(self, "Ошибка", "Введите все поля")
            return

        try:
            connection = db_connection()
            cursor = connection.cursor()

            query = "SELECT * FROM clients WHERE login=%s AND password=%s"
            cursor.execute(query, (login, password))

            result = cursor.fetchone()

            cursor.close()
            connection.close()

            if result is None:
                QtWidgets.QMessageBox.warning(self,"Ошибка","Пользователь не найден или неверный пароль")
            else:
                self.table_window = NewTableWindow()
                self.table_window.show()
                self.close()

        except mysql.connector.Error as err:
            QtWidgets.QMessageBox.critical(self,"Ошибка базы данных", str(err))


class NewTableWindow(QtWidgets.QWidget):
    def __init__(self):
        super().__init__()
        self.resize(600, 400)
        self.setWindowTitle("Таблица")
        self.layout = QtWidgets.QVBoxLayout()
        self.table = QtWidgets.QTableWidget()
        self.layout.addWidget(self.table)
        self.setLayout(self.layout)
        self.load_data()

    def load_data(self):
        try:
            connection = db_connection()
            cursor = connection.cursor()

            query = "SELECT * FROM fuel_view"
            cursor.execute(query)

            result = cursor.fetchall()

            self.table.setRowCount(len(result))
            self.table.setColumnCount(len(cursor.description))

            headers = [i[0] for i in cursor.description]
            self.table.setHorizontalHeaderLabels(headers)

            for row_number, row_data in enumerate(result):
                for column_number, data in enumerate(row_data):
                    self.table.setItem(
                        row_number,
                        column_number,
                        QtWidgets.QTableWidgetItem(str(data))
                    )

            cursor.close()
            connection.close()

        except mysql.connector.Error as err:
            QtWidgets.QMessageBox.critical(self, "Ошибка", str(err))

if __name__ == "__main__":
    app = QtWidgets.QApplication(sys.argv)
    window = AuthWindow()
    window.show()
    sys.exit(app.exec())