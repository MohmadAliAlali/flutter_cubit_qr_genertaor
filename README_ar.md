# مولّد QR باستخدام Flutter وCubit

تطبيق متعدد المنصات مبني باستخدام Flutter لتوليد رموز QR، ويعتمد نمط إدارة الحالة Cubit. يركز المشروع على بنية نظيفة وتصميم متجاوب وواجهة مستخدم حديثة.

## الميزات

- توليد رموز QR من نصوص أو روابط.
- تحميل ومشاركة رمز QR المولّد.
- تصميم متجاوب يدعم الجوال والويب وسطح المكتب.
- مكونات واجهة مستخدم بزجاجية (Glassmorphism) مثل الأزرار والصناديق.
- شريط تنقل سفلي بإدارة حالة Cubit.
- بنية MVVM لسهولة الصيانة.
- دعم معاينة الجهاز لاختبار التطبيق على أحجام شاشات مختلفة.

## هيكل المشروع

```
lib/
  core/
    responsive.dart         # أدوات التصميم المتجاوب
    widget/                 # عناصر واجهة بزجاجية
    route/                  # التوجيه داخل التطبيق
    theme/                  # إعدادات الثيم
  features/
    home/                   # شاشة البداية ومنطق توليد QR
    my_work/                # شاشة ثانوية كمثال
    nav_bar/                # شريط التنقل ومنطق Cubit
  main.dart                 # نقطة بدء التطبيق
assets/
  image/                    # صور التطبيق
```

## البدء

### المتطلبات

- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- Dart 3.x
- محرر متوافق (VS Code، Android Studio، إلخ)

### التثبيت

1. **استنساخ المستودع:**
   ```bash
   git clone https://github.com/MohmadAliAlali/flutter_cubit_qr_genertaor.git
   cd flutter_cubit_qr_genertaor
   ```

2. **تثبيت الحزم:**
   ```bash
   flutter pub get
   ```

3. **تشغيل التطبيق:**
   - للجوال:
     ```bash
     flutter run
     ```
   - للويب:
     ```bash
     flutter run -d chrome
     ```
   - لسطح المكتب (ويندوز/لينكس/ماك):
     ```bash
     flutter run -d windows
     flutter run -d linux
     flutter run -d macos
     ```

## طريقة الاستخدام

- أدخل أي نص أو رابط في الحقل المخصص.
- اضغط "توليد رمز QR" لإنشاء الصورة.
- استخدم "تحميل" لحفظ الرمز أو "مشاركة" لإرساله.
- تنقل بين الشاشات عبر شريط التنقل السفلي.

## التقنيات المستخدمة

- Flutter
- Cubit (flutter_bloc)
- qr_flutter (توليد رموز QR)
- Device Preview

## المساهمة

المساهمات مرحب بها! يرجى عمل fork للمستودع وتقديم طلب سحب (Pull Request).

## الرخصة

هذا المشروع مرخص بموجب رخصة MIT.
