// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle =>
      'Adsequor — Scalable applications with Flutter and Appwrite';

  @override
  String get companyTagline =>
      'Scalable Applications with Open-Source Technologies';

  @override
  String get companyDescription =>
      'Adsequor builds modern applications which can be deployed on-premise or in the cloud.\nIt works on every major platform: mobile, web and desktop.\nYou own the code, the data and the infrastructure — no vendor lock-in, no hidden fees.';

  @override
  String get companyLocation => 'Normandy, France';

  @override
  String companyFounded(String year) {
    return 'Founded in $year';
  }

  @override
  String get companyValueOpenSource => 'Open Source';

  @override
  String get companyValueScalability => 'Scalability';

  @override
  String get companyValueMultiPlatform => 'Multi-Platform';

  @override
  String get companyValuePerformance => 'Performance';

  @override
  String get companyValueOwnership => 'Ownership';

  @override
  String get scheduleNow => 'Schedule Now';

  @override
  String get themeSystem => 'System Theme';

  @override
  String get themeLight => 'Light Theme';

  @override
  String get themeDark => 'Dark Theme';

  @override
  String get languageSwitchTooltip => 'Voir le site en français';

  @override
  String get techStackTitle => 'Our Technology Stack';

  @override
  String get techStackSubtitle =>
      'Open-source technologies that scale — from prototype to production, from a single server to a global network.';

  @override
  String techVisitWebsite(String name) {
    return 'Visit $name website';
  }

  @override
  String techLearnMore(String name) {
    return 'Learn more about $name';
  }

  @override
  String get flutterDescription =>
      'Google\'s open-source UI toolkit for building beautiful, natively compiled applications for mobile, web and desktop from a single codebase. Flutter compiles to ARM/Intel machine code and JavaScript for fast performance on every device.';

  @override
  String get flutterFeature1 =>
      'Single codebase for iOS, Android, Web, macOS, Windows & Linux';

  @override
  String get flutterFeature2 =>
      'Hot reload for sub-second development feedback';

  @override
  String get flutterFeature3 =>
      'Rich widget library with Material & Cupertino design';

  @override
  String get flutterFeature4 => 'Natively compiled — no bridge, no interpreter';

  @override
  String get flutterFeature5 =>
      'Backed by Google, used by BMW, eBay, Alibaba & more';

  @override
  String get dartDescription =>
      'A client-optimised language created by Google for building fast apps on any platform. Dart powers Flutter and offers sound null safety, async/await, strong typing and ahead-of-time compilation.';

  @override
  String get dartFeature1 =>
      'Sound null safety eliminates null-reference errors';

  @override
  String get dartFeature2 =>
      'AOT compilation for fast startup & consistent performance';

  @override
  String get dartFeature3 =>
      'JIT compilation with hot reload for rapid development';

  @override
  String get dartFeature4 => 'Modern async/await and isolate-based concurrency';

  @override
  String get dartFeature5 =>
      'Growing ecosystem with 45 000+ packages on pub.dev';

  @override
  String get appwriteDescription =>
      'An open-source, self-hosted Backend-as-a-Service (BaaS) that provides all the backend building blocks: authentication, databases, storage, serverless functions, messaging and real-time subscriptions — all from a single platform you can install anywhere.';

  @override
  String get appwriteFeature1 =>
      'Auth, databases, storage, functions, messaging & real-time';

  @override
  String get appwriteFeature2 => 'Self-hosted or Appwrite Cloud — you choose';

  @override
  String get appwriteFeature3 => 'SOC-2, GDPR, HIPAA & CCPA compliant';

  @override
  String get appwriteFeature4 =>
      'Built-in DDoS protection & encryption at rest and in transit';

  @override
  String get appwriteFeature5 =>
      'Trusted by Apple, Oracle, TikTok, Intel & Decathlon';

  @override
  String get platformsTitle => 'Run Everywhere';

  @override
  String get platformsDescription =>
      'One codebase, every major platform. Your application runs on mobile phones, web browsers, and desktops — with a self-hosted backend you fully control.';

  @override
  String get platformMobileName => 'Android & iOS';

  @override
  String get platformMobileDescription =>
      'Native ARM-compiled apps distributed via Google Play and the App Store.';

  @override
  String get platformWebName => 'Web Application';

  @override
  String get platformWebDescription =>
      'Progressive Web Apps served from any web server, working offline.';

  @override
  String get platformMacosDescription =>
      'Native desktop app for Apple Silicon and Intel Macs.';

  @override
  String get platformWindowsDescription =>
      'Native Win32 application for Windows 10 and later.';

  @override
  String get platformLinuxDescription =>
      'Native GTK application for popular Linux distributions.';

  @override
  String get platformServerName => 'Web Server (Appwrite)';

  @override
  String get platformServerDescription =>
      'Self-hosted backend running on any Linux server or Docker host.';

  @override
  String get ctaStackTitle => 'Interested in our stack?';

  @override
  String get ctaStackDescription =>
      'Schedule a free 15-minute consultation to see how Flutter + Appwrite can accelerate your next project.';

  @override
  String get ctaProjectTitle => 'Ready to discuss your project?';

  @override
  String get ctaProjectDescription =>
      'Let\'s have a tea together and explore how we can bring your ideas to life.';

  @override
  String get ctaDefaultTitle => 'Schedule an Appointment';

  @override
  String get ctaDefaultDescription =>
      'Take the first step towards transforming your business with a personalized consultation.';

  @override
  String get servicesTitle => 'Our Services';

  @override
  String get servicesSubtitle =>
      'End-to-end development services — from mobile apps to backend infrastructure and team coaching.';

  @override
  String get serviceAppTitle => 'Application Development';

  @override
  String get serviceAppDescription =>
      'We design and build cross-platform applications with Flutter — a single codebase that compiles to native code for Android, iOS, Web, macOS, Windows and Linux.';

  @override
  String get serviceAppFeature1 => 'Mobile apps (Android & iOS)';

  @override
  String get serviceAppFeature2 => 'Progressive Web Applications';

  @override
  String get serviceAppFeature3 => 'Desktop apps (macOS, Windows, Linux)';

  @override
  String get serviceAppFeature4 => 'Custom widget & design-system development';

  @override
  String get serviceAppFeature5 => 'Performance optimisation & profiling';

  @override
  String get serviceAppFeature6 =>
      'CI/CD pipeline setup with GitHub Actions & Fastlane';

  @override
  String get serviceBackendTitle => 'Backend Platform with Appwrite';

  @override
  String get serviceBackendDescription =>
      'We set up and operate Appwrite as your backend — authentication, databases, file storage, serverless functions, messaging and real-time events — self-hosted or in the cloud.';

  @override
  String get serviceBackendFeature1 =>
      'Authentication (email, OAuth, magic link, SMS)';

  @override
  String get serviceBackendFeature2 => 'Relational & document databases';

  @override
  String get serviceBackendFeature3 =>
      'File storage with encryption and image transforms';

  @override
  String get serviceBackendFeature4 => 'Serverless functions in 13+ languages';

  @override
  String get serviceBackendFeature5 => 'Real-time event subscriptions';

  @override
  String get serviceBackendFeature6 =>
      'Self-hosted deployment or Appwrite Cloud';

  @override
  String get serviceConsultingTitle => 'Technical Consulting';

  @override
  String get serviceConsultingDescription =>
      'We help teams adopt Flutter & Appwrite, set up architecture, review code and coach developers so the technology transfer is complete.';

  @override
  String get serviceConsultingFeature1 => 'Architecture review & design';

  @override
  String get serviceConsultingFeature2 => 'Flutter & Dart training workshops';

  @override
  String get serviceConsultingFeature3 => 'Code review & quality audits';

  @override
  String get serviceConsultingFeature4 =>
      'Migration strategy from native or legacy stacks';

  @override
  String get serviceConsultingFeature5 => 'Agile coaching (Scrum)';

  @override
  String get serviceConsultingFeature6 => 'Open-source contribution guidance';

  @override
  String get metricsTitle => 'Why This Stack?';

  @override
  String get metricsSubtitle =>
      'Real-world metrics that prove the time-to-market and scalability advantages of Flutter + Appwrite.';

  @override
  String get metricDevKindHeadline => '60% faster development';

  @override
  String get metricDevKindDescription =>
      'DevKind reduced development time by 60% and lowered server costs by 40% after switching to Appwrite as their backend platform.';

  @override
  String get metricDevKindSource => 'Appwrite — DevKind Case Study';

  @override
  String get metricSurfHeadline => 'Up to 50% less code';

  @override
  String get metricSurfDescription =>
      'Flutter\'s single-codebase approach means up to 50% less code compared to maintaining separate native iOS and Android projects, according to Surf, a leading Flutter development agency.';

  @override
  String get metricSurfSource => 'Surf — Flutter vs Native';

  @override
  String get metricKCollectHeadline => '700% infrastructure savings';

  @override
  String get metricKCollectDescription =>
      'K-Collect reduced infrastructure costs by 700% by migrating to Appwrite\'s self-hosted backend, demonstrating the scalability of the open-source stack.';

  @override
  String get metricOperationsHeadline => '1 billion+ monthly DB operations';

  @override
  String get metricOperationsDescription =>
      'The Appwrite platform handles over 1 billion monthly database operations across its network, proving enterprise-grade scalability.';

  @override
  String get metricAppwriteHomepageSource => 'Appwrite — Homepage Metrics';

  @override
  String get contactTitle => 'Contact Us';

  @override
  String get contactSubtitle =>
      'We\'d love to hear from you. Get in touch with our team.';

  @override
  String get contactGetInTouch => 'Get In Touch';

  @override
  String get contactIntro =>
      'Feel free to reach out to us using any of the contact methods below.';

  @override
  String get contactLocation => 'Location';

  @override
  String footerCopyright(String year, String name) {
    return '© $year $name. All rights reserved.';
  }

  @override
  String get footerBuiltWithFlutter => 'Built with Flutter';
}
