/// HIKAYA — La voix de ta famille, dans toutes les langues, 100% hors ligne.
/// Un seul code Flutter pour Android, iOS, Windows, macOS et Linux.
/// Design adaptatif : langue, sens d'écriture RTL/LTR, gros boutons âgés.
import 'dart:async';
import 'package:flutter/material.dart';
import 'langues.dart';

void main() => runApp(const HikayaApp());

const violetProfond = Color(0xFF1F1147);
const violet = Color(0xFF6D28D9);
const dore = Color(0xFFF59E0B);
const creme = Color(0xFFFFFBF5);
const lavande = Color(0xFFEDE9FE);

class HikayaApp extends StatefulWidget {
  const HikayaApp({super.key});
  @override
  State<HikayaApp> createState() => _HikayaAppState();
}

class _HikayaAppState extends State<HikayaApp> {
  Langue langue = langues[1]; // français par défaut
  bool modeAges = true; // gros boutons + texte agrandi

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HIKAYA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: violet),
        scaffoldBackgroundColor: creme,
        textTheme: TextTheme(
          bodyLarge: TextStyle(fontSize: modeAges ? 22 : 17),
          titleLarge: TextStyle(
              fontSize: modeAges ? 30 : 24, fontWeight: FontWeight.bold),
        ),
      ),
      home: Directionality(
        // Adaptatif : RTL automatique pour l'arabe, l'ourdou, le persan...
        textDirection: langue.rtl ? TextDirection.rtl : TextDirection.ltr,
        child: Accueil(
          langue: langue,
          modeAges: modeAges,
          onLangue: (l) => setState(() => langue = l),
          onModeAges: (v) => setState(() => modeAges = v),
        ),
      ),
    );
  }
}

class Accueil extends StatelessWidget {
  final Langue langue;
  final bool modeAges;
  final ValueChanged<Langue> onLangue;
  final ValueChanged<bool> onModeAges;
  const Accueil({
    super.key,
    required this.langue,
    required this.modeAges,
    required this.onLangue,
    required this.onModeAges,
  });

  @override
  Widget build(BuildContext context) {
    final t = langue.textes;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: violetProfond,
        foregroundColor: Colors.white,
        title: const Text('HIKAYA',
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2)),
        actions: [
          PopupMenuButton<Langue>(
            icon: const Icon(Icons.language, size: 30),
            onSelected: onLangue,
            itemBuilder: (_) => langues
                .map((l) => PopupMenuItem(value: l, child: Text(l.nom)))
                .toList(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(t['slogan'] ?? '',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          const Text('100% hors ligne • aucun compte • aucun serveur'),
          const SizedBox(height: 24),
          _GrandeCarte(
            icone: Icons.mic,
            texte: t['enregistrer'] ?? '',
            couleur: dore,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => Enregistrement(langue: langue)),
            ),
          ),
          _GrandeCarte(
            icone: Icons.help_outline,
            texte: t['question_jour'] ?? '',
            couleur: violet,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => Enregistrement(langue: langue)),
            ),
          ),
          _GrandeCarte(
            icone: Icons.account_tree,
            texte: t['arbre'] ?? '',
            couleur: violet,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ArbreFamille()),
            ),
          ),
          _GrandeCarte(
            icone: Icons.menu_book,
            texte: t['livre'] ?? '',
            couleur: violet,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LivreFamille()),
            ),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Mode grands-parents (gros boutons)'),
            value: modeAges,
            onChanged: onModeAges,
          ),
        ],
      ),
    );
  }
}

class _GrandeCarte extends StatelessWidget {
  final IconData icone;
  final String texte;
  final Color couleur;
  final VoidCallback onTap;
  const _GrandeCarte({
    required this.icone,
    required this.texte,
    required this.couleur,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: lavande,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(20),
        leading: CircleAvatar(
            radius: 30, backgroundColor: couleur, child: Icon(icone, color: Colors.white, size: 30)),
        title: Text(texte,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        onTap: onTap,
      ),
    );
  }
}

