# سيرة | SIRAH PRO — المرحلة الأولى

**الموجود:** خمسة ثيمات مع حفظ الاختيار، واجهة RTL، شاشة بداية، شريط جانبي (كمبيوتر) وشريط سفلي (موبايل)، حركات Fade/Slide وHero، تقليل الحركة، حجم الخط.

**غير الموجود بعد:** المحتوى، قاعدة البيانات (Drift)، الصوت، الخرائط، البحث، المفضلة، الملاحظات، بقية الحركات والشاشات.

**تنبيه:** الكود لم يُبنَ ولم يُختبر بعد.

## التشغيل
    flutter create --project-name sirah --platforms=android,windows .
    flutter pub get
    flutter test
    flutter run

## البناء
`flutter build apk --release` أو `flutter build windows --release` (على Windows مع Visual Studio).
ويبني GitHub Actions النسختين تلقائياً عند الرفع (تبويب Actions ثم Artifacts). نسخة Windows مجلد كامل، وليست ملف EXE منفرداً.
