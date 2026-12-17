class TalentiLesson {
  final int number;
  final String categoryFr;
  final String categoryRn;
  final String titleFr;
  final String titleRn;
  final String duration;
  final List<String> stepsFr;
  final List<String> stepsRn;

  const TalentiLesson({
    required this.number,
    required this.categoryFr,
    required this.categoryRn,
    required this.titleFr,
    required this.titleRn,
    required this.duration,
    required this.stepsFr,
    required this.stepsRn,
  });
}

class TalentJob {
  final String id;
  final String icon;
  final String titleFr;
  final String titleRn;
  final String descriptionFr;
  final String descriptionRn;
  final String toolsFr;
  final String toolsRn;

  const TalentJob({
    required this.id,
    required this.icon,
    required this.titleFr,
    required this.titleRn,
    required this.descriptionFr,
    required this.descriptionRn,
    required this.toolsFr,
    required this.toolsRn,
  });
}

class LearnerPassport {
  final String code;
  final String groupFr;
  final String groupRn;
  final int lessonsDone;
  final List<String> interests;

  const LearnerPassport({
    required this.code,
    required this.groupFr,
    required this.groupRn,
    required this.lessonsDone,
    required this.interests,
  });
}

const List<TalentiLesson> talentiLessonsList = [
  TalentiLesson(
    number: 1,
    categoryFr: 'Informatique — Niveau 1',
    categoryRn: 'Orodinateri — Urugero 1',
    titleFr: 'Découvrir un ordinateur',
    titleRn: 'Kumenya orodinateri',
    duration: '15 min',
    stepsFr: [
      'Identifier l’écran, le clavier et la souris.',
      'Apprendre à allumer et éteindre l’appareil correctement.',
      'Ouvrir une application éducative hors connexion.',
    ],
    stepsRn: [
      'Menya écran, clavier na souris.',
      'Menya kwatsa no kuzimya orodinateri neza.',
      'Ugurura porogaramu y’inyigisho ata interineti.',
    ],
  ),
  TalentiLesson(
    number: 2,
    categoryFr: 'Informatique — Niveau 2',
    categoryRn: 'Orodinateri — Urugero 2',
    titleFr: 'Écrire des mots avec le clavier',
    titleRn: 'Kwandika amajambo kuri clavier',
    duration: '20 min',
    stepsFr: [
      'Repérer les lettres, la barre d’espace et la touche Entrée.',
      'Écrire son prénom et une phrase simple.',
      'Enregistrer son premier document dans le dossier de la séance.',
    ],
    stepsRn: [
      'Menya indome, akazu ko gutandukanya amajambo na Entrée.',
      'Andika izina n’iciyumviro gitoya.',
      'Bika urupapuro rwawe mu bubiko.',
    ],
  ),
  TalentiLesson(
    number: 3,
    categoryFr: 'Lecture & Écriture',
    categoryRn: 'Gusoma no Kwandika',
    titleFr: 'Lire des mots et des phrases simples',
    titleRn: 'Gusoma amajambo n’ivyiyumviro bitoya',
    duration: '20 min',
    stepsFr: [
      'Reconnaître les voyelles et les consonnes de base.',
      'Former des syllabes et lire des mots du quotidien.',
      'Écouter une petite histoire éducative et répondre à une question.',
    ],
    stepsRn: [
      'Menya indome z’ibanze.',
      'Kora amajambo ukayasoma neza.',
      'Umva inkuru ngufi y’inyigisho.',
    ],
  ),
  TalentiLesson(
    number: 4,
    categoryFr: 'Mathématiques',
    categoryRn: 'Ibiharuro',
    titleFr: 'Addition et soustraction au quotidien',
    titleRn: 'Kugiranya no gukura mu buzima bwa buri musi',
    duration: '15 min',
    stepsFr: [
      'Compter des objets simples et faire de petites additions.',
      'Résoudre un problème de calcul de marché ou de partage.',
      'S’exercer avec des jeux de logique.',
    ],
    stepsRn: [
      'Harura ibintu bitoya ugiranye.',
      'Subiza utubazo tw’ibiharuro vyo mw’isoko.',
      'Kina udukino tw’ibiharuro.',
    ],
  ),
];

