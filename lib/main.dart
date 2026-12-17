import 'package:flutter/material.dart';
import 'data/talenti_data.dart';

void main() {
  runApp(const TalentiApp());
}

class TalentiApp extends StatefulWidget {
  const TalentiApp({super.key});

  @override
  State<TalentiApp> createState() => _TalentiAppState();
}

class _TalentiAppState extends State<TalentiApp> {
  bool _isKirundi = false;
  bool _entered = false;
  String _mode = 'Apprenant'; // Apprenant ou Formateur
  final List<LearnerPassport> _learners = List.from(initialLearnersList);
  final Set<String> _selectedInterests = {'Informatique', 'Menuiserie'};
  final Set<int> _doneLessons = {1};

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TALENTI BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4527A0),
          primary: const Color(0xFF4527A0),
          secondary: const Color(0xFFFF8F00),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F4FB),
      ),
      home: !_entered
          ? TalentiWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: (mode) {
                setState(() {
                  _mode = mode;
                  _entered = true;
                });
              },
            )
          : TalentiMainShell(
              isKirundi: _isKirundi,
              mode: _mode,
              learners: _learners,
              selectedInterests: _selectedInterests,
              doneLessons: _doneLessons,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onToggleInterest: (id) {
                setState(() {
                  if (_selectedInterests.contains(id)) {
                    _selectedInterests.remove(id);
                  } else {
                    _selectedInterests.add(id);
                  }
                });
              },
              onToggleLesson: (num) {
                setState(() {
                  if (_doneLessons.contains(num)) {
                    _doneLessons.remove(num);
                  } else {
                    _doneLessons.add(num);
                  }
                });
              },
              onAddLearner: (l) => setState(() => _learners.insert(0, l)),
              onLogout: () => setState(() => _entered = false),
            ),
    );
  }
}

class TalentiWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<String> onEnter;

  const TalentiWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF311B92), Color(0xFF5E35B1)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.auto_awesome, color: Colors.amberAccent, size: 34),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'TALENTI BURUNDI',
                          style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? '« Buri mwana afise ingabirano. Buri ngabirano ikwiye kazoza. »'
                        : '« Chaque enfant a un talent. Chaque talent mérite un avenir. »',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 14.5, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Ishure ry’ubuhinga bwa none rigendanwa, ata interineti.'
                        : 'École numérique mobile hors-ligne pour apprendre et découvrir ses talents.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text(
              rn ? '1. Hitamwo ururimi' : '1. Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4527A0),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.tablet_android),
                label: Text(
                  rn ? 'Tangura kwiga (Apprenant)' : 'Commencer (Espace Apprenant)',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: () => onEnter('Apprenant'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 50,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF4527A0),
                  side: const BorderSide(color: Color(0xFF4527A0), width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.admin_panel_settings_outlined),
                label: Text(
                  rn ? 'Injira nk’umwigisha' : 'Connexion professionnelle (Formateur)',
                  style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600),
                ),
                onPressed: () => onEnter('Formateur'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TalentiMainShell extends StatefulWidget {
  final bool isKirundi;
  final String mode;
  final List<LearnerPassport> learners;
  final Set<String> selectedInterests;
  final Set<int> doneLessons;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<String> onToggleInterest;
  final ValueChanged<int> onToggleLesson;
  final ValueChanged<LearnerPassport> onAddLearner;
  final VoidCallback onLogout;

  const TalentiMainShell({
    super.key,
    required this.isKirundi,
    required this.mode,
    required this.learners,
    required this.selectedInterests,
    required this.doneLessons,
    required this.onLanguageChanged,
    required this.onToggleInterest,
    required this.onToggleLesson,
    required this.onAddLearner,
    required this.onLogout,
  });

  @override
  State<TalentiMainShell> createState() => _TalentiMainShellState();
}

class _TalentiMainShellState extends State<TalentiMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      LibraryScreen(
        isKirundi: rn,
        doneLessons: widget.doneLessons,
        onToggleLesson: widget.onToggleLesson,
      ),
      TalentsScreen(
        isKirundi: rn,
        selectedInterests: widget.selectedInterests,
        onToggleInterest: widget.onToggleInterest,
      ),
      PassportScreen(
        isKirundi: rn,
        doneLessons: widget.doneLessons,
        selectedInterests: widget.selectedInterests,
      ),
      TrainerDashboardScreen(
        isKirundi: rn,
        learners: widget.learners,
        onAddLearner: widget.onAddLearner,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF4527A0),
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('TALENTI BURUNDI', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text(
              '${rn ? "Uruhara" : "Mode"} : ${widget.mode} · ${rn ? "Ata interineti" : "Hors-ligne"}',
              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: widget.onLogout),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF4527A0), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: rn ? 'Kwiga' : 'Cours',
          ),
          NavigationDestination(
            icon: const Icon(Icons.star_outline),
            selectedIcon: const Icon(Icons.star),
            label: rn ? 'Imyuga' : 'Talents',
          ),
          NavigationDestination(
            icon: const Icon(Icons.badge_outlined),
            selectedIcon: const Icon(Icons.badge),
            label: rn ? 'Passeport' : 'Progrès',
          ),
          NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            selectedIcon: const Icon(Icons.dashboard),
            label: rn ? 'Umwigisha' : 'Formateur',
          ),
        ],
      ),
    );
  }
}

