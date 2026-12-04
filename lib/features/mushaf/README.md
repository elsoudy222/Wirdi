# Mushaf — المصحف

صفحات المصحف العثماني المتصلة (604 صفحة، خلفية كريمي، أرقام آيات في دوائر خضراء)، الضغط على آية للتفسير، الضغطة المطولة لقائمة الآية، bookmark للصفحة. البيانات: Tanzil + madani-mushaf-json + تفسير ميسر. المرحلة: M2.

## التقسيم

- `data/models/` — نماذج البيانات (JSON <-> Dart).
- `data/datasources/` — مصدر محلي (SQLite/JSON) ومصدر بعيد (Supabase/API).
- `data/repositories/` — تنفيذ الـ Repository؛ الـ Cubit يكلمه مباشرة (لا طبقة UseCase).
- `presentation/cubit/` — حالات الـ Cubit فقط.
- `presentation/pages/` — الشاشات (عرض فقط، لا API ولا SQL فيها).
- `presentation/widgets/` — ويدجت خاصة بهذه الميزة فقط.
