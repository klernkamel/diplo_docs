import 'package:logger/logger.dart';

// Глобальный логгер, который можно импортировать в любом месте приложения
final log = Logger(
  printer: PrettyPrinter(
    methodCount: 1, // Показывать 1 строку стека (откуда вызван лог)
    errorMethodCount: 5, // Показывать 5 строк стека при ошибках
    lineLength: 80, // Ширина рамочки лога
    colors: true, // Использовать цвета в консоли
    printEmojis: true, // Добавлять иконки (💥 для ошибок, 💡 для инфо)
    dateTimeFormat: DateTimeFormat.dateAndTime, // Печатать время
  ),
);
