import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const GabutinApp());

const bg = Color(0xFF090B16);
const panel = Color(0xFF171C31);
const purple = Color(0xFF9367FF);
const cyan = Color(0xFF24D7E8);

class GabutinApp extends StatelessWidget {
  const GabutinApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'GABUTIN',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(seedColor: purple, brightness: Brightness.dark),
      useMaterial3: true,
    ),
    home: const HomePage(),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int completed = 0;
  final modes = const [
    ['Random Activity', 'Cari kegiatan seru', Icons.casino_rounded, cyan],
    ['Mini Games', 'Uji keberuntunganmu', Icons.sports_esports_rounded, purple],
    ['Mini Quiz', 'Tes pengetahuan', Icons.quiz_rounded, Color(0xFFFFB84D)],
    ['Truth or Dare', 'Jujur atau tantangan?', Icons.bolt_rounded, Color(0xFFFF5D8F)],
    ['Random Joke', 'Butuh ketawa?', Icons.sentiment_very_satisfied_rounded, Color(0xFF7EE787)],
    ['Daily Challenge', 'Misi hari ini', Icons.flag_rounded, Color(0xFFFF8A4C)],
    ['Mood Picker', 'Pilih mood kamu', Icons.mood_rounded, Color(0xFF60A5FA)],
  ];

  void open(String name) {
    switch (name) {
      case 'Random Activity': randomActivity(context); break;
      case 'Mini Games': Navigator.push(context, MaterialPageRoute(builder: (_) => const GuessPage())); break;
      case 'Mini Quiz': Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizPage())); break;
      case 'Truth or Dare': truthDare(context); break;
      case 'Random Joke': randomJoke(context); break;
      case 'Daily Challenge': dailyChallenge(context, () => setState(() => completed++)); break;
      case 'Mood Picker': moodPicker(context); break;
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: ListView(padding: const EdgeInsets.fromLTRB(20, 18, 20, 28), children: [
      Row(children: [
        Container(width: 46, height: 46,
          decoration: BoxDecoration(gradient: const LinearGradient(colors: [purple, cyan]), borderRadius: BorderRadius.circular(15)),
          child: const Icon(Icons.bolt_rounded, size: 29)),
        const SizedBox(width: 12),
        const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('GABUTIN', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: 2)),
          Text('YOUR CURE FOR BOREDOM', style: TextStyle(fontSize: 9, color: Colors.white54, letterSpacing: 1.5)),
        ]),
        const Spacer(),
        IconButton(onPressed: () => showAboutDialog(context: context, applicationName: 'GABUTIN',
          applicationVersion: '1.0.0', children: const [Text('Teman anti-bosan untuk mengisi waktu luang!')]),
          icon: const Icon(Icons.info_outline)),
      ]),
      const SizedBox(height: 27),
      Container(padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(25),
          gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [Color(0xFF30245D), Color(0xFF123746), Color(0xFF171A32)]),
          border: Border.all(color: Colors.white12)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('LAGI GABUT? 🤔', style: TextStyle(color: cyan, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
          const SizedBox(height: 10),
          const Text('Waktunya ubah\nbosan jadi seru.', style: TextStyle(fontSize: 28, height: 1.12, fontWeight: FontWeight.w900)),
          const SizedBox(height: 9),
          const Text('Pilih mode dan mulai keseruannya.', style: TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 17),
          Row(children: [const Icon(Icons.emoji_events, color: Color(0xFFFFC857), size: 19),
            const SizedBox(width: 7), Text('$completed aktivitas selesai', style: const TextStyle(fontSize: 12, color: Colors.white70))]),
        ])),
      const SizedBox(height: 27),
      const Row(children: [Text('PILIH MODE', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900, letterSpacing: 1.7)),
        Spacer(), Text('7 FITUR', style: TextStyle(fontSize: 10, color: Colors.white38))]),
      const SizedBox(height: 14),
      GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: modes.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.2),
        itemBuilder: (context, i) {
          final m = modes[i]; final color = m[3] as Color;
          return Material(color: panel, borderRadius: BorderRadius.circular(20),
            child: InkWell(borderRadius: BorderRadius.circular(20), onTap: () => open(m[0] as String),
              child: Container(padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withValues(alpha: .22)),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Container(width: 40, height: 40, decoration: BoxDecoration(color: color.withValues(alpha: .15), borderRadius: BorderRadius.circular(12)),
                    child: Icon(m[2] as IconData, color: color)),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(m[0] as String, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(m[1] as String, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: Colors.white54)),
                  ]),
                ]))));
        }),
      const SizedBox(height: 22),
      const Center(child: Text('MADE TO BEAT BOREDOM • GABUTIN v1.0', style: TextStyle(color: Colors.white30, fontSize: 9, letterSpacing: 1.2))),
    ])),
  );
}

