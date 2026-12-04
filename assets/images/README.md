# assets/images — الصور واللوجو

اللوجو المعتمد (v6) **غير ملتزم في الريبو** لأن أداة الدفع ترفض الملفات الثنائية.
على المستخدم إضافته بنفسه عبر واجهة GitHub أو git:

- الملف: `media-generation-wirdy-logo-splash-font-0-3935d95d-4c4a-4add-bd2d-194d826a581b.webp`
- المصدر المحلي: `workspace/your_files/tsmym-ttbyq-wrdy/`
- انسخه هنا باسم: `assets/images/wirdi_logo.webp`
- ثم أضف السطر التالي في `pubspec.yaml` تحت `assets:` إن لم يكن موجودًا، واستخدم `Image.asset('assets/images/wirdi_logo.webp')` في شاشة السبلاش بدل `WirdiLogo` النصي.

شاشة السبلاش في M0 تعيد رسم الكلمة كنص (Amiri) حتى لا يعتمد التطبيق على ملف ثنائي.
