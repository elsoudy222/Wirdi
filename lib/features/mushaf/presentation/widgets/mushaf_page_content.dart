import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/models/ayah.dart';
import '../cubit/mushaf_state.dart';

// محتوى صفحة مصحف واحدة (النص العثماني المتصل).
//
// الفكرة: نص المصحف متصل ومبرَّر (justify) مثل المصحف الورقي،
// لا بطاقات لكل آية. كل آية TextSpan داخل RichText واحد لكل
// سورة، ورقم الآية دائرة خضراء فاتحة (WidgetSpan).
//
// التفاعل مع الآية:
// - نقرة: تفسير الآية (bottom sheet).
// - ضغطة مطوّلة: قائمة (تفسير / نسخ / مفضلة / تلاوة / تكرار).
// الضغطة المطوّلة تُكتشف بمؤقّت 600ms في onTapDown، لأن
// TapGestureRecognizer وحده لا يميّز الضغطة المطوّلة.
class MushafPageContent extends StatefulWidget {
  const MushafPageContent({
    super.key,
    required this.state,
    required this.onTapAyah,
    required this.onLongPressAyah,
  });

  final MushafLoaded state;
  final void Function(Ayah ayah) onTapAyah;
  final void Function(Ayah ayah) onLongPressAyah;

  @override
  State<MushafPageContent> createState() => _MushafPageContentState();
}

class _MushafPageContentState extends State<MushafPageContent> {
  // الـ recognizers تُنشأ في build ويجب التخلص منها يدويًا.
  final List<TapGestureRecognizer> _recognizers = [];
  Timer? _longPressTimer;
  bool _longPressFired = false;

  @override
  void dispose() {
    _longPressTimer?.cancel();
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
    super.dispose();
  }

  TapGestureRecognizer _recognizerFor(Ayah ayah) {
    final recognizer = TapGestureRecognizer()
      ..onTapDown = (_) {
        _longPressFired = false;
        _longPressTimer?.cancel();
        _longPressTimer = Timer(const Duration(milliseconds: 600), () {
          _longPressFired = true;
          widget.onLongPressAyah(ayah);
        });
      }
      ..onTap = () {
        _longPressTimer?.cancel();
        // إن كانت الضغطة مطوّلة فقد فُتحت القائمة؛ لا نفتح التفسير.
        if (_longPressFired) {
          _longPressFired = false;
          return;
        }
        widget.onTapAyah(ayah);
      }
      ..onTapCancel = () {
        _longPressTimer?.cancel();
      };
    _recognizers.add(recognizer);
    return recognizer;
  }

  // هل هذه الآية ضمن نطاق التكرار المختار؟ (تُظلَّل ذهبيًا)
  bool _isInRepeatRange(Ayah ayah) {
    final state = widget.state;
    if (state.repeatMode == AyahRepeatMode.off) return false;
    if (state.repeatMode == AyahRepeatMode.ayah) {
      return state.repeatFrom?.key == ayah.key;
    }
    final from = state.repeatFrom;
    final to = state.repeatTo;
    if (from == null || to == null) return false;
    return _compare(ayah, from) >= 0 && _compare(ayah, to) <= 0;
  }

  // مقارنة آيتين بترتيب المصحف: سورة ثم آية.
  static int _compare(Ayah a, Ayah b) {
    if (a.surah != b.surah) return a.surah.compareTo(b.surah);
    return a.number.compareTo(b.number);
  }

  // أرقام عربية مشرقية (١٢٣) لأرقام الآيات كما في المصحف.
  static String _arabicDigits(int value) {
    const digits = '٠١٢٣٤٥٦٧٨٩';
    return value.toString().split('').map((c) => digits[int.parse(c)]).join();
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    // نجمع آيات الصفحة حسب السورة، حتى نعرض عنوان السورة
    // عند بدايتها أو تغيّرها منتصف الصفحة.
    final groups = <int, List<Ayah>>{};
    for (final ayah in state.ayahs) {
      groups.putIfAbsent(ayah.surah, () => []).add(ayah);
    }

    return Container(
      color: Theme.of(context).brightness == Brightness.dark
          ? AppColors.darkMushaf
          : AppColors.mushafCream,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          children: [
            // رأس الصفحة: الجزء يمينًا واسم السورة يسارًا (RTL).
            // اسم السورة داخل Flexible مع ellipsis حتى لا يتجاوز
            // الصف (RenderFlex overflow) على الشاشات الضيقة أو
            // مع تكبير خط النظام.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'الجزء ${_arabicDigits(state.info.juz)}',
                  style: AppTextStyles.bodyMuted,
                ),
                Flexible(
                  child: Text(
                    'سورة ${state.surahNames[state.ayahs.first.surah] ?? ''}',
                    style: AppTextStyles.title,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const Divider(color: AppColors.goldLight),
            const SizedBox(height: 8),
            for (final entry in groups.entries) ...[
              // عنوان السورة يظهر فقط عندما تبدأ السورة فعلًا
              // في هذه الصفحة (أول آية فيها رقم 1)؛ أما استكمال
              // سورة من الصفحة السابقة فلا عنوان له.
              if (entry.value.first.number == 1)
                _SurahHeader(name: state.surahNames[entry.key] ?? ''),
              RichText(
                textAlign: TextAlign.justify,
                text: TextSpan(
                  style: AppTextStyles.mushaf,
                  children: [
                    for (final ayah in entry.value) ...[
                      TextSpan(
                        text: '${ayah.text} ',
                        recognizer: _recognizerFor(ayah),
                        style: _isInRepeatRange(ayah)
                            ? AppTextStyles.mushaf.copyWith(
                                backgroundColor: AppColors.goldLight.withValues(
                                  alpha: 0.45,
                                ),
                              )
                            : null,
                      ),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: Container(
                          width: 30,
                          height: 30,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: const BoxDecoration(
                            color: AppColors.ayahCircle,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            _arabicDigits(ayah.number),
                            style: AppTextStyles.body.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                      const TextSpan(text: ' '),
                    ],
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
            // رقم الصفحة أسفلها.
            Text(
              'صفحة ${_arabicDigits(state.page)}',
              style: AppTextStyles.bodyMuted,
            ),
          ],
        ),
      ),
    );
  }
}

// عنوان سورة تبدأ منتصف الصفحة (إطار ذهبي باسم السورة).
class _SurahHeader extends StatelessWidget {
  const _SurahHeader({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.gold),
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.darkSurface
            : AppColors.surface,
      ),
      child: Text(
        'سورة $name',
        textAlign: TextAlign.center,
        style: AppTextStyles.headline.copyWith(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.goldLight
              : AppColors.primary,
        ),
      ),
    );
  }
}
