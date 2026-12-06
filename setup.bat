@echo off
cd /d "%~dp0"
call flutter create --org com.gumah --project-name quran_app --platforms=android .
copy /Y android_overrides\AndroidManifest.xml android\app\src\main\AndroidManifest.xml
if not exist android\app\src\main\kotlin\com\gumah\quran_app mkdir android\app\src\main\kotlin\com\gumah\quran_app
copy /Y android_overrides\MainActivity.kt android\app\src\main\kotlin\com\gumah\quran_app\MainActivity.kt
call flutter pub get
echo.
echo Done. Connect a device and run:  flutter run
