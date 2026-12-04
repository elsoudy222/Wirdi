# Auth — تسجيل الدخول وإنشاء الحساب

إنشاء حساب (صورة اختيارية، الاسم والإيميل وكلمة المرور إجبارية، 5 أفاتارات جاهزة أو رفع صورة)، تسجيل دخول بـ Google و Apple. البيانات: Supabase Auth. المرحلة: M1.

## التقسيم

- `data/models/` — نماذج البيانات (JSON <-> Dart).
- `data/datasources/` — مصدر محلي (SQLite/JSON) ومصدر بعيد (Supabase/API).
- `data/repositories/` — تنفيذ الـ Repository؛ الـ Cubit يكلمه مباشرة (لا طبقة UseCase).
- `presentation/cubit/` — حالات الـ Cubit فقط.
- `presentation/pages/` — الشاشات (عرض فقط، لا API ولا SQL فيها).
- `presentation/widgets/` — ويدجت خاصة بهذه الميزة فقط.