class LibraryScreen extends StatelessWidget {
  final bool isKirundi;
  final Set<int> doneLessons;
  final ValueChanged<int> onToggleLesson;

  const LibraryScreen({
    super.key,
    required this.isKirundi,
    required this.doneLessons,
    required this.onToggleLesson,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    final progress = doneLessons.length / talentiLessonsList.length;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFEDE7F6),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rn ? 'Ububiko bw’inyigisho (Ata interineti)' : 'Bibliothèque éducative hors-ligne',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF311B92)),
                ),
                const SizedBox(height: 6),
                Text('${(progress * 100).round()} % — ${doneLessons.length} / ${talentiLessonsList.length}'),
                const SizedBox(height: 8),
                LinearProgressIndicator(value: progress, minHeight: 9, borderRadius: BorderRadius.circular(6)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...talentiLessonsList.map((lesson) {
          final isDone = doneLessons.contains(lesson.number);
          final steps = rn ? lesson.stepsRn : lesson.stepsFr;
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: isDone ? const Color(0xFF4527A0) : Colors.grey.shade300,
                child: isDone
                    ? const Icon(Icons.check, color: Colors.white, size: 18)
                    : Text('${lesson.number}', style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
              ),
              title: Text(rn ? lesson.titleRn : lesson.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
              subtitle: Text('${rn ? lesson.categoryRn : lesson.categoryFr} · ⏱ ${lesson.duration}', style: const TextStyle(fontSize: 12)),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...steps.map((s) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $s', style: const TextStyle(fontSize: 13.5)),
                          )),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDone ? Colors.grey : const Color(0xFF4527A0),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () => onToggleLesson(lesson.number),
                        child: Text(isDone ? (rn ? 'Vyarangiye ✓' : 'Terminé ✓') : (rn ? 'Heza iki cigwa' : 'Marquer comme terminé')),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class TalentsScreen extends StatelessWidget {
  final bool isKirundi;
  final Set<String> selectedInterests;
  final ValueChanged<String> onToggleInterest;

  const TalentsScreen({
    super.key,
    required this.isKirundi,
    required this.selectedInterests,
    required this.onToggleInterest,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'Hitamwo imyuga ikunezera' : 'Découvrir mes talents et mes intérêts',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF311B92)),
        ),
        const SizedBox(height: 6),
        Text(
          rn
              ? 'Shobora guhitamwo myinshi. Umuzinga wawe ntubujijwe guhinduka.'
              : 'Sélectionne librement les métiers qui t’intéressent (aucun choix n’est définitif).',
          style: const TextStyle(fontSize: 12.5, color: Colors.black54),
        ),
        const SizedBox(height: 12),
        ...talentJobsList.map((job) {
          final isSelected = selectedInterests.contains(job.titleFr);
          return Card(
            color: isSelected ? const Color(0xFFEDE7F6) : Colors.white,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: Text(job.icon, style: const TextStyle(fontSize: 26)),
              title: Text(rn ? job.titleRn : job.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              subtitle: Text('${rn ? job.descriptionRn : job.descriptionFr}\n🛠 ${rn ? job.toolsRn : job.toolsFr}', style: const TextStyle(fontSize: 12.5)),
              isThreeLine: true,
              trailing: Icon(
                isSelected ? Icons.favorite : Icons.favorite_border,
                color: isSelected ? const Color(0xFFFF8F00) : Colors.grey,
              ),
              onTap: () => onToggleInterest(job.titleFr),
            ),
          );
        }),
      ],
    );
  }
}