void randomActivity(BuildContext context) {
  const items = ['Dengerin 3 lagu favoritmu 🎧', 'Jalan kaki 10 menit 🚶', 'Rapikan meja belajar 🧹', 'Gambar sesuatu selama 5 menit 🎨', 'Bikin camilan sederhana 🍞', 'Hubungi teman lama 📱', 'Belajar satu hal baru 💡', 'Stretching sebentar 🧘', 'Main game satu ronde 🎮', 'Tulis 3 hal yang kamu syukuri ✨'];
  String result = 'Tekan tombol untuk menemukan aktivitas!';
  showDialog(context: context, builder: (ctx) => StatefulBuilder(builder: (ctx, set) => AlertDialog(
    backgroundColor: panel, title: const Text('🎲 Random Activity'), content: Text(result, style: const TextStyle(fontSize: 17)),
    actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Tutup')),
      FilledButton.icon(onPressed: () => set(() => result = items[Random().nextInt(items.length)]), icon: const Icon(Icons.shuffle), label: const Text('Acak lagi'))])));
}

void randomJoke(BuildContext context) {
  const items = ['Kenapa komputer suka kedinginan? Karena kebanyakan Windows. 🥶', 'Kenapa programmer susah move on? Masih ada bug di masa lalu.', 'Kenapa Wi-Fi suka putus? Mungkin dia butuh ruang. 📶', 'Ikan apa yang nggak bisa berenang? Ikan di dalam gambar. 🐟', 'Apa yang lebih ringan dari kapas? Janji manis pas PDKT. 😭'];
  String joke = items[Random().nextInt(items.length)];
  showDialog(context: context, builder: (ctx) => StatefulBuilder(builder: (ctx, set) => AlertDialog(
    backgroundColor: panel, title: const Text('😂 Random Joke'), content: Text(joke, style: const TextStyle(fontSize: 17)),
    actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Tutup')),
      FilledButton(onPressed: () => set(() => joke = items[Random().nextInt(items.length)]), child: const Text('Lelucon lain'))])));
}

void truthDare(BuildContext context) {
  const truth = ['Apa hal paling memalukan yang pernah kamu alami?', 'Siapa orang terakhir yang kamu stalk?', 'Apa kebiasaan aneh yang jarang orang tahu?', 'Pernah pura-pura sibuk agar tidak diajak pergi?', 'Apa cita-cita masa kecilmu?'];
  const dare = ['Nyanyikan reff lagu yang kamu ingat.', 'Bicara dengan aksen lucu selama 1 menit.', 'Lakukan 10 jumping jack.', 'Kirim emoji random ke teman dekatmu.', 'Tirukan suara karakter kartun.'];
  String prompt = 'Pilih Truth atau Dare!';
  showDialog(context: context, builder: (ctx) => StatefulBuilder(builder: (ctx, set) => AlertDialog(
    backgroundColor: panel, title: const Text('⚡ Truth or Dare'), content: Text(prompt, style: const TextStyle(fontSize: 16)),
    actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Selesai')),
      OutlinedButton(onPressed: () => set(() => prompt = 'TRUTH: ' + truth[Random().nextInt(truth.length)]), child: const Text('Truth')),
      FilledButton(onPressed: () => set(() => prompt = 'DARE: ' + dare[Random().nextInt(dare.length)]), child: const Text('Dare'))])));
}

