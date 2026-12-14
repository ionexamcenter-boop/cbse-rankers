import 'dart:async';
import 'package:flutter/material.dart';

const navy = Color(0xFF0B1F5C);
const deep = Color(0xFF07143D);
const gold = Color(0xFFF5B301);
const paper = Color(0xFFF6F7FB);

final lang = ValueNotifier<String>('en');
final profile = {'name': 'Student', 'cls': '10', 'stream': ''};

const _s = {
  'en': {
    'tag': 'LEARN TODAY, LEAD TOMORROW.', 'hello': 'Hello', 'search': 'Search courses, teachers, topics',
    'featured': 'Featured Courses', 'popular': 'Popular Courses', 'recent': 'Recently Added',
    'rec': 'Recommended for You', 'cont': 'Continue Watching', 'cat': 'Categories',
    'home': 'Home', 'my': 'My Courses', 'learn': 'Journey', 'prof': 'Profile',
    'next': 'Next', 'skip': 'Skip', 'start': 'Get started', 'phone': 'Mobile number',
    'otp': 'Send OTP', 'enterOtp': 'Enter the 6-digit OTP (demo: 123456)', 'verify': 'Verify and continue',
    'cls': 'Your class', 'stream': 'Your stream', 'name': 'Your name', 'save': 'Save and continue',
    'offer': 'Launch offer: 40% off on all Class 10 and 12 batches', 'enroll': 'Enroll now',
    'lang': 'Language', 'contact': 'Contact Kishan Sir', 'journey': 'Your learning journey',
    'wrongOtp': 'That OTP is not correct. Try 123456.', 'badPhone': 'Enter a valid 10-digit mobile number.',
    'onb1': 'Learn from Kishan Sir', 'onb1d': 'Clear, concept-first CBSE lectures in English and Hindi.',
    'onb2': 'Notes, tests and ranks', 'onb2d': 'Download notes, take chapter tests and see where you stand.',
    'onb3': 'Study anywhere', 'onb3d': 'Pick up every lecture exactly where you left off.',
  },
  'hi': {
    'tag': 'आज सीखो, कल नेतृत्व करो।', 'hello': 'नमस्ते', 'search': 'कोर्स, शिक्षक, टॉपिक खोजें',
    'featured': 'फ़ीचर्ड कोर्स', 'popular': 'लोकप्रिय कोर्स', 'recent': 'हाल ही में जोड़े गए',
    'rec': 'आपके लिए सुझाव', 'cont': 'देखना जारी रखें', 'cat': 'श्रेणियाँ',
    'home': 'होम', 'my': 'मेरे कोर्स', 'learn': 'सफ़र', 'prof': 'प्रोफ़ाइल',
    'next': 'आगे', 'skip': 'छोड़ें', 'start': 'शुरू करें', 'phone': 'मोबाइल नंबर',
    'otp': 'OTP भेजें', 'enterOtp': '6 अंकों का OTP डालें (डेमो: 123456)', 'verify': 'सत्यापित करें',
    'cls': 'आपकी कक्षा', 'stream': 'आपकी स्ट्रीम', 'name': 'आपका नाम', 'save': 'सेव करके आगे बढ़ें',
    'offer': 'लॉन्च ऑफ़र: कक्षा 10 और 12 के सभी बैच पर 40% छूट', 'enroll': 'अभी जुड़ें',
    'lang': 'भाषा', 'contact': 'किशन सर से संपर्क करें', 'journey': 'आपकी सीखने की यात्रा',
    'wrongOtp': 'OTP सही नहीं है। 123456 डालें।', 'badPhone': '10 अंकों का सही मोबाइल नंबर डालें।',
    'onb1': 'किशन सर से सीखें', 'onb1d': 'अंग्रेज़ी और हिंदी में सरल, कॉन्सेप्ट-आधारित CBSE लेक्चर।',
    'onb2': 'नोट्स, टेस्ट और रैंक', 'onb2d': 'नोट्स डाउनलोड करें, चैप्टर टेस्ट दें और अपनी रैंक देखें।',
    'onb3': 'कहीं भी पढ़ें', 'onb3d': 'हर लेक्चर वहीं से शुरू करें जहाँ छोड़ा था।',
  },
};
String t(String k) => _s[lang.value]![k] ?? k;

