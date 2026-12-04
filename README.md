# Wirdi (وردي)

تطبيق قرآن عربي فقط، يعمل أوفلاين في الأساس: مصحف كامل، ورد يومي،
مواقيت صلاة وقبلة، أذكار وأحاديث، تلاوة بأكثر من شيخ، ستريك ومتصدرون
وحلقات قراءة حية.

> **الحالة: M2 — المصحف + الورد.** كل ما في M1، بالإضافة إلى: المصحف العثماني الكامل أوفلاين (114 سورة، 6236 آية، 604 صفحات في قاعدة Drift تُزرع عند أول تشغيل)، تفسير ميسر بالضغط على الآية (Quran.com API مع cache أوفلاين)، إشارات مرجعية ومفضلة، ورد يومي (صفحات/أحزاب/أجزاء) مع حساب مدة الختمة وقاعدة إتمام صارمة (الوصول لنهاية الورد + ضغط «أتممت القراءة»)، مواقيت صلاة بالموقع الحقيقي (GPS مع رجوع للقاهرة) وإشعارات مواقيت. ما زال placeholder: التلاوة الصوتية (M3 — الزر موجود ويعرض رسالة)، والمشاركة كصورة (خارج نطاق M2)، ومزامنة Supabase الكاملة (M6 — مزامنة الورد best-effort فقط).

## البنية (Feature-First + Cubit + Repository)

- الـ Cubit يكلم الـ Repository مباشرة — **لا طبقة UseCase**.
- الـ Widget للعرض فقط: لا API ولا SQL ولا Supabase في أي شاشة.
- لا ألوان ولا نصوص مكتوبة مباشرة في الشاشات:
  الألوان في `lib/core/theme/app_colors.dart`، والنصوص في
  `lib/core/constants/app_strings.dart`.
- كل ميزة في `lib/features/<name>/` بتقسيم ثابت:
  `data/models`, `data/datasources`, `data/repositories`,
  `presentation/cubit`, `presentation/pages`, `presentation/widgets`.

## التشغيل

```bash
flutter pub get
flutter analyze
flutter run
```

مع Supabase (اختياري في M0 — التطبيق يعمل في وضع تجريبي بدونه):

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=YOUR_ANON_KEY
```

**لا تضع مفاتيح Supabase في الكود أبدًا** — `--dart-define` فقط.

## الأصول الثنائية (يضيفها المستخدم بنفسه)

أداة الدفع المستخدمة ترفض الملفات الثنائية، لذلك هذه الملفات
**ليست** في الريبو ويجب إضافتها عبر واجهة GitHub أو git:

1. اللوجو النهائي (v6):
   `assets/images/wirdi_logo.webp`
   المصدر: `workspace/your_files/tsmym-ttbyq-wrdy/media-generation-wirdy-logo-splash-font-0-3935d95d-4c4a-4add-bd2d-194d826a581b.webp`
2. أي ملفات خطوط `.ttf` إن أردت خطوطًا محلية بدل `google_fonts`
   (انظر `assets/fonts/README.md`).

## المراحل

- **M0:** الأساس + الثيم + اللوجو + التنقل
- **M1:** Auth + الرئيسية + الصلاة
- **M2:** المصحف + الورد (هذه النسخة)
- **M3:** التلاوة + المشاركة + التكرار
- **M4:** الأذكار + الأحاديث
- **M5:** البروفايل + streak + المتصدرون + الحلقات
- **M6:** المزامنة مع Supabase والـ offline الكامل

التصميم المرجعي: النموذج التفاعلي `tsmym-ttbyq-wrdy`.
