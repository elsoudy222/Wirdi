# assets/data — بيانات المحتوى

## ملفات M2 (موجودة)

| الملف | المصدر | الوصف |
|---|---|---|
| `quran_uthmani.json` | api.alquran.cloud/v1/quran/quran-uthmani | النص العثماني الكامل مضغوطًا: `{"surahs":[{"number":1,"name":"...","ayahs":[{"number":1,"page":1,"juz":1,"text":"..."}]}]}`. رقم الآية هو رقمها داخل السورة. اسم السورة بدون بادئة «سُورَةُ». |
| `mushaf_pages.json` | مشتق من الملف أعلاه | 604 صفحة: `[{"page":1,"firstSurah":1,"firstAyah":1,"lastSurah":1,"lastAyah":7,"juz":1}, ...]` |

**تم التحقق بسكريبت (وليس بالنظر):** 114 سورة، 6236 آية، 604 صفحات،
كل آية على صفحة 1..604 وجزء 1..30. نفس العدّادات مؤكدة في اختبار
Flutter (`test/mushaf_seed_test.dart`).

عند أول تشغيل ينسخ `QuranSeeder` هذين الملفين إلى جداول Drift
(مرة واحدة فقط — idempotent)، وبعدها يقرأ التطبيق من قاعدة
البيانات لا من الملفات.

## ملفات المراحل التالية (ليست بعد)

| الملف (لاحقًا) | المصدر | المرحلة |
|---|---|---|
| `tafsir_muyassar.json` | التفسير الميسر عبر Quran.com API — يُجلب عند الطلب ويُحفظ في Drift، لا ملف مضمّن | M2 |
| `hadith.json` | fawazahmed0/hadith-api — الكتب الستة (Public Domain) | M4 |
| `adhkar.json` | Hisn-Muslim-Json — حصن المسلم | M4 |

لا تضع مفاتيح أو بيانات حساسة هنا أبدًا.