class PassportScreen extends StatelessWidget {
  final bool isKirundi;
  final Set<int> doneLessons;
  final Set<String> selectedInterests;

  const PassportScreen({
    super.key,
    required this.isKirundi,
    required this.doneLessons,
    required this.selectedInterests,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF4527A0),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rn ? 'Passeport y’ubumenyi (TL-0001)' : 'Mon Passeport numérique de compétences',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 6),
              Text(
                rn ? 'Kode y’ibanga : TL-0001' : 'Code apprenant confidentiel : TL-0001',
                style: const TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: ListTile(
            leading: const Icon(Icons.check_circle, color: Color(0xFF2E7D32)),
            title: Text(rn ? 'Ivyigwa vyaheze' : 'Cours terminés', style: const TextStyle(fontWeight: FontWeight.bold)),
            trailing: Text('${doneLessons.length} / ${talentiLessonsList.length}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.star, color: Color(0xFFFF8F00)),
            title: Text(rn ? 'Imyuga nshaka' : 'Métiers sélectionnés', style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(selectedInterests.isEmpty ? (rn ? 'Nta n’umwe' : 'Aucun pour l’instant') : selectedInterests.join(', ')),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          color: const Color(0xFFFFF8E1),
          child: ListTile(
            leading: const Icon(Icons.emoji_events, color: Color(0xFFFF8F00)),
            title: Text(rn ? 'Intsinzi zanje' : 'Mes réussites éducatives', style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(
              doneLessons.isNotEmpty
                  ? (rn ? 'Wahejeje icigwa cawe ca mbere! Komerezaho!' : 'Bravo ! Tu as terminé au moins une leçon sur TALENTI.')
                  : (rn ? 'Tangura icigwa ca mbere.' : 'Termine ta première leçon pour débloquer ton badge.'),
            ),
          ),
        ),
      ],
    );
  }
}

class TrainerDashboardScreen extends StatefulWidget {
  final bool isKirundi;
  final List<LearnerPassport> learners;
  final ValueChanged<LearnerPassport> onAddLearner;

  const TrainerDashboardScreen({
    super.key,
    required this.isKirundi,
    required this.learners,
    required this.onAddLearner,
  });

  @override
  State<TrainerDashboardScreen> createState() => _TrainerDashboardScreenState();
}

class _TrainerDashboardScreenState extends State<TrainerDashboardScreen> {
  final _groupCtrl = TextEditingController(text: 'Groupe Informatique');

  @override
  void dispose() {
    _groupCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE8EAF6),
          child: ListTile(
            leading: const Icon(Icons.tablet_mac, color: Color(0xFF4527A0)),
            title: Text(rn ? 'Kit y’ibikoresho (Démo)' : 'Kit numérique mobile (Démo)', style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(rn ? 'Tablettes 10 · Ordinateurs 2 · Hors-ligne' : '10 tablettes · 2 ordinateurs · Mode hors-ligne actif'),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _groupCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Umurwi mushasha' : 'Groupe pédagogique',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4527A0), foregroundColor: Colors.white),
          icon: const Icon(Icons.person_add),
          label: Text(rn ? 'Ongerako umunyeshure (Kode)' : 'Ajouter un code apprenant'),
          onPressed: () {
            final newCode = 'TL-000${widget.learners.length + 1}';
            widget.onAddLearner(
              LearnerPassport(
                code: newCode,
                groupFr: _groupCtrl.text.trim().isEmpty ? 'Groupe Découverte' : _groupCtrl.text.trim(),
                groupRn: _groupCtrl.text.trim().isEmpty ? 'Umurwi' : _groupCtrl.text.trim(),
                lessonsDone: 0,
                interests: const ['À découvrir'],
              ),
            );
          },
        ),
        const SizedBox(height: 14),
        Text(
          rn ? 'Abiga banditse (${widget.learners.length})' : 'Apprenants suivis (${widget.learners.length})',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(height: 8),
        ...widget.learners.map((l) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFF4527A0),
                  child: Text(l.code.substring(3), style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                ),
                title: Text('${l.code} — ${rn ? l.groupRn : l.groupFr}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                subtitle: Text('${rn ? "Ivyigwa" : "Cours"} : ${l.lessonsDone} · ${l.interests.join(", ")}'),
              ),
            )),
      ],
    );
  }
}
