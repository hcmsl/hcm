/// HIKAYA — Langues du monde.
/// Chaque langue = un pack hors ligne : interface + questions guidées.
/// Ajouter une langue = ajouter une entrée ici + son pack de questions,
/// sans toucher au reste du code.

class Langue {
  final String code; // ex. fr, ar, en
  final String nom; // nom dans la langue elle-même
  final bool rtl; // écriture de droite à gauche
  final Map<String, String> textes;
  final List<String> questions;
  const Langue(this.code, this.nom, this.rtl, this.textes, this.questions);
}

const List<Langue> langues = [
  Langue('ar', 'العربية / الدارجة', true, {
    'slogan': 'ذاكرة عائلتك ما تموتش',
    'enregistrer': 'سجل صوت جدتك',
    'question_jour': 'سؤال اليوم',
    'arbre': 'شجرة العائلة',
    'livre': 'كتاب العائلة',
    'parler': 'تكلم',
    'garder': 'احتفظ',
  }, [
    'كيفاش كانت طفولتك؟',
    'شنو أول خدمة خدمتي؟',
    'كيفاش تعرفتي على شريك حياتك؟',
    'شنو هي الوصفة المشهورة عندك؟',
    'شنو النصيحة لي تعطيها لولاد ولادك؟',
  ]),
  Langue('fr', 'Français', false, {
    'slogan': 'La voix de ta famille, pour toujours',
    'enregistrer': 'Enregistrer mamie',
    'question_jour': 'Question du jour',
    'arbre': 'Arbre de famille',
    'livre': 'Livre de famille',
    'parler': 'PARLER',
    'garder': 'GARDER',
  }, [
    'Comment était ton enfance ?',
    'Quel a été ton premier travail ?',
    'Comment as-tu rencontré ton mari / ta femme ?',
    'Quelle est ta recette la plus célèbre ?',
    'Quel conseil donnes-tu à tes petits-enfants ?',
  ]),
  Langue('en', 'English', false, {
    'slogan': "Your family's voice, forever",
    'enregistrer': 'Record grandma',
    'question_jour': 'Question of the day',
    'arbre': 'Family tree',
    'livre': 'Family book',
    'parler': 'SPEAK',
    'garder': 'KEEP',
  }, [
    'What was your childhood like?',
    'What was your first job?',
    'How did you meet your husband / wife?',
    'What is your most famous recipe?',
    'What advice do you give your grandchildren?',
  ]),
  Langue('es', 'Español', false, {
    'slogan': 'La voz de tu familia, para siempre',
    'enregistrer': 'Grabar a la abuela',
    'question_jour': 'Pregunta del día',
    'arbre': 'Árbol familiar',
    'livre': 'Libro familiar',
    'parler': 'HABLAR',
    'garder': 'GUARDAR',
  }, [
    '¿Cómo fue tu infancia?',
    '¿Cuál fue tu primer trabajo?',
    '¿Cómo conociste a tu esposo / esposa?',
    '¿Cuál es tu receta más famosa?',
    '¿Qué consejo das a tus nietos?',
  ]),
  // Phase 2 : pt, de, it, tr, ur, hi, id, sw — même structure, packs par natifs.
];

Langue langueParCode(String code) =>
    langues.firstWhere((l) => l.code == code, orElse: () => langues.first);
