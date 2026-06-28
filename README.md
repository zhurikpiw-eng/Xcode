# TextPad for Appetize

Простой iOS-блокнот на SwiftUI:

Минимальная версия iOS: **15.5**.

- ввод и редактирование текста;
- автосохранение через `@AppStorage`;
- копирование в буфер;
- вставка из буфера;
- share/export текста;
- счётчик символов и слов.

## Важно про Appetize

Appetize для iOS принимает не обычный `.ipa`, а simulator build: `.zip` с `TextPad.app` внутри.

## Сборка на Mac

Открой папку проекта в терминале и выполни:

```bash
./build_for_appetize.sh
```

Получится файл:

```text
build/TextPad-Appetize.zip
```

Его загружай в Appetize как iOS app.

## Сборка через GitHub Actions

1. Создай новый GitHub repo.
2. Загрузи туда все файлы из этого архива.
3. Открой вкладку **Actions**.
4. Запусти workflow **Build TextPad for Appetize**.
5. Скачай artifact **TextPad-Appetize**.
6. Загрузи `TextPad-Appetize.zip` в Appetize.
