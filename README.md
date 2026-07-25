# test_app

Тестовое задание — Flutter-приложение с нативным C++ кодом через `dart:ffi`.

## Что делает

Простой калькулятор, который вызывает две нативные функции написанные на C++:
- `calculate(a, b, op)` — вычисляет результат операции (сложение, вычитание, умножение)
- `get_formatted_result(...)` — возвращает строку вида `"2 * 4 = 8"`

Память под строку выделяется в C++ через `malloc` и освобождается со стороны Dart — утечек нет.

## Структура проекта

```
src/                    — нативный C++ код
lib/
  main.dart             — точка входа
  test_app.dart         — Dart FFI обёртка
  pages/                — экраны
  widgets/              — виджеты
android/                — конфиг Android (NDK + CMake)
ios/                    — конфиг iOS (CocoaPods)
test_app.podspec        — описание pod для iOS
```

## Требования

- Flutter SDK >= 3.3.0
- Android: Android Studio с NDK
- iOS: Xcode, CocoaPods (`sudo gem install cocoapods`)

## Сборка и запуск

### Установить зависимости

```bash
flutter pub get
```

### Android

Подключить устройство или запустить эмулятор, затем:

```bash
flutter run
```

Gradle автоматически скомпилирует C++ через NDK и упакует `libtest_app.so` в APK.

### iOS

```bash
cd ios
pod install
cd ..
flutter run
```

`pod install` нужно запускать один раз — он скомпилирует C++ код и соберёт `test_app.framework`.

### Собрать APK вручную

```bash
flutter build apk
```

Файл появится в `build/app/outputs/flutter-apk/app-release.apk`.
