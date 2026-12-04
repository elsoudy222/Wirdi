# Profile — البروفايل والستريك

الملف الشخصي (صورة/أفاتار)، ستريك أيام القراءة المتتالية — يُحسب فقط عند إتمام ورد كامل في اليوم. المرحلة: M5.

## التقسيم

- `data/models/` — نماذج البيانات (JSON <-> Dart).
- `data/datasources/` — مصدر محلي (SQLite/JSON) ومصدر بعيد (Supabase/API).
- `data/repositories/` — تنفيذ الـ Repository؛ الـ Cubit يكلمه مباشرة (لا طبقة UseCase).
- `presentation/cubit/` — حالات الـ Cubit فقط.
- `presentation/pages/` — الشاشات (عرض فقط، لا API ولا SQL فيها).
- `presentation/widgets/` — ويدجت خاصة بهذه الميزة فقط.