class Course {
  final String title, subject, cls;
  final int price, mrp;
  final double rating;
  final Color color;
  final IconData icon;
  const Course(this.title, this.subject, this.cls, this.price, this.mrp, this.rating, this.color, this.icon);
}

const courses = [
  Course('Class 10 Maths Complete Batch', 'Maths', '10', 1499, 2999, 4.8, Color(0xFF1E40AF), Icons.calculate),
  Course('Class 10 Science Master Course', 'Science', '10', 1499, 2999, 4.7, Color(0xFF0F766E), Icons.science),
  Course('Class 12 Physics Boards Batch', 'Physics', '12', 1999, 3999, 4.9, Color(0xFF6D28D9), Icons.bolt),
  Course('Class 12 Chemistry Rankers', 'Chemistry', '12', 1999, 3999, 4.8, Color(0xFFB45309), Icons.biotech),
  Course('Class 12 Accountancy Crash Course', 'Commerce', '12', 1299, 2599, 4.6, Color(0xFF9F1239), Icons.account_balance),
  Course('Class 9 Foundation: Maths + Science', 'Foundation', '9', 999, 1999, 4.7, Color(0xFF047857), Icons.school),
  Course('Class 11 Biology NEET Base', 'Biology', '11', 1799, 3599, 4.8, Color(0xFF15803D), Icons.eco),
  Course('Class 10 SST Quick Revision', 'Social Science', '10', 799, 1599, 4.5, Color(0xFF7C2D12), Icons.public),
];

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<String>(
        valueListenable: lang,
        builder: (_, __, ___) => MaterialApp(
          title: 'CBSE RANKERS',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: navy, primary: navy, secondary: gold),
            scaffoldBackgroundColor: paper,
            fontFamily: 'Roboto',
          ),
          home: const Splash(),
        ),
      );
}

class Logo extends StatelessWidget {
  final double size;
  const Logo({super.key, this.size = 96});
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(size * .28),
          border: Border.all(color: gold, width: size * .04),
        ),
        child: Stack(alignment: Alignment.center, children: [
          Icon(Icons.menu_book_rounded, size: size * .56, color: navy),
          Positioned(top: size * .10, child: Icon(Icons.workspace_premium, size: size * .30, color: gold)),
        ]),
      );
}

void go(BuildContext c, Widget w) => Navigator.of(c).pushReplacement(MaterialPageRoute(builder: (_) => w));

