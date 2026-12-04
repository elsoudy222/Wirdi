# Prayer — مواقيت الصلاة

مواقيت الصلاة الخمس + الشروق، الصلاة القادمة والمتبقي عليها. الحساب على الجهاز بمكتبة adhan، مع التحقق عبر Aladhan API. المرحلة: M1.

## التقسيم

- `data/models/` — نماذج البيانات (JSON <-> Dart).
- `data/datasources/` — مصدر محلي (SQLite/JSON) ومصدر بعيد (Supabase/API).
- `data/repositories/` — تنفيذ الـ Repository؛ الـ Cubit يكلمه مباشرة (لا طبقة UseCase).
- `presentation/cubit/` — حالات الـ Cubit فقط.
- `presentation/pages/` — الشاشات (عرض فقط، لا API ولا SQL فيها).
- `presentation/widgets/` — ويدجت خاصة بهذه الميزة فقط.
