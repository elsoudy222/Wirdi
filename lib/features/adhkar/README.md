# Adhkar — الأذكار

أذكار حصن المسلم: الصباح، المساء، بعد الصلاة، النوم، المسجد، الاستيقاظ، أدعية قرآنية، أدعية مأثورة، الرقية الشرعية، دعاء السفر — شبكة ملونة بهوية وردي، مع عداد تسبيح ومخصصة. البيانات: Hisn-Muslim-Json. المرحلة: M4.

## التقسيم

- `data/models/` — نماذج البيانات (JSON <-> Dart).
- `data/datasources/` — مصدر محلي (SQLite/JSON) ومصدر بعيد (Supabase/API).
- `data/repositories/` — تنفيذ الـ Repository؛ الـ Cubit يكلمه مباشرة (لا طبقة UseCase).
- `presentation/cubit/` — حالات الـ Cubit فقط.
- `presentation/pages/` — الشاشات (عرض فقط، لا API ولا SQL فيها).
- `presentation/widgets/` — ويدجت خاصة بهذه الميزة فقط.
