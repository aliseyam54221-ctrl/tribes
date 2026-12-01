import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const App());

const blue = Color(0xFF1565C0);
const green = Color(0xFF43A047);

String ar(int n) => n.toString();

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
  String? logo;
  final Key key = UniqueKey();

  Map<String, dynamic> toJson() =>
      {'n': name, 'a': a.value, 'b': b.value, 's': stars, 'p': points, 'o': order, 'l': logo};

  static Club fromJson(Map<String, dynamic> j) =>
      Club(j['n'] as String, Color(j['a'] as int), Color(j['b'] as int), j['s'] as int, j['o'] as int)
        ..points = j['p'] as int
        ..logo = j['l'] as String?;
}

Widget crestW(Color a, Color b, String name, double size, {String? logo}) {
  if (logo != null) {
    return ClipOval(
      child: Image.file(File(logo), width: size, height: size, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => crestW(a, b, name, size)),
    );
  }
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
  Timer? _timer;
  String? playerPath;
  String? flagPath;
  SharedPreferences? _prefs;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    _prefs = await SharedPreferences.getInstance();
    final pp = _prefs!.getString('playerPath');
    final fp = _prefs!.getString('flagPath');
    if (pp != null || fp != null) {
      setState(() {
        playerPath = pp;
        flagPath = fp;
      });
    }
    final raw = _prefs!.getString('clubs');
    if (raw == null) return;
    try {
      final l = (jsonDecode(raw) as List)
          .map((e) => Club.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
      setState(() {
        clubs.addAll(l);
        _next = l.fold<int>(0, (m, c) => c.order >= m ? c.order + 1 : m);
      });
    } catch (_) {}
  }

  // حفظ مؤجل عشان ما يبطّأش التطبيق
  void _saveSoon() {
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 300), () {
      _prefs?.setString('clubs', jsonEncode(clubs.map((c) => c.toJson()).toList()));
    });
  }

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
    _saveSoon();
  }

  void addDef(ClubDef d) {
    if (clubs.any((c) => c.name == d.name)) return;
    final c = Club(d.name, d.a, d.b, d.stars, _next++);
    setState(() => clubs.add(c));
    push('إضافة ${d.name}', () => clubs.remove(c));
    _saveSoon();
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
    _saveSoon();
  }

  Future<String?> _pickCopy(String tag) async {
    final x = await ImagePicker()
        .pickImage(source: ImageSource.gallery, maxWidth: 1024, maxHeight: 1024);
    if (x == null) return null;
    final dir = await getApplicationDocumentsDirectory();
    final f = await File(x.path)
        .copy('${dir.path}/${tag}_${DateTime.now().millisecondsSinceEpoch}.png');
    return f.path;
  }

  Future<void> pickPlayer() async {
    final p = await _pickCopy('player');
    if (p == null || !mounted) return;
    setState(() => playerPath = p);
    _prefs?.setString('playerPath', p);
  }

  Future<void> pickFlag() async {
    final p = await _pickCopy('flag');
    if (p == null || !mounted) return;
    setState(() => flagPath = p);
    _prefs?.setString('flagPath', p);
  }

  void resetBanner(String key) {
    setState(() {
      if (key == 'playerPath') {
        playerPath = null;
      } else {
        flagPath = null;
      }
    });
    _prefs?.remove(key);
  }

  Future<void> pickLogo(Club c) async {
    final x = await ImagePicker()
        .pickImage(source: ImageSource.gallery, maxWidth: 256, maxHeight: 256);
    if (x == null) return;
    final dir = await getApplicationDocumentsDirectory();
    final saved = await File(x.path)
        .copy('${dir.path}/logo_${c.order}_${DateTime.now().millisecondsSinceEpoch}.png');
    if (!mounted) return;
    setState(() => c.logo = saved.path);
    _saveSoon();
  }

  void removeClub(Club c) {
    setState(() => clubs.remove(c));
    push('حذف ${c.name}', () => clubs.add(c));
    _saveSoon();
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
              _saveSoon();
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
              _saveSoon();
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

    Widget fallbackPlayer() => SizedBox(
          height: 200,
          width: 140,
          child: Stack(children: [
            CustomPaint(size: const Size(140, 200), painter: PlayerPainter(a, b)),
            const Positioned(
              left: 2,
              top: 106,
              child: DecoratedBox(
                decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: Icon(Icons.sports_soccer, size: 42, color: Colors.black87),
              ),
            ),
          ]),
        );

    Widget fallbackFlag() => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(width: 6, height: 190, color: const Color(0xFFFFC107)),
            Transform(
              transform: Matrix4.skewY(-0.06),
              child: SizedBox(
                width: 190,
                height: 125,
                child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  for (var i = 0; i < 5; i++) Expanded(child: ColoredBox(color: i.isEven ? a : b)),
                ]),
              ),
            ),
          ],
        );

    final player = playerPath != null
        ? Image.file(File(playerPath!),
            height: 200, fit: BoxFit.contain, errorBuilder: (_, __, ___) => fallbackPlayer())
        : Image.asset('assets/player.png',
            height: 200, fit: BoxFit.contain, errorBuilder: (_, __, ___) => fallbackPlayer());

    final flagImg = flagPath != null
        ? Image.file(File(flagPath!),
            width: 200,
            height: 190,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => fallbackFlag())
        : Image.asset('assets/flag.png',
            width: 200,
            height: 190,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => fallbackFlag());

    return SizedBox(
      height: 210,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          // اضغط على اللاعب لتغيير صورته، وضغطة طويلة للرجوع للرسمة
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: pickPlayer,
            onLongPress: () => resetBanner('playerPath'),
            child: player,
          ),
          // اضغط على العلم لتغييره
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: pickFlag,
            onLongPress: () => resetBanner('flagPath'),
            child: SizedBox(
              width: 200,
              height: 190,
              child: Stack(children: [
                flagImg,
                Align(
                  alignment: const Alignment(0.05, -0.25),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    if (lead != null) crestW(a, b, lead.name, 44, logo: lead.logo),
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
                    GestureDetector(
                      onTap: () => pickLogo(c),
                      child: crestW(c.a, c.b, c.name, 52, logo: c.logo),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Row(children: [
                        Flexible(
                          child: Text(
                            c.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700),
                          ),
                        ),
                        if (c.stars > 0) ...[
                          const SizedBox(width: 4),
                          const Icon(Icons.star_rounded, color: Color(0xFFFFB300), size: 26),
                          if (c.stars > 1)
                            Text('${c.stars}',
                                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                        ],
                      ]),
                    ),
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
    _timer?.cancel();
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
                            focusedBorder: OutlineInputBorder(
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
                        backgroundColor: blue, minimumSize: const Size(0, 48), padding: const EdgeInsets.symmetric(horizontal: 6)),
                    onPressed: () => nameFocus.requestFocus(),
                    icon: const Icon(Icons.add),
                    label: const FittedBox(child: Text('نادي جديد')),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 3,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(minimumSize: const Size(0, 48), padding: const EdgeInsets.symmetric(horizontal: 6)),
                    onPressed: undoLast,
                    icon: const Icon(Icons.redo),
                    label: const FittedBox(child: Text('تراجع')),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 3,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(minimumSize: const Size(0, 48), padding: const EdgeInsets.symmetric(horizontal: 6)),
                    onPressed: resetAll,
                    icon: const Icon(Icons.refresh),
                    label: const FittedBox(child: Text('تصفير النقاط')),
                  ),
                ),
              ]),
            ),
        ]),
      ),
    );
  }
}

