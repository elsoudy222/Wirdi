# Wird — الورد اليومي

ورد يومي بالصفحات أو الأحزاب أو الأجزاء، بطاقة الورد الحالي في الرئيسية، زر «أتممت القراءة» (يُفعّل فقط عند الوصول لآخر آية في الورد + التأكيد)، تقدم الختمة، الأوراد السابقة والقادمة. المرحلة: M2.

## التقسيم

- `data/models/` — نماذج البيانات (JSON <-> Dart).
- `data/datasources/` — مصدر محلي (SQLite/JSON) ومصدر بعيد (Supabase/API).
- `data/repositories/` — تنفيذ الـ Repository؛ الـ Cubit يكلمه مباشرة (لا طبقة UseCase).
- `presentation/cubit/` — حالات الـ Cubit فقط.
- `presentation/pages/` — الشاشات (عرض فقط، لا API ولا SQL فيها).
- `presentation/widgets/` — ويدجت خاصة بهذه الميزة فقط.
