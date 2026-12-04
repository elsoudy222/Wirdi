# Halaqat — الحلقات

حلقات قراءة حية حسب السورة (مثال: البقرة)، انضمام ومقارنة تقدم الصفحات. قراءة ومشاركة تقدم فقط في v1 — لا شات. البيانات: Supabase Realtime. المرحلة: M5.

## التقسيم

- `data/models/` — نماذج البيانات (JSON <-> Dart).
- `data/datasources/` — مصدر محلي (SQLite/JSON) ومصدر بعيد (Supabase/API).
- `data/repositories/` — تنفيذ الـ Repository؛ الـ Cubit يكلمه مباشرة (لا طبقة UseCase).
- `presentation/cubit/` — حالات الـ Cubit فقط.
- `presentation/pages/` — الشاشات (عرض فقط، لا API ولا SQL فيها).
- `presentation/widgets/` — ويدجت خاصة بهذه الميزة فقط.