class Splash extends StatefulWidget {
  const Splash({super.key});
  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 2400), () {
      if (mounted) go(context, const Onboarding());
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [navy, deep])),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Logo(size: 120),
            const SizedBox(height: 28),
            const Text('CBSE RANKERS',
                style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: 2)),
            const SizedBox(height: 10),
            Text(t('tag'), style: const TextStyle(color: gold, fontSize: 13, letterSpacing: 1.4)),
          ]),
        ),
      );
}

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});
  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final pc = PageController();
  int i = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      ['onb1', 'onb1d', Icons.play_circle_fill],
      ['onb2', 'onb2d', Icons.emoji_events],
      ['onb3', 'onb3d', Icons.phone_android],
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Align(
            alignment: Alignment.centerRight,
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              TextButton(onPressed: () => lang.value = lang.value == 'en' ? 'hi' : 'en', child: Text(lang.value == 'en' ? 'हिंदी' : 'English')),
              TextButton(onPressed: () => go(context, const Login()), child: Text(t('skip'))),
            ]),
          ),
          Expanded(
            child: PageView(
              controller: pc,
              onPageChanged: (v) => setState(() => i = v),
              children: [
                for (final p in pages)
                  Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Container(
                        width: 180, height: 180,
                        decoration: BoxDecoration(color: navy, shape: BoxShape.circle, border: Border.all(color: gold, width: 5)),
                        child: Icon(p[2] as IconData, size: 90, color: Colors.white),
                      ),
                      const SizedBox(height: 36),
                      Text(t(p[0] as String), textAlign: TextAlign.center, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: navy)),
                      const SizedBox(height: 12),
                      Text(t(p[1] as String), textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black54)),
                    ]),
                  ),
              ],
            ),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            for (var k = 0; k < 3; k++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.all(4),
                width: i == k ? 24 : 8, height: 8,
                decoration: BoxDecoration(color: i == k ? gold : Colors.black12, borderRadius: BorderRadius.circular(4)),
              ),
          ]),
          Padding(
            padding: const EdgeInsets.all(24),
            child: SizedBox(
              width: double.infinity, height: 52,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: navy),
                onPressed: () => i == 2 ? go(context, const Login()) : pc.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut),
                child: Text(i == 2 ? t('start') : t('next')),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class Login extends StatefulWidget {
  const Login({super.key});
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final phone = TextEditingController(), otp = TextEditingController();
  bool sent = false;
  void msg(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: ListView(padding: const EdgeInsets.all(28), children: [
            const SizedBox(height: 24),
            const Center(child: Logo(size: 84)),
            const SizedBox(height: 24),
            const Center(child: Text('CBSE RANKERS', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: navy, letterSpacing: 1.5))),
            const SizedBox(height: 40),
            TextField(
              controller: phone, keyboardType: TextInputType.phone, maxLength: 10, enabled: !sent,
              decoration: InputDecoration(labelText: t('phone'), prefixText: '+91  ', border: const OutlineInputBorder(), counterText: ''),
            ),
            if (sent) ...[
              const SizedBox(height: 16),
              TextField(
                controller: otp, keyboardType: TextInputType.number, maxLength: 6,
                decoration: InputDecoration(labelText: t('enterOtp'), border: const OutlineInputBorder(), counterText: ''),
              ),
            ],
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: navy),
                onPressed: () {
                  if (!sent) {
                    if (phone.text.length != 10) return msg(t('badPhone'));
                    setState(() => sent = true);
                  } else if (otp.text == '123456') {
                    go(context, const ProfileSetup());
                  } else {
                    msg(t('wrongOtp'));
                  }
                },
                child: Text(sent ? t('verify') : t('otp')),
              ),
            ),
          ]),
        ),
      );
}

class ProfileSetup extends StatefulWidget {
  const ProfileSetup({super.key});
  @override
  State<ProfileSetup> createState() => _ProfileSetupState();
}