const List<TalentJob> talentJobsList = [
  TalentJob(
    id: 'M1',
    icon: '💻',
    titleFr: 'Informatique',
    titleRn: 'Orodinateri',
    descriptionFr: 'Utiliser un ordinateur, saisir des textes, créer des documents et apprendre les bases du numérique.',
    descriptionRn: 'Gukoresha orodinateri, kwandika impapuro no kwiga ubuhinga bwa none.',
    toolsFr: 'Tablette, ordinateur, clavier, souris.',
    toolsRn: 'Tablette, orodinateri, clavier, souris.',
  ),
  TalentJob(
    id: 'M2',
    icon: '🪚',
    titleFr: 'Menuiserie',
    titleRn: 'Ububaji',
    descriptionFr: 'Fabriquer et réparer des meubles, des tables et des objets en bois en sécurité.',
    descriptionRn: 'Gukora no gusanasana ameza, intebe n’ibindi bikoresho vy’ibiti.',
    toolsFr: 'Mètre, crayon, scie, marteau (avec encadrement).',
    toolsRn: 'Igero, ikaramu, urukero n’inyundo.',
  ),
  TalentJob(
    id: 'M3',
    icon: '🧵',
    titleFr: 'Couture',
    titleRn: 'Kudoda impuzu',
    descriptionFr: 'Coudre, réparer et créer des vêtements ou des sacs.',
    descriptionRn: 'Kudoda no gusanasana impuzu canke amasakoshi.',
    toolsFr: 'Tissu, fil, aiguille, machine à coudre.',
    toolsRn: 'Igitambara, urudodo, urushinge n’imashini.',
  ),
  TalentJob(
    id: 'M4',
    icon: '🌱',
    titleFr: 'Agriculture',
    titleRn: 'Uburimyi',
    descriptionFr: 'Planter, entretenir et récolter des légumes, des fruits et des plantes utiles.',
    descriptionRn: 'Gutera, kuvomera no kwimbura imboga n’ivyamwa.',
    toolsFr: 'Houe, arrosoir, graines, compost.',
    toolsRn: 'Isuka, ikivomesho, imbuto n’ifumbire.',
  ),
  TalentJob(
    id: 'M5',
    icon: '🔧',
    titleFr: 'Mécanique',
    titleRn: 'Ubumekanisiye',
    descriptionFr: 'Apprendre à entretenir et réparer des vélos, motos ou petits appareils.',
    descriptionRn: 'Gukora no kubungabunga amakinga n’amapikipiki.',
    toolsFr: 'Clés, tournevis, pompe.',
    toolsRn: 'Imfunguzo, tournevis, ipompo.',
  ),
  TalentJob(
    id: 'M6',
    icon: '🎨',
    titleFr: 'Artisanat & Dessin',
    titleRn: 'Ubukorikori',
    descriptionFr: 'Dessiner, peindre et fabriquer des objets décoratifs ou utiles.',
    descriptionRn: 'Gucapa no gukora ibikoresho vyiza vy’ubukorikori.',
    toolsFr: 'Crayons, papier, couleurs, matériaux recyclés.',
    toolsRn: 'Amakaramu, impapuro n’amarangi.',
  ),
];

const List<LearnerPassport> initialLearnersList = [
  LearnerPassport(
    code: 'TL-0001',
    groupFr: 'Groupe Informatique',
    groupRn: 'Umurwi wa Orodinateri',
    lessonsDone: 2,
    interests: ['Informatique', 'Menuiserie'],
  ),
  LearnerPassport(
    code: 'TL-0002',
    groupFr: 'Groupe Lecture & Métiers',
    groupRn: 'Umurwi wo Gusoma n’Imyuga',
    lessonsDone: 1,
    interests: ['Couture', 'Artisanat & Dessin'],
  ),
];