class PlayerPainter extends CustomPainter {
  PlayerPainter(this.a, this.b);
  final Color a;
  final Color b;

  @override
  void paint(Canvas canvas, Size size) {
    const skinC = Color(0xFFE8B98A);
    final skin = Paint()..color = skinC;
    final p = Paint();
    // الأرجل
    canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(48, 140, 18, 50), const Radius.circular(6)), skin);
    canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(78, 140, 18, 50), const Radius.circular(6)), skin);
    // الشرابات
    p.color = a;
    canvas.drawRect(const Rect.fromLTWH(48, 162, 18, 24), p);
    canvas.drawRect(const Rect.fromLTWH(78, 162, 18, 24), p);
    // الحذاء
    p.color = Colors.black87;
    canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(44, 184, 26, 12), const Radius.circular(5)), p);
    canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(74, 184, 26, 12), const Radius.circular(5)), p);
    // الشورت
    p.color = b;
    canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(42, 118, 62, 36), const Radius.circular(8)), p);
    // الأذرع
    final arm = Paint()
      ..color = skinC
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawLine(const Offset(38, 68), const Offset(26, 118), arm);
    canvas.drawLine(const Offset(108, 68), const Offset(130, 40), arm);
    // التيشيرت بخطوط
    final jersey = RRect.fromRectAndRadius(
        const Rect.fromLTWH(34, 54, 78, 70), const Radius.circular(14));
    canvas.save();
    canvas.clipRRect(jersey);
    const n = 5;
    for (var i = 0; i < n; i++) {
      p.color = i.isEven ? a : b;
      canvas.drawRect(Rect.fromLTWH(34 + i * 78 / n, 54, 78 / n + 0.5, 70), p);
    }
    canvas.restore();
    // الرقبة والراس
    canvas.drawRect(const Rect.fromLTWH(66, 46, 14, 12), skin);
    canvas.drawCircle(const Offset(73, 30), 22, skin);
    // الشعر
    p.color = const Color(0xFF2B1B10);
    canvas.drawArc(const Rect.fromLTWH(51, 8, 44, 40), 3.14159, 3.14159, true, p);
    // العيون والابتسامة
    p.color = Colors.black87;
    canvas.drawCircle(const Offset(65, 29), 2, p);
    canvas.drawCircle(const Offset(81, 29), 2, p);
    final smile = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    canvas.drawArc(const Rect.fromLTWH(63, 32, 20, 12), 0.2, 2.7, false, smile);
  }

  @override
  bool shouldRepaint(PlayerPainter o) => o.a != a || o.b != b;
}