void dailyChallenge(BuildContext context, VoidCallback onDone) {
  const tasks = ['Minum air putih yang cukup 💧', 'Pelajari satu shortcut keyboard ⌨️', 'Bereskan satu sudut kamar 🧹', 'Baca 5 halaman buku 📖', 'Sapa seseorang lebih dulu 👋', 'Jauhkan HP selama 20 menit 🌿', 'Tulis target kecil untuk besok 🎯'];
  final task = tasks[DateTime.now().difference(DateTime(2025, 1, 1)).inDays % tasks.length]; bool done = false;
  showDialog(context: context, builder: (ctx) => StatefulBuilder(builder: (ctx, set) => AlertDialog(
    backgroundColor: panel, title: const Text('🏆 Daily Challenge'),
    content: Column(mainAxisSize: MainAxisSize.min, children: [
      const Text('MISI HARI INI', style: TextStyle(color: cyan, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
      const SizedBox(height: 14), Text(task, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18)),
      const SizedBox(height: 12), Text(done ? 'Mantap! Misi selesai 🎉' : 'Selesaikan tantangan hari ini.', style: const TextStyle(color: Colors.white60)),
    ]),
    actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Tutup')),
      FilledButton(onPressed: done ? null : () { set(() => done = true); onDone(); }, child: Text(done ? 'Selesai' : 'Tandai selesai'))])));
}

void moodPicker(BuildContext context) {
  const moods = [['😎', 'On fire!', 'Energi kamu lagi penuh.'], ['😴', 'Ngantuk', 'Istirahat sebentar juga produktif.'], ['😵‍💫', 'Bingung', 'Ambil napas, mulai dari hal kecil.'], ['🥳', 'Happy', 'Sebarkan energi positif!'], ['😤', 'Kesal', 'Jeda sebentar dan tenangkan pikiran.'], ['🥱', 'Bosan', 'Saatnya coba hal baru!']];
  showDialog(context: context, builder: (ctx) => AlertDialog(backgroundColor: panel, title: const Text('🌈 Mood Picker'),
    content: Wrap(spacing: 9, runSpacing: 9, children: moods.map((m) => InkWell(borderRadius: BorderRadius.circular(13),
      onTap: () { Navigator.pop(ctx); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m[0] + ' ' + m[1] + ' — ' + m[2]))); },
      child: Container(width: 88, padding: const EdgeInsets.symmetric(vertical: 13), decoration: BoxDecoration(color: const Color(0xFF252B46), borderRadius: BorderRadius.circular(13)),
        child: Column(children: [Text(m[0], style: const TextStyle(fontSize: 27)), const SizedBox(height: 5), Text(m[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold))])))).toList())));
}

class GuessPage extends StatefulWidget { const GuessPage({super.key}); @override State<GuessPage> createState() => _GuessPageState(); }
class _GuessPageState extends State<GuessPage> {
  final rng = Random(); final input = TextEditingController(); late int target; int tries = 0; bool won = false;
  String message = 'Aku sudah memilih angka 1–20. Tebak yuk!';
  @override void initState() { super.initState(); target = rng.nextInt(20) + 1; }
  void reset() { setState(() { target = rng.nextInt(20) + 1; tries = 0; won = false; message = 'Angka baru sudah dipilih!'; input.clear(); }); }
  void guess() {
    final n = int.tryParse(input.text.trim());
    if (n == null || n < 1 || n > 20) { setState(() => message = 'Masukkan angka 1 sampai 20.'); return; }
    setState(() { tries++; if (n == target) { won = true; message = '🎉 Benar! Kamu berhasil dalam $tries percobaan.'; }
      else if (n < target) { message = 'Terlalu kecil! Coba angka lebih besar.'; } else { message = 'Terlalu besar! Coba angka lebih kecil.'; } });
  }
  @override void dispose() { input.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Mini Games')),
    body: Padding(padding: const EdgeInsets.all(22), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SizedBox(height: 30), const Icon(Icons.casino, color: purple, size: 68), const SizedBox(height: 18),
      const Text('TEBAK ANGKA', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
      const SizedBox(height: 8), const Text('Tebak angka rahasia dari 1 sampai 20.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white60)),
      const SizedBox(height: 28), TextField(controller: input, keyboardType: TextInputType.number, textAlign: TextAlign.center,
        decoration: InputDecoration(hintText: 'Masukkan angka', filled: true, fillColor: panel, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none)),
        onSubmitted: (_) { if (!won) guess(); }),
      const SizedBox(height: 13), FilledButton(onPressed: won ? null : guess, child: const Text('TEBAK SEKARANG')),
      const SizedBox(height: 20), Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(15)), child: Text(message, textAlign: TextAlign.center)),
      const SizedBox(height: 9), Text('Percobaan: $tries', textAlign: TextAlign.center, style: const TextStyle(color: Colors.white54)),
      const Spacer(), OutlinedButton.icon(onPressed: reset, icon: const Icon(Icons.refresh), label: const Text('Main lagi')),
    ])));
}