class _ProfileSetupState extends State<ProfileSetup> {
  final name = TextEditingController();
  String cls = '10', stream = 'Science';
  @override
  Widget build(BuildContext context) {
    final senior = cls == '11' || cls == '12';
    Widget chips(List<String> items, String sel, void Function(String) on) => Wrap(
          spacing: 8, runSpacing: 8,
          children: [for (final c in items) ChoiceChip(label: Text(c), selected: sel == c, selectedColor: gold, onSelected: (_) => setState(() => on(c)))],
        );
    return Scaffold(
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.all(28), children: [
          TextField(controller: name, decoration: InputDecoration(labelText: t('name'), border: const OutlineInputBorder())),
          const SizedBox(height: 28),
          Text(t('cls'), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          const SizedBox(height: 10),
          chips(['6', '7', '8', '9', '10', '11', '12'], cls, (v) => cls = v),
          if (senior) ...[
            const SizedBox(height: 28),
            Text(t('stream'), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
            const SizedBox(height: 10),
            chips(['Science', 'Commerce', 'Arts'], stream, (v) => stream = v),
          ],
          const SizedBox(height: 40),
          SizedBox(
            height: 52,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: navy),
              onPressed: () {
                profile['name'] = name.text.trim().isEmpty ? 'Student' : name.text.trim();
                profile['cls'] = cls;
                profile['stream'] = senior ? stream : '';
                go(context, const Shell());
              },
              child: Text(t('save')),
            ),
          ),
        ]),
      ),
    );
  }
}

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int tab = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [const HomeTab(), const MyCourses(), const Journey(), const ProfileTab()];
    return Scaffold(
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        indicatorColor: gold,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), label: t('home')),
          NavigationDestination(icon: const Icon(Icons.video_library_outlined), label: t('my')),
          NavigationDestination(icon: const Icon(Icons.trending_up), label: t('learn')),
          NavigationDestination(icon: const Icon(Icons.person_outline), label: t('prof')),
        ],
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final Course c;
  const CourseCard(this.c, {super.key});
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${t('enroll')}: ${c.title}'))),
        child: Container(
          width: 210,
          margin: const EdgeInsets.only(right: 14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 10, offset: Offset(0, 3))]),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              height: 96,
              decoration: BoxDecoration(color: c.color, borderRadius: const BorderRadius.vertical(top: Radius.circular(16))),
              child: Center(child: Icon(c.icon, color: Colors.white, size: 46)),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(c.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, height: 1.25)),
                const SizedBox(height: 8),
                Row(children: [
                  const Icon(Icons.star_rounded, color: gold, size: 18),
                  Text(' ${c.rating}', style: const TextStyle(fontSize: 13)),
                ]),
                const SizedBox(height: 6),
                Row(children: [
                  Text('₹${c.price}', style: const TextStyle(fontWeight: FontWeight.w800, color: navy, fontSize: 17)),
                  const SizedBox(width: 8),
                  Text('₹${c.mrp}', style: const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.black45, fontSize: 13)),
                ]),
              ]),
            ),
          ]),
        ),
      );
}

Widget section(String title, List<Course> list) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.fromLTRB(20, 24, 20, 12), child: Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: navy))),
      SizedBox(height: 232, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 20), children: [for (final c in list) CourseCard(c)])),
    ]);

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});
  @override
  Widget build(BuildContext context) {
    final mine = courses.where((c) => c.cls == profile['cls']).toList();
    final rec = mine.isEmpty ? courses : mine;
    const cats = [['Maths', Icons.calculate], ['Science', Icons.science], ['English', Icons.translate], ['SST', Icons.public], ['Commerce', Icons.account_balance], ['Tests', Icons.quiz]];
    return ListView(children: [
      Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        decoration: const BoxDecoration(color: navy, borderRadius: BorderRadius.vertical(bottom: Radius.circular(28))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Logo(size: 40),
            const SizedBox(width: 12),
            Expanded(child: Text('${t('hello')}, ${profile['name']}', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700))),
            Text('Class ${profile['cls']}', style: const TextStyle(color: gold, fontWeight: FontWeight.w700)),
          ]),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: Row(children: [const Icon(Icons.search, color: Colors.black45), const SizedBox(width: 10), Text(t('search'), style: const TextStyle(color: Colors.black45))]),
          ),
        ]),
      ),
      Container(
        margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: gold, borderRadius: BorderRadius.circular(18)),
        child: Row(children: [
          Expanded(child: Text(t('offer'), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: deep, height: 1.3))),
          const Icon(Icons.local_offer, size: 40, color: deep),
        ]),
      ),
      Padding(padding: const EdgeInsets.fromLTRB(20, 24, 20, 12), child: Text(t('cat'), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: navy))),
      SizedBox(
        height: 88,
        child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 20), children: [
          for (final c in cats)
            Container(
              width: 76, margin: const EdgeInsets.only(right: 12),
              child: Column(children: [
                CircleAvatar(radius: 28, backgroundColor: Colors.white, child: Icon(c[1] as IconData, color: navy)),
                const SizedBox(height: 6),
                Text(c[0] as String, style: const TextStyle(fontSize: 12)),
              ]),
            ),
        ]),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(t('cont'), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: navy)),
          const SizedBox(height: 12),
          const ContinueTile(),
        ]),
      ),
      section(t('featured'), courses.take(4).toList()),
      section(t('popular'), courses.reversed.take(4).toList()),
      section(t('recent'), courses.skip(3).toList()),
      section(t('rec'), rec),
      const SizedBox(height: 24),
    ]);
  }
}

