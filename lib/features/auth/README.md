# Auth — تسجيل الدخول وإنشاء الحساب

إنشاء حساب (صورة اختيارية، الاسم والإيميل وكلمة المرور إجبارية، 5 أفاتارات جاهزة أو رفع صورة)، تسجيل دخول بـ Google و Apple. البيانات: Supabase Auth. المرحلة: M1 — **مُنفَّذة**.

## ما نُفِّذ في M1

- **إنشاء حساب** (`sign_up_page.dart`): الاسم والإيميل وكلمة المرور إجبارية (معلَّمة `*`)، والتحقق منها في الـ Cubit (اسم غير فارغ، إيميل بصيغة صحيحة، كلمة مرور 6 أحرف على الأقل). الصورة اختيارية: 5 أفاتارات جاهزة مرسومة داخل الكود (`avatar_picker.dart`، بلا ملفات ثنائية) أو رفع صورة من الجهاز بـ `image_picker` (تُحفظ محليًا في M1).
- **تسجيل دخول** (`auth_page.dart`): إيميل + كلمة مرور، وزرّا «المتابعة مع Google» و«المتابعة مع Apple» عبر Supabase OAuth.
- **الـ Cubit** (`auth_cubit.dart`): حالات `Initial/Loading/Authenticated/Unauthenticated/Error`، وكل التحقق فيه (دوال `validateName/validateEmail/validatePassword` مغطاة باختبارات في `test/auth_cubit_test.dart`).
- **الـ Repository** (`auth_repository.dart`): يكلم Supabase Auth عندما يكون المشروع مضبوطًا (`--dart-define=SUPABASE_URL` / `SUPABASE_ANON_KEY`)، وإلا يعمل في **وضع تجريبي** — الحساب يُحفظ على الجهاز فقط (SharedPreferences) ويُعرض شريط توضيحي في الشاشات (`demo_mode_banner.dart`). كلمة المرور لا تُتحقق منها في الوضع التجريبي لأنه لا يوجد خادم.
- **تسجيل الخروج**: من شاشة البروفايل ومن الإعدادات.
- **ما زال ناقصًا**: رفع الصورة إلى Supabase Storage، وتأكيد الإيميل، واستعادة كلمة المرور — مراحل لاحقة.

## التقسيم

- `data/models/` — نماذج البيانات (JSON <-> Dart).
- `data/datasources/` — مصدر محلي (SharedPreferences للوضع التجريبي) ومصدر بعيد (Supabase Auth).
- `data/repositories/` — تنفيذ الـ Repository؛ الـ Cubit يكلمه مباشرة (لا طبقة UseCase).
- `presentation/cubit/` — حالات الـ Cubit فقط.
- `presentation/pages/` — الشاشات (عرض فقط، لا API ولا SQL فيها).
- `presentation/widgets/` — ويدجت خاصة بهذه الميزة فقط.
