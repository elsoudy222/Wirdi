# Recitation — التلاوة والمشاركة

تلاوة بأكثر من شيخ (تحميل عند الطلب من EveryAyah / mp3quran)، تشغيل من آية، نهاية التلاوة (نهاية الصفحة / نهاية الورد / آية معينة)، تكرار الآية وتكرار النطاق، مشاركة صورة/نص بنطاق من/إلى. المرحلة: M3.

## التقسيم

- `data/models/` — نماذج البيانات (JSON <-> Dart).
- `data/datasources/` — مصدر محلي (SQLite/JSON) ومصدر بعيد (Supabase/API).
- `data/repositories/` — تنفيذ الـ Repository؛ الـ Cubit يكلمه مباشرة (لا طبقة UseCase).
- `presentation/cubit/` — حالات الـ Cubit فقط.
- `presentation/pages/` — الشاشات (عرض فقط، لا API ولا SQL فيها).
- `presentation/widgets/` — ويدجت خاصة بهذه الميزة فقط.
