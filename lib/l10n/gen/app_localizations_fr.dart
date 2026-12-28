// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle =>
      'Adsequor — Applications évolutives avec Flutter et Appwrite';

  @override
  String get companyTagline =>
      'Des applications évolutives, fondées sur des technologies open source';

  @override
  String get companyDescription =>
      'Adsequor conçoit des applications modernes, déployables sur vos propres serveurs ou dans le cloud.\nElles fonctionnent sur toutes les grandes plateformes : mobile, web et ordinateur.\nLe code, les données et l’infrastructure vous appartiennent — sans dépendance à un fournisseur, sans frais cachés.';

  @override
  String get companyLocation => 'Normandie, France';

  @override
  String companyFounded(String year) {
    return 'Fondée en $year';
  }

  @override
  String get companyValueOpenSource => 'Open source';

  @override
  String get companyValueScalability => 'Évolutivité';

  @override
  String get companyValueMultiPlatform => 'Multiplateforme';

  @override
  String get companyValuePerformance => 'Performance';

  @override
  String get companyValueOwnership => 'Propriété';

  @override
  String get scheduleNow => 'Réserver';

  @override
  String get themeSystem => 'Thème du système';

  @override
  String get themeLight => 'Thème clair';

  @override
  String get themeDark => 'Thème sombre';

  @override
  String get languageSwitchTooltip => 'View this site in English';

  @override
  String get techStackTitle => 'Nos technologies';

  @override
  String get techStackSubtitle =>
      'Des technologies open source qui suivent votre croissance — du prototype à la production, d’un seul serveur à un réseau mondial.';

  @override
  String techVisitWebsite(String name) {
    return 'Visiter le site de $name';
  }

  @override
  String techLearnMore(String name) {
    return 'En savoir plus sur $name';
  }

  @override
  String get flutterDescription =>
      'La boîte à outils open source de Google pour créer de belles applications compilées en natif, pour mobile, web et ordinateur, à partir d’un seul code source. Flutter compile en code machine ARM/Intel et en JavaScript pour être rapide sur tous les appareils.';

  @override
  String get flutterFeature1 =>
      'Un seul code source pour iOS, Android, le web, macOS, Windows et Linux';

  @override
  String get flutterFeature2 =>
      'Hot reload : chaque modification s’affiche en moins d’une seconde';

  @override
  String get flutterFeature3 =>
      'Une riche bibliothèque de widgets Material et Cupertino';

  @override
  String get flutterFeature4 =>
      'Compilé en natif — sans passerelle ni interpréteur';

  @override
  String get flutterFeature5 =>
      'Soutenu par Google, utilisé par BMW, eBay, Alibaba et bien d’autres';

  @override
  String get dartDescription =>
      'Un langage conçu par Google et optimisé pour les applications clientes, pour créer des apps rapides sur toutes les plateformes. Dart fait tourner Flutter et apporte la null safety, async/await, un typage fort et la compilation anticipée (AOT).';

  @override
  String get dartFeature1 =>
      'La null safety élimine les erreurs de référence nulle';

  @override
  String get dartFeature2 =>
      'Compilation AOT : démarrage rapide et performances constantes';

  @override
  String get dartFeature3 =>
      'Compilation JIT et hot reload pour développer vite';

  @override
  String get dartFeature4 => 'async/await moderne et concurrence par isolates';

  @override
  String get dartFeature5 =>
      'Un écosystème en plein essor : plus de 45 000 packages sur pub.dev';

  @override
  String get appwriteDescription =>
      'Un Backend-as-a-Service (BaaS) open source et auto-hébergeable qui fournit toutes les briques d’un backend : authentification, bases de données, stockage, fonctions serverless, messagerie et abonnements en temps réel — le tout sur une seule plateforme, à installer où vous voulez.';

  @override
  String get appwriteFeature1 =>
      'Authentification, bases de données, stockage, fonctions, messagerie et temps réel';

  @override
  String get appwriteFeature2 =>
      'Auto-hébergé ou Appwrite Cloud — à vous de choisir';

  @override
  String get appwriteFeature3 => 'Conforme SOC-2, RGPD, HIPAA et CCPA';

  @override
  String get appwriteFeature4 =>
      'Protection DDoS intégrée, chiffrement au repos et en transit';

  @override
  String get appwriteFeature5 =>
      'Adopté par Apple, Oracle, TikTok, Intel et Decathlon';

  @override
  String get platformsTitle => 'Disponible partout';

  @override
  String get platformsDescription =>
      'Un seul code source pour toutes les grandes plateformes. Votre application fonctionne sur smartphone, dans le navigateur et sur ordinateur — avec un backend auto-hébergé que vous maîtrisez entièrement.';

  @override
  String get platformMobileName => 'Android et iOS';

  @override
  String get platformMobileDescription =>
      'Des apps natives compilées pour ARM, publiées sur Google Play et l’App Store.';

  @override
  String get platformWebName => 'Application web';

  @override
  String get platformWebDescription =>
      'Des Progressive Web Apps servies par n’importe quel serveur web, utilisables hors ligne.';

  @override
  String get platformMacosDescription =>
      'Une application native pour les Mac Apple Silicon et Intel.';

  @override
  String get platformWindowsDescription =>
      'Une application Win32 native pour Windows 10 et versions ultérieures.';

  @override
  String get platformLinuxDescription =>
      'Une application GTK native pour les principales distributions Linux.';

  @override
  String get platformServerName => 'Serveur web (Appwrite)';

  @override
  String get platformServerDescription =>
      'Un backend auto-hébergé sur n’importe quel serveur Linux ou hôte Docker.';

  @override
  String get ctaStackTitle => 'Nos technologies vous intéressent ?';

  @override
  String get ctaStackDescription =>
      'Réservez un échange gratuit de 15 minutes pour voir comment Flutter et Appwrite peuvent accélérer votre prochain projet.';

  @override
  String get ctaProjectTitle => 'Envie de parler de votre projet ?';

  @override
  String get ctaProjectDescription =>
      'Prenons un thé ensemble et voyons comment donner vie à vos idées.';

  @override
  String get ctaDefaultTitle => 'Prendre rendez-vous';

  @override
  String get ctaDefaultDescription =>
      'Faites le premier pas pour transformer votre activité, grâce à un échange personnalisé.';

  @override
  String get servicesTitle => 'Nos services';

  @override
  String get servicesSubtitle =>
      'Un accompagnement de bout en bout — des applications mobiles à l’infrastructure backend, jusqu’au coaching de vos équipes.';

  @override
  String get serviceAppTitle => 'Développement d’applications';

  @override
  String get serviceAppDescription =>
      'Nous concevons et développons des applications multiplateformes avec Flutter — un seul code source, compilé en natif pour Android, iOS, le web, macOS, Windows et Linux.';

  @override
  String get serviceAppFeature1 => 'Applications mobiles (Android et iOS)';

  @override
  String get serviceAppFeature2 => 'Progressive Web Apps';

  @override
  String get serviceAppFeature3 =>
      'Applications de bureau (macOS, Windows, Linux)';

  @override
  String get serviceAppFeature4 => 'Widgets sur mesure et design system';

  @override
  String get serviceAppFeature5 => 'Optimisation et profilage des performances';

  @override
  String get serviceAppFeature6 =>
      'Mise en place de la CI/CD avec GitHub Actions et Fastlane';

  @override
  String get serviceBackendTitle => 'Plateforme backend avec Appwrite';

  @override
  String get serviceBackendDescription =>
      'Nous installons et exploitons Appwrite comme backend — authentification, bases de données, stockage de fichiers, fonctions serverless, messagerie et événements en temps réel — sur vos serveurs ou dans le cloud.';

  @override
  String get serviceBackendFeature1 =>
      'Authentification (e-mail, OAuth, lien magique, SMS)';

  @override
  String get serviceBackendFeature2 =>
      'Bases de données relationnelles et orientées documents';

  @override
  String get serviceBackendFeature3 =>
      'Stockage de fichiers chiffré, avec transformation d’images';

  @override
  String get serviceBackendFeature4 =>
      'Fonctions serverless dans plus de 13 langages';

  @override
  String get serviceBackendFeature5 =>
      'Abonnements aux événements en temps réel';

  @override
  String get serviceBackendFeature6 =>
      'Déploiement auto-hébergé ou Appwrite Cloud';

  @override
  String get serviceConsultingTitle => 'Conseil technique';

  @override
  String get serviceConsultingDescription =>
      'Nous aidons vos équipes à adopter Flutter et Appwrite : architecture, revue de code et accompagnement des développeurs, jusqu’à un transfert de compétences complet.';

  @override
  String get serviceConsultingFeature1 => 'Conception et revue d’architecture';

  @override
  String get serviceConsultingFeature2 =>
      'Ateliers de formation Flutter et Dart';

  @override
  String get serviceConsultingFeature3 => 'Revues de code et audits qualité';

  @override
  String get serviceConsultingFeature4 =>
      'Stratégie de migration depuis une app native ou un existant';

  @override
  String get serviceConsultingFeature5 => 'Coaching agile (Scrum)';

  @override
  String get serviceConsultingFeature6 =>
      'Accompagnement aux contributions open source';

  @override
  String get metricsTitle => 'Pourquoi ces technologies ?';

  @override
  String get metricsSubtitle =>
      'Des chiffres réels qui montrent ce que Flutter et Appwrite apportent en délai de mise sur le marché et en montée en charge.';

  @override
  String get metricDevKindHeadline => 'Développement 60 % plus rapide';

  @override
  String get metricDevKindDescription =>
      'DevKind a réduit son temps de développement de 60 % et ses coûts serveur de 40 % après être passé à Appwrite pour son backend.';

  @override
  String get metricDevKindSource => 'Appwrite — étude de cas DevKind';

  @override
  String get metricSurfHeadline => 'Jusqu’à 50 % de code en moins';

  @override
  String get metricSurfDescription =>
      'Avec un seul code source, Flutter permet jusqu’à 50 % de code en moins que deux projets natifs iOS et Android séparés, selon Surf, une agence de référence du développement Flutter.';

  @override
  String get metricSurfSource => 'Surf — Flutter vs natif';

  @override
  String get metricKCollectHeadline => '700 % d’économies d’infrastructure';

  @override
  String get metricKCollectDescription =>
      'K-Collect a réduit ses coûts d’infrastructure de 700 % en migrant vers le backend auto-hébergé d’Appwrite, preuve que cette stack open source sait monter en charge.';

  @override
  String get metricOperationsHeadline =>
      'Plus d’un milliard d’opérations en base par mois';

  @override
  String get metricOperationsDescription =>
      'La plateforme Appwrite traite plus d’un milliard d’opérations de base de données par mois sur son réseau : une montée en charge à l’échelle des grandes entreprises.';

  @override
  String get metricAppwriteHomepageSource =>
      'Appwrite — chiffres de la page d’accueil';

  @override
  String get contactTitle => 'Nous contacter';

  @override
  String get contactSubtitle =>
      'Nous serons ravis d’échanger avec vous : contactez notre équipe.';

  @override
  String get contactGetInTouch => 'Nous joindre';

  @override
  String get contactIntro =>
      'Choisissez le moyen de contact qui vous convient parmi ceux ci-dessous.';

  @override
  String get contactLocation => 'Localisation';

  @override
  String footerCopyright(String year, String name) {
    return '© $year $name. Tous droits réservés.';
  }

  @override
  String get footerBuiltWithFlutter => 'Réalisé avec Flutter';
}
