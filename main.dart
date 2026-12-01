import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const App());

const blue = Color(0xFF1565C0);
const green = Color(0xFF43A047);

String ar(int n) {
  const d = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  return n.toString().split('').map((c) => c == '-' ? '-' : d[int.parse(c)]).join();
}

class ClubDef {
  const ClubDef(this.name, this.a, this.b, [this.stars = 0]);
  final String name;
  final Color a;
  final Color b;
  final int stars;
}

const allClubs = <ClubDef>[
  // السعودية
  ClubDef('الاتحاد السعودي', Color(0xFFFFD600), Color(0xFF111111), 17),
  ClubDef('الهلال السعودي', Color(0xFF0D47A1), Color(0xFF42A5F5), 12),
  ClubDef('النصر السعودي', Color(0xFFFFD600), Color(0xFF0D47A1), 2),
  ClubDef('الأهلي السعودي', Color(0xFF2E7D32), Color(0xFFA5D6A7)),
  ClubDef('الشباب', Color(0xFFEEEEEE), Color(0xFF2E7D32)),
  ClubDef('الاتفاق', Color(0xFF2E7D32), Color(0xFF1B5E20)),
  ClubDef('التعاون', Color(0xFFFF6F00), Color(0xFFFFD600)),
  ClubDef('الفتح', Color(0xFF2E7D32), Color(0xFFFFD600)),
  ClubDef('الرائد', Color(0xFFC62828), Color(0xFFEEEEEE)),
  ClubDef('الفيحاء', Color(0xFFFFD600), Color(0xFF1565C0)),
  ClubDef('الخليج', Color(0xFFFFD600), Color(0xFF1565C0)),
  ClubDef('الأخدود', Color(0xFFC62828), Color(0xFF212121)),
  ClubDef('ضمك', Color(0xFFFFD600), Color(0xFF212121)),
  ClubDef('الوحدة', Color(0xFFC62828), Color(0xFFEEEEEE)),
  // مصر
  ClubDef('الأهلي المصري', Color(0xFFD32F2F), Color(0xFFEEEEEE)),
  ClubDef('الزمالك', Color(0xFFEEEEEE), Color(0xFFD32F2F)),
  ClubDef('بيراميدز', Color(0xFF29B6F6), Color(0xFF0D47A1)),
  ClubDef('المصري البورسعيدي', Color(0xFF2E7D32), Color(0xFF212121)),
  ClubDef('الإسماعيلي', Color(0xFFFFD600), Color(0xFF1565C0)),
  ClubDef('الاتحاد السكندري', Color(0xFF2E7D32), Color(0xFFEEEEEE)),
  // قطر والإمارات
  ClubDef('الريان', Color(0xFFC62828), Color(0xFFEEEEEE)),
  ClubDef('السد', Color(0xFFEEEEEE), Color(0xFFC62828)),
  ClubDef('الغرافة', Color(0xFFC62828), Color(0xFFEEEEEE)),
  ClubDef('الدحيل', Color(0xFFC62828), Color(0xFF212121)),
  ClubDef('العين', Color(0xFF6A1B9A), Color(0xFFEEEEEE)),
  ClubDef('الوحدة الإماراتي', Color(0xFFEEEEEE), Color(0xFF212121)),
  ClubDef('الشارقة', Color(0xFFEEEEEE), Color(0xFF1565C0)),
  ClubDef('الجزيرة', Color(0xFFC62828), Color(0xFF212121)),
  // المغرب وتونس
  ClubDef('الوداد', Color(0xFFC62828), Color(0xFFEEEEEE)),
  ClubDef('الرجاء', Color(0xFF2E7D32), Color(0xFFEEEEEE)),
  ClubDef('الترجي', Color(0xFFFFD600), Color(0xFFC62828)),
  ClubDef('الأفريقي', Color(0xFFC62828), Color(0xFFEEEEEE)),
  // إسبانيا
  ClubDef('ريال مدريد', Color(0xFFEEEEEE), Color(0xFFFFC107)),
  ClubDef('برشلونة', Color(0xFFA50044), Color(0xFF004D98), 1),
  ClubDef('أتلتيكو مدريد', Color(0xFFC62828), Color(0xFF1A237E)),
  ClubDef('إشبيلية', Color(0xFFEEEEEE), Color(0xFFC62828)),
  ClubDef('فالنسيا', Color(0xFF212121), Color(0xFFFF6F00)),
  ClubDef('فياريال', Color(0xFFFFD600), Color(0xFF1565C0)),
  ClubDef('ريال سوسيداد', Color(0xFF1565C0), Color(0xFFEEEEEE)),
  ClubDef('أتلتيك بلباو', Color(0xFFC62828), Color(0xFFEEEEEE)),
  ClubDef('ريال بيتيس', Color(0xFF2E7D32), Color(0xFFEEEEEE)),
  // إنجلترا
  ClubDef('مانشستر يونايتد', Color(0xFFD32F2F), Color(0xFF212121)),
  ClubDef('مانشستر سيتي', Color(0xFF81D4FA), Color(0xFF1565C0)),
  ClubDef('ليفربول', Color(0xFFC62828), Color(0xFFB71C1C)),
  ClubDef('تشيلسي', Color(0xFF1565C0), Color(0xFF0D47A1)),
  ClubDef('أرسنال', Color(0xFFD32F2F), Color(0xFFEEEEEE)),
  ClubDef('توتنهام', Color(0xFF0D47A1), Color(0xFFEEEEEE)),
  ClubDef('نيوكاسل', Color(0xFF212121), Color(0xFFEEEEEE)),
  ClubDef('أستون فيلا', Color(0xFF880E4F), Color(0xFF81D4FA)),
  ClubDef('وست هام', Color(0xFF880E4F), Color(0xFF81D4FA)),
  ClubDef('إيفرتون', Color(0xFF1565C0), Color(0xFFEEEEEE)),
  // إيطاليا
  ClubDef('يوفنتوس', Color(0xFF212121), Color(0xFFEEEEEE)),
  ClubDef('ميلان', Color(0xFFC62828), Color(0xFF212121)),
  ClubDef('إنتر ميلان', Color(0xFF1565C0), Color(0xFF212121)),
  ClubDef('نابولي', Color(0xFF29B6F6), Color(0xFF0D47A1)),
  ClubDef('روما', Color(0xFF8E0000), Color(0xFFFFA000)),
  ClubDef('لاتسيو', Color(0xFF81D4FA), Color(0xFFEEEEEE)),
  ClubDef('أتالانتا', Color(0xFF1565C0), Color(0xFF212121)),
  // ألمانيا وفرنسا
  ClubDef('بايرن ميونخ', Color(0xFFD32F2F), Color(0xFF1565C0)),
  ClubDef('بروسيا دورتموند', Color(0xFFFFD600), Color(0xFF212121)),
  ClubDef('باير ليفركوزن', Color(0xFFC62828), Color(0xFF212121)),
  ClubDef('لايبزيج', Color(0xFFEEEEEE), Color(0xFFC62828)),
  ClubDef('باريس سان جيرمان', Color(0xFF0D47A1), Color(0xFFC62828)),
  ClubDef('مارسيليا', Color(0xFF29B6F6), Color(0xFFEEEEEE)),
  ClubDef('ليون', Color(0xFFEEEEEE), Color(0xFF1565C0)),
  ClubDef('موناكو', Color(0xFFC62828), Color(0xFFEEEEEE)),
  // البرتغال وهولندا وتركيا
  ClubDef('بنفيكا', Color(0xFFC62828), Color(0xFFEEEEEE)),
  ClubDef('بورتو', Color(0xFF1565C0), Color(0xFFEEEEEE)),
  ClubDef('سبورتينج لشبونة', Color(0xFF2E7D32), Color(0xFFEEEEEE)),
  ClubDef('أياكس', Color(0xFFC62828), Color(0xFFEEEEEE)),
  ClubDef('جلطة سراي', Color(0xFFFFA000), Color(0xFFC62828)),
  ClubDef('فنربخشة', Color(0xFFFFD600), Color(0xFF0D47A1)),
  ClubDef('بشكتاش', Color(0xFF212121), Color(0xFFEEEEEE)),
  // أمريكا الجنوبية
  ClubDef('بوكا جونيورز', Color(0xFF1565C0), Color(0xFFFFD600)),
  ClubDef('ريفر بليت', Color(0xFFEEEEEE), Color(0xFFC62828)),
  ClubDef('فلامنجو', Color(0xFFC62828), Color(0xFF212121)),
  ClubDef('بالميراس', Color(0xFF2E7D32), Color(0xFFEEEEEE)),
];