/// Enregistrement guidé : une question, un très grand bouton micro.
/// Étape 2 (README) : brancher le package `record` pour l'audio réel,
/// puis sauvegarder dans SQLite chiffré (Drift + SQLCipher).
class Enregistrement extends StatefulWidget {
  final Langue langue;
  const Enregistrement({super.key, required this.langue});
  @override
  State<Enregistrement> createState() => _EnregistrementState();
}

class _EnregistrementState extends State<Enregistrement> {
  int indexQuestion = 0;
  bool enregistre = false;
  int secondes = 0;
  Timer? _timer;

  void _basculer() {
    setState(() => enregistre = !enregistre);
    _timer?.cancel();
    if (enregistre) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() => secondes++);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final questions = widget.langue.questions;
    final t = widget.langue.textes;
    return Scaffold(
      appBar: AppBar(title: const Text('HIKAYA')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(questions[indexQuestion],
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Text(
              enregistre
                  ? '● ${secondes ~/ 60}:${(secondes % 60).toString().padLeft(2, '0')}'
                  : '2 à 5 minutes suffisent',
              style: TextStyle(
                  fontSize: 22, color: enregistre ? Colors.red : Colors.grey),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: 220,
              height: 220,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: enregistre ? Colors.red : dore,
                  shape: const CircleBorder(),
                ),
                onPressed: _basculer,
                child: Icon(enregistre ? Icons.stop : Icons.mic,
                    size: 90, color: Colors.white),
              ),
            ),
            const SizedBox(height: 24),
            Text(t['parler'] ?? '',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton(
                  onPressed: () => setState(() {
                    indexQuestion =
                        (indexQuestion + 1) % questions.length;
                    secondes = 0;
                  }),
                  child: const Text('Question suivante'),
                ),
                FilledButton(
                  onPressed: () {
                    // Étape 2 : sauvegarder l'audio chiffré + métadonnées.
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Histoire gardée dans la famille ✓')),
                    );
                    Navigator.pop(context);
                  },
                  child: Text(t['garder'] ?? 'GARDER'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ArbreFamille extends StatefulWidget {
  const ArbreFamille({super.key});
  @override
  State<ArbreFamille> createState() => _ArbreFamilleState();
}

class _ArbreFamilleState extends State<ArbreFamille> {
  final List<String> personnes = [
    'Grand-père Hassan',
    'Grand-mère Fatima',
    'Papa',
    'Maman',
  ];
  final _controleur = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arbre de famille')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: personnes.length,
        itemBuilder: (_, i) => Card(
          color: lavande,
          child: ListTile(
            leading: const CircleAvatar(
                backgroundColor: dore, child: Icon(Icons.person, color: Colors.white)),
            title: Text(personnes[i], style: const TextStyle(fontSize: 22)),
            subtitle: const Text('Voix et histoires enregistrées'),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: dore,
        icon: const Icon(Icons.add),
        label: const Text('AJOUTER'),
        onPressed: () async {
          final nom = await showDialog<String>(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Nouvelle personne'),
              content: TextField(controller: _controleur, autofocus: true),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, _controleur.text),
                  child: const Text('AJOUTER'),
                ),
              ],
            ),
          );
          if (nom != null && nom.trim().isNotEmpty) {
            setState(() => personnes.add(nom.trim()));
            _controleur.clear();
          }
        },
      ),
    );
  }
}

class LivreFamille extends StatelessWidget {
  const LivreFamille({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Livre de famille')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.menu_book, size: 110, color: violet),
            const SizedBox(height: 24),
            const Text(
              'Histoires choisies, photos et recettes anciennes, '
              'assemblées en un livre PDF prêt à imprimer et à offrir.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 40),
            FilledButton(
              style: FilledButton.styleFrom(
                  backgroundColor: dore, padding: const EdgeInsets.all(22)),
              onPressed: () {
                // Étape 3 (README) : génération PDF locale avec `pdf` + `printing`.
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Livre de famille créé ✓')),
                );
              },
              child: const Text('CRÉER LE PDF', style: TextStyle(fontSize: 22)),
            ),
          ],
        ),
      ),
    );
  }
}