class Question { final String text; final List<String> options; final int answer; const Question(this.text, this.options, this.answer); }
const questions = [
  Question('Planet terbesar di tata surya?', ['Bumi', 'Jupiter', 'Mars', 'Venus'], 1),
  Question('Bahasa pemrograman Flutter?', ['Kotlin', 'Swift', 'Dart', 'Python'], 2),
  Question('Hasil 9 × 7?', ['56', '63', '72', '69'], 1),
  Question('Ibu kota Jepang?', ['Seoul', 'Beijing', 'Bangkok', 'Tokyo'], 3),
  Question('HTML adalah singkatan dari…', ['HyperText Markup Language', 'HighText Machine Language', 'HyperTool Multi Language', 'Home Tool Markup Language'], 0),
];

class QuizPage extends StatefulWidget { const QuizPage({super.key}); @override State<QuizPage> createState() => _QuizPageState(); }
class _QuizPageState extends State<QuizPage> {
  int index = 0, score = 0; int? selected; bool finished = false;
  void choose(int n) { if (selected != null) return; setState(() { selected = n; if (n == questions[index].answer) score++; }); }
  void next() { setState(() { if (index == questions.length - 1) { finished = true; } else { index++; selected = null; } }); }
  void restart() { setState(() { index = 0; score = 0; selected = null; finished = false; }); }
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Mini Quiz')),
    body: Padding(padding: const EdgeInsets.all(22), child: finished
      ? Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.emoji_events, color: Color(0xFFFFC857), size: 78), const SizedBox(height: 16),
          const Text('QUIZ SELESAI!', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8), Text('Skor kamu: ' + score.toString() + ' / ' + questions.length.toString(), style: const TextStyle(fontSize: 19, color: cyan)),
          const SizedBox(height: 22), FilledButton.icon(onPressed: restart, icon: const Icon(Icons.replay), label: const Text('Ulangi quiz')),
        ]))
      : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const SizedBox(height: 12),
          Text('PERTANYAAN ' + (index + 1).toString() + ' DARI ' + questions.length.toString(), style: const TextStyle(color: cyan, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10), LinearProgressIndicator(value: (index + 1) / questions.length, color: purple, backgroundColor: panel),
          const SizedBox(height: 30), Text(questions[index].text, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)), const SizedBox(height: 22),
          ...List.generate(4, (i) {
            final correct = questions[index].answer == i; final chosen = selected == i; Color? fill;
            if (selected != null && correct) fill = const Color(0xFF176B4A); else if (chosen) fill = const Color(0xFF8A3048);
            return Padding(padding: const EdgeInsets.only(bottom: 10), child: OutlinedButton(
              style: OutlinedButton.styleFrom(backgroundColor: fill, alignment: Alignment.centerLeft, padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 17),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13))),
              onPressed: () => choose(i), child: Text(String.fromCharCode(65 + i) + '.  ' + questions[index].options[i])));
          }),
          const Spacer(),
          if (selected != null) ...[
            Text(selected == questions[index].answer ? 'Benar! Mantap 🎉' : 'Belum tepat. Tetap semangat!', textAlign: TextAlign.center, style: const TextStyle(color: cyan)),
            const SizedBox(height: 12), FilledButton(onPressed: next, child: Text(index == questions.length - 1 ? 'Lihat hasil' : 'Berikutnya')),
          ],
        ])));
}