class ContinueTile extends StatelessWidget {
  const ContinueTile({super.key});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: Row(children: [
          const CircleAvatar(radius: 26, backgroundColor: navy, child: Icon(Icons.play_arrow, color: Colors.white)),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Quadratic Equations: Lecture 4', style: TextStyle(fontWeight: FontWeight.w700)),
              SizedBox(height: 4),
              Text('Class 10 Maths · 18 min left', style: TextStyle(fontSize: 12, color: Colors.black54)),
              SizedBox(height: 8),
              LinearProgressIndicator(value: .62, color: gold, backgroundColor: Colors.black12),
            ]),
          ),
        ]),
      );
}

class MyCourses extends StatelessWidget {
  const MyCourses({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
        Text(t('my'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: navy)),
        const SizedBox(height: 16),
        for (final c in courses.take(2))
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Row(children: [
              CircleAvatar(backgroundColor: c.color, child: Icon(c.icon, color: Colors.white)),
              const SizedBox(width: 12),
              Expanded(child: Text(c.title, style: const TextStyle(fontWeight: FontWeight.w700))),
            ]),
          ),
      ]);
}

class Journey extends StatelessWidget {
  const Journey({super.key});
  @override
  Widget build(BuildContext context) {
    const stats = [['42', 'Lectures watched'], ['12', 'Tests taken'], ['78%', 'Average score'], ['7', 'Day streak']];
    return ListView(padding: const EdgeInsets.all(20), children: [
      Text(t('journey'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: navy)),
      const SizedBox(height: 16),
      GridView.count(
        crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.5,
        children: [
          for (final s in stats)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s[0], style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: navy)),
                Text(s[1], style: const TextStyle(color: Colors.black54)),
              ]),
            ),
        ],
      ),
      const SizedBox(height: 20),
      const ContinueTile(),
    ]);
  }
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
        Center(child: CircleAvatar(radius: 42, backgroundColor: navy, child: Text(profile['name']![0].toUpperCase(), style: const TextStyle(fontSize: 34, color: Colors.white)))),
        const SizedBox(height: 12),
        Center(child: Text(profile['name']!, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: navy))),
        Center(child: Text('Class ${profile['cls']} ${profile['stream']}'.trim(), style: const TextStyle(color: Colors.black54))),
        const SizedBox(height: 24),
        ListTile(
          tileColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          leading: const Icon(Icons.language), title: Text(t('lang')),
          trailing: SegmentedButton<String>(
            segments: const [ButtonSegment(value: 'en', label: Text('EN')), ButtonSegment(value: 'hi', label: Text('हिं'))],
            selected: {lang.value},
            onSelectionChanged: (v) => lang.value = v.first,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t('contact'), style: const TextStyle(fontWeight: FontWeight.w800, color: navy)),
            const SizedBox(height: 10),
            const Row(children: [Icon(Icons.call, size: 18), SizedBox(width: 10), Text('9310911954')]),
            const SizedBox(height: 6),
            const Row(children: [Icon(Icons.mail_outline, size: 18), SizedBox(width: 10), Text('cbserankers3@gmail.com')]),
            const SizedBox(height: 6),
            const Row(children: [Icon(Icons.camera_alt_outlined, size: 18), SizedBox(width: 10), Text('@cbserankers2026')]),
          ]),
        ),
      ]);
}