class Club {
  Club(this.name, this.a, this.b, this.stars, this.order);
  final String name;
  final Color a;
  final Color b;
  final int order;
  int stars;
  int points = 0;
  final Key key = UniqueKey();
}

Widget crestW(Color a, Color b, String name, double size) {
  final letter = name.startsWith('ال') && name.length > 2 ? name.substring(2, 3) : name.substring(0, 1);
  return Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [a, b],
      ),
      border: Border.all(color: Colors.white, width: 2),
    ),
    child: Text(
      letter,
      style: TextStyle(
        color: Colors.white,
        fontSize: size * 0.5,
        fontWeight: FontWeight.w900,
        shadows: const [Shadow(color: Colors.black87, blurRadius: 4)],
      ),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: const Locale('ar'),
        builder: (c, w) => Directionality(textDirection: TextDirection.rtl, child: w!),
        theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: Colors.white),
        home: const Home(),
      );
}

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  static const rowH = 86.0;
  final clubs = <Club>[];
  final nameCtrl = TextEditingController();
  final searchCtrl = TextEditingController();
  final nameFocus = FocusNode();
  final undo = <VoidCallback>[];
  final history = <String>[];
  int _next = 0;

  bool searching = false;
  bool muted = true;
  bool live = false;
  bool anim = true;

  Duration get dur => anim ? const Duration(milliseconds: 100) : Duration.zero;

  static const _r0 = BoxDecoration(
    color: Color(0xFFE3F2FD),
    borderRadius: BorderRadius.all(Radius.circular(22)),
    border: Border.fromBorderSide(BorderSide(color: Color(0xFF64B5F6), width: 2)),
  );
  static const _r1 = BoxDecoration(
    color: Color(0xFFE8F5E9),
    borderRadius: BorderRadius.all(Radius.circular(22)),
    border: Border.fromBorderSide(BorderSide(color: Color(0xFF66BB6A), width: 2)),
  );
  static const _rn = BoxDecoration(
    color: Color(0xFFFAFAFA),
    borderRadius: BorderRadius.all(Radius.circular(22)),
    border: Border.fromBorderSide(BorderSide(color: Color(0xFFE0E0E0), width: 1.5)),
  );

  void push(String h, VoidCallback u) {
    history.add(h);
    undo.add(u);
  }

  void undoLast() {
    if (undo.isEmpty) return;
    final f = undo.removeLast();
    if (history.isNotEmpty) history.removeLast();
    setState(f);
  }

  void addDef(ClubDef d) {
    if (clubs.any((c) => c.name == d.name)) return;
    final c = Club(d.name, d.a, d.b, d.stars, _next++);
    setState(() => clubs.add(c));
    push('إضافة ${d.name}', () => clubs.remove(c));
  }

  void addCustom() {
    final n = nameCtrl.text.trim();
    if (n.isEmpty) return;
    final existing = allClubs.where((d) => d.name == n);
    if (existing.isNotEmpty) {
      addDef(existing.first);
    } else {
      final sum = n.codeUnits.fold<int>(0, (p, c) => p + c);
      final m = Colors.primaries[sum % Colors.primaries.length];
      addDef(ClubDef(n, m.shade600, m.shade900));
    }
    nameCtrl.clear();
  }

  void change(Club c, int d) {
    if (d == 0) return;
    final old = c.points;
    setState(() => c.points += d);
    push('${c.name}  ${d > 0 ? '+' : ''}${ar(d)}', () => c.points = old);
    if (!muted) SystemSound.play(SystemSoundType.click);
  }

  void removeClub(Club c) {
    setState(() => clubs.remove(c));
    push('حذف ${c.name}', () => clubs.add(c));
  }

  void resetAll() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تصفير كل النقاط؟'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('لا')),
          FilledButton(
            onPressed: () {
              final old = {for (final c in clubs) c: c.points};
              setState(() {
                for (final c in clubs) {
                  c.points = 0;
                }
              });
              push('تصفير النقاط', () => old.forEach((c, p) => c.points = p));
              Navigator.pop(ctx);
            },
            child: const Text('نعم'),
          ),
        ],
      ),
    );
  }

  void pointsDialog(Club c) {
    final t = TextEditingController();
    void apply(int sign) {
      change(c, sign * (int.tryParse(t.text) ?? 0));
      Navigator.pop(context);
    }

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.black38,
      transitionDuration: Duration.zero,
      pageBuilder: (_, __, ___) => Directionality(
        textDirection: TextDirection.rtl,
        child: Align(
          alignment: const Alignment(0, -0.5),
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: 300,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(c.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: t,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(hintText: 'اكتب النقاط'),
                    onSubmitted: (_) => apply(1),
                  ),
                  const SizedBox(height: 10),
                  Row(children: [
                    Expanded(child: OutlinedButton(onPressed: () => apply(-1), child: const Text('خصم'))),
                    const SizedBox(width: 8),
                    Expanded(child: FilledButton(onPressed: () => apply(1), child: const Text('إضافة'))),
                  ]),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void editDialog(Club c) {
    final t = TextEditingController(text: c.stars.toString());
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(c.name),
        content: TextField(
          controller: t,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(labelText: 'عدد النجوم (البطولات)'),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              removeClub(c);
            },
            child: const Text('حذف النادي', style: TextStyle(color: Colors.red)),
          ),
          FilledButton(
            onPressed: () {
              setState(() => c.stars = int.tryParse(t.text) ?? 0);
              Navigator.pop(ctx);
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  void openPicker() {
    final q = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: StatefulBuilder(builder: (ctx, setSheet) {
          final f = allClubs.where((d) => q.text.isEmpty || d.name.contains(q.text.trim())).toList();
          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
            child: SizedBox(
              height: MediaQuery.of(ctx).size.height * 0.8,
              child: Column(children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    controller: q,
                    onChanged: (_) => setSheet(() {}),
                    decoration: InputDecoration(
                      hintText: 'ابحث عن نادي',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: f.length,
                    itemExtent: 64,
                    itemBuilder: (_, i) {
                      final d = f[i];
                      final has = clubs.any((c) => c.name == d.name);
                      return ListTile(
                        leading: crestW(d.a, d.b, d.name, 40),
                        title: Text(d.name),
                        trailing: has
                            ? const Icon(Icons.check_circle, color: green)
                            : const Icon(Icons.add_circle_outline, color: blue),
                        onTap: () {
                          if (!has) {
                            addDef(d);
                            setSheet(() {});
                          }
                        },
                      );
                    },
                  ),
                ),
              ]),
            ),
          );
        }),
      ),
    );
  }

  void historyDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('السجل'),
        content: SizedBox(
          width: 300,
          height: 300,
          child: history.isEmpty
              ? const Center(child: Text('لا يوجد شيء بعد'))
              : ListView(children: [
                  for (final h in history.reversed.take(50)) ListTile(dense: true, title: Text(h)),
                ]),
        ),
      ),
    );
  }

  void settingsDialog() {
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          title: const Text('الإعدادات'),
          content: SwitchListTile(
            title: const Text('حركة الترتيب'),
            value: anim,
            onChanged: (v) {
              setState(() => anim = v);
              setD(() {});
            },
          ),
        ),
      ),
    );
  }

  void toggleLive() {
    setState(() => live = !live);
    SystemChrome.setEnabledSystemUIMode(live ? SystemUiMode.immersiveSticky : SystemUiMode.edgeToEdge);
  }

  Widget banner(Club? lead) {
    final a = lead?.a ?? const Color(0xFFFFD600);
    final b = lead?.b ?? const Color(0xFF212121);
    final label = lead == null
        ? 'العب معانا'
        : (lead.stars > 0 ? '${lead.name} ★${lead.stars}' : lead.name);
    return SizedBox(
      height: 210,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          // ضع صورة اللاعب في assets/player.png
          Image.asset(
            'assets/player.png',
            height: 200,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => SizedBox(
              height: 200,
              width: 130,
              child: Stack(alignment: Alignment.bottomRight, children: [
                Align(alignment: Alignment.center, child: Icon(Icons.person, size: 170, color: a)),
                const Icon(Icons.sports_soccer, size: 56, color: Colors.black87),
              ]),
            ),
          ),
          Row(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 6, height: 190, color: const Color(0xFFFFC107)),
            Transform(
              transform: Matrix4.skewY(-0.06),
              child: SizedBox(
                width: 190,
                height: 125,
                child: Stack(fit: StackFit.expand, children: [
                  Row(children: [
                    for (var i = 0; i < 5; i++) Expanded(child: ColoredBox(color: i.isEven ? a : b)),
                  ]),
                  Center(
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      if (lead != null) crestW(a, b, lead.name, 44),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        color: Colors.black45,
                        child: Text(
                          label,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 16, fontWeight: FontWeight.w900),
                        ),
                      ),
                    ]),
                  ),
                ]),
              ),
            ),
          ]),
        ]),
      ),
    );
  }

  Widget row(Club c, int rank) {
    final deco = c.points > 0 ? (rank == 0 ? _r0 : (rank == 1 ? _r1 : _rn)) : _rn;
    return AnimatedPositioned(
      key: c.key,
      duration: dur,
      curve: Curves.easeOut,
      top: rank * rowH,
      left: 0,
      right: 0,
      height: rowH,
      child: RepaintBoundary(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Dismissible(
            key: ValueKey(c.key),
            direction: DismissDirection.startToEnd,
            onDismissed: (_) => removeClub(c),
            background: const DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.all(Radius.circular(22)),
              ),
            ),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => pointsDialog(c),
              onLongPress: () => editDialog(c),
              child: DecoratedBox(
                decoration: deco,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(children: [
                    crestW(c.a, c.b, c.name, 52),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Text(
                        c.name,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                      ),
                    ),
                    if (c.stars > 0) ...[
                      const SizedBox(width: 4),
                      const Icon(Icons.star_rounded, color: Color(0xFFFFB300), size: 26),
                      if (c.stars > 1)
                        Text('${c.stars}',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                    ],
                    const Spacer(),
                    Text(
                      ar(c.points),
                      style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    searchCtrl.dispose();
    nameFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final all = [...clubs]..sort((a, b) {
        final p = b.points.compareTo(a.points);
        return p != 0 ? p : a.order.compareTo(b.order);
      });
    final q = searchCtrl.text.trim();
    final list = (searching && q.isNotEmpty) ? all.where((c) => c.name.contains(q)).toList() : all;
    final lead = all.isNotEmpty && all.first.points > 0 ? all.first : null;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
            child: Row(children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: blue),
                onPressed: toggleLive,
                icon: const Icon(Icons.emoji_events, color: Color(0xFFFFC107)),
                label: Text(live ? 'خروج' : 'العرض المباشر'),
              ),
              const SizedBox(width: 6),
              if (!live) ...[
                IconButton(
                  onPressed: () => setState(() {
                    searching = !searching;
                    if (!searching) searchCtrl.clear();
                  }),
                  icon: Icon(Icons.search, color: searching ? blue : Colors.black87),
                ),
                IconButton(onPressed: historyDialog, icon: const Icon(Icons.history)),
                IconButton(
                  onPressed: () => setState(() => muted = !muted),
                  icon: Icon(muted ? Icons.volume_off : Icons.volume_up, color: blue),
                ),
                IconButton(onPressed: settingsDialog, icon: const Icon(Icons.settings)),
              ],
            ]),
          ),
          if (searching && !live)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
              child: TextField(
                controller: searchCtrl,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'ابحث في القائمة',
                  isDense: true,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                ),
              ),
            ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(children: [
                banner(lead),
                if (!live)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(children: [
                      Expanded(
                        child: TextField(
                          controller: nameCtrl,
                          focusNode: nameFocus,
                          onSubmitted: (_) => addCustom(),
                          decoration: InputDecoration(
                            hintText: 'اسم نادي جديد',
                            suffixIcon: Padding(
                              padding: const EdgeInsets.all(6),
                              child: ActionChip(
                                avatar: const Text('🌍'),
                                label: const Text('أندية العالم'),
                                onPressed: openPicker,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(color: blue, width: 2),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(color: blue, width: 2),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ValueListenableBuilder<TextEditingValue>(
                        valueListenable: nameCtrl,
                        builder: (_, v, __) => FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: blue,
                            minimumSize: const Size(100, 56),
                          ),
                          onPressed: v.text.trim().isEmpty ? null : addCustom,
                          child: const Text('+ إضافة'),
                        ),
                      ),
                    ]),
                  ),
                SizedBox(
                  height: list.length * rowH,
                  child: Stack(children: [
                    for (var i = 0; i < list.length; i++) row(list[i], i),
                  ]),
                ),
                const SizedBox(height: 12),
              ]),
            ),
          ),
          if (!live)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
              child: Row(children: [
                Expanded(
                  flex: 3,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                        backgroundColor: blue, minimumSize: const Size(0, 48)),
                    onPressed: () => nameFocus.requestFocus(),
                    icon: const Icon(Icons.add),
                    label: const Text('نادي جديد'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(minimumSize: const Size(0, 48)),
                    onPressed: undoLast,
                    icon: const Icon(Icons.redo),
                    label: const Text('تراجع'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 3,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(minimumSize: const Size(0, 48)),
                    onPressed: resetAll,
                    icon: const Icon(Icons.refresh),
                    label: const Text('تصفير النقاط'),
                  ),
                ),
              ]),
            ),
        ]),
      ),
    );
  }
}
