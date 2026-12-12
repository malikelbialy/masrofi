# مصروفي · Masrofi

تطبيق بسيط لتتبّع المرتب والمصاريف: تكتب مرتبك، وتسجّل مصاريفك الأساسية والفرعية، وتشوف المتبقي ونسبة الادخار. وكمان فيه أزرار للمصاريف المتكررة زي القهوة والمواصلات، تضيفها بضغطة واحدة.

A simple salary and expense tracker for Android and Windows: enter your salary, log essential and extra spending, and see what's left and your savings rate. Every change is saved on the device.

## Download
- **Android:** [masrofi.apk](https://github.com/malikelbialy/masrofi/releases/latest/download/masrofi.apk)
- **Windows:** [masrofi-windows.zip](https://github.com/malikelbialy/masrofi/releases/latest/download/masrofi-windows.zip). Extract it and run `masrofi.exe`.

Every push to `main` builds both files automatically with GitHub Actions and publishes them under [Releases](https://github.com/malikelbialy/masrofi/releases).

## Build locally
```bash
flutter create --org com.malikelbialy --platforms=android,windows,web .
flutter pub get
flutter run
```

---
Built with ❤ by [Malik El-Bialy](https://malikelbialy.github.io)
