import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// Browser tab title. The French one is also the <title> of web/index.html, which search engines show: keep them in line.
  ///
  /// In en, this message translates to:
  /// **'Adsequor — Scalable applications with Flutter and Appwrite'**
  String get appTitle;

  /// No description provided for @companyTagline.
  ///
  /// In en, this message translates to:
  /// **'Scalable Applications with Open-Source Technologies'**
  String get companyTagline;

  /// No description provided for @companyDescription.
  ///
  /// In en, this message translates to:
  /// **'Adsequor builds modern applications which can be deployed on-premise or in the cloud.\nIt works on every major platform: mobile, web and desktop.\nYou own the code, the data and the infrastructure — no vendor lock-in, no hidden fees.'**
  String get companyDescription;

  /// No description provided for @companyLocation.
  ///
  /// In en, this message translates to:
  /// **'Normandy, France'**
  String get companyLocation;

  /// No description provided for @companyFounded.
  ///
  /// In en, this message translates to:
  /// **'Founded in {year}'**
  String companyFounded(String year);

  /// No description provided for @companyValueOpenSource.
  ///
  /// In en, this message translates to:
  /// **'Open Source'**
  String get companyValueOpenSource;

  /// No description provided for @companyValueScalability.
  ///
  /// In en, this message translates to:
  /// **'Scalability'**
  String get companyValueScalability;

  /// No description provided for @companyValueMultiPlatform.
  ///
  /// In en, this message translates to:
  /// **'Multi-Platform'**
  String get companyValueMultiPlatform;

  /// No description provided for @companyValuePerformance.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get companyValuePerformance;

  /// No description provided for @companyValueOwnership.
  ///
  /// In en, this message translates to:
  /// **'Ownership'**
  String get companyValueOwnership;

  /// Button that opens the booking page; keep it short, it sits in the top bar of a phone.
  ///
  /// In en, this message translates to:
  /// **'Schedule Now'**
  String get scheduleNow;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System Theme'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light Theme'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark Theme'**
  String get themeDark;

  /// Tooltip of the language switch. Written in the language the switch leads to, so that its readers understand it.
  ///
  /// In en, this message translates to:
  /// **'Voir le site en français'**
  String get languageSwitchTooltip;

  /// No description provided for @techStackTitle.
  ///
  /// In en, this message translates to:
  /// **'Our Technology Stack'**
  String get techStackTitle;

  /// No description provided for @techStackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open-source technologies that scale — from prototype to production, from a single server to a global network.'**
  String get techStackSubtitle;

  /// No description provided for @techVisitWebsite.
  ///
  /// In en, this message translates to:
  /// **'Visit {name} website'**
  String techVisitWebsite(String name);

  /// No description provided for @techLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more about {name}'**
  String techLearnMore(String name);

  /// No description provided for @flutterDescription.
  ///
  /// In en, this message translates to:
  /// **'Google\'s open-source UI toolkit for building beautiful, natively compiled applications for mobile, web and desktop from a single codebase. Flutter compiles to ARM/Intel machine code and JavaScript for fast performance on every device.'**
  String get flutterDescription;

  /// No description provided for @flutterFeature1.
  ///
  /// In en, this message translates to:
  /// **'Single codebase for iOS, Android, Web, macOS, Windows & Linux'**
  String get flutterFeature1;

  /// No description provided for @flutterFeature2.
  ///
  /// In en, this message translates to:
  /// **'Hot reload for sub-second development feedback'**
  String get flutterFeature2;

  /// No description provided for @flutterFeature3.
  ///
  /// In en, this message translates to:
  /// **'Rich widget library with Material & Cupertino design'**
  String get flutterFeature3;

  /// No description provided for @flutterFeature4.
  ///
  /// In en, this message translates to:
  /// **'Natively compiled — no bridge, no interpreter'**
  String get flutterFeature4;

  /// No description provided for @flutterFeature5.
  ///
  /// In en, this message translates to:
  /// **'Backed by Google, used by BMW, eBay, Alibaba & more'**
  String get flutterFeature5;

  /// No description provided for @dartDescription.
  ///
  /// In en, this message translates to:
  /// **'A client-optimised language created by Google for building fast apps on any platform. Dart powers Flutter and offers sound null safety, async/await, strong typing and ahead-of-time compilation.'**
  String get dartDescription;

  /// No description provided for @dartFeature1.
  ///
  /// In en, this message translates to:
  /// **'Sound null safety eliminates null-reference errors'**
  String get dartFeature1;

  /// No description provided for @dartFeature2.
  ///
  /// In en, this message translates to:
  /// **'AOT compilation for fast startup & consistent performance'**
  String get dartFeature2;

  /// No description provided for @dartFeature3.
  ///
  /// In en, this message translates to:
  /// **'JIT compilation with hot reload for rapid development'**
  String get dartFeature3;

  /// No description provided for @dartFeature4.
  ///
  /// In en, this message translates to:
  /// **'Modern async/await and isolate-based concurrency'**
  String get dartFeature4;

  /// No description provided for @dartFeature5.
  ///
  /// In en, this message translates to:
  /// **'Growing ecosystem with 45 000+ packages on pub.dev'**
  String get dartFeature5;

  /// No description provided for @appwriteDescription.
  ///
  /// In en, this message translates to:
  /// **'An open-source, self-hosted Backend-as-a-Service (BaaS) that provides all the backend building blocks: authentication, databases, storage, serverless functions, messaging and real-time subscriptions — all from a single platform you can install anywhere.'**
  String get appwriteDescription;

  /// No description provided for @appwriteFeature1.
  ///
  /// In en, this message translates to:
  /// **'Auth, databases, storage, functions, messaging & real-time'**
  String get appwriteFeature1;

  /// No description provided for @appwriteFeature2.
  ///
  /// In en, this message translates to:
  /// **'Self-hosted or Appwrite Cloud — you choose'**
  String get appwriteFeature2;

  /// No description provided for @appwriteFeature3.
  ///
  /// In en, this message translates to:
  /// **'SOC-2, GDPR, HIPAA & CCPA compliant'**
  String get appwriteFeature3;

  /// No description provided for @appwriteFeature4.
  ///
  /// In en, this message translates to:
  /// **'Built-in DDoS protection & encryption at rest and in transit'**
  String get appwriteFeature4;

  /// No description provided for @appwriteFeature5.
  ///
  /// In en, this message translates to:
  /// **'Trusted by Apple, Oracle, TikTok, Intel & Decathlon'**
  String get appwriteFeature5;

  /// No description provided for @platformsTitle.
  ///
  /// In en, this message translates to:
  /// **'Run Everywhere'**
  String get platformsTitle;

  /// No description provided for @platformsDescription.
  ///
  /// In en, this message translates to:
  /// **'One codebase, every major platform. Your application runs on mobile phones, web browsers, and desktops — with a self-hosted backend you fully control.'**
  String get platformsDescription;

  /// No description provided for @platformMobileName.
  ///
  /// In en, this message translates to:
  /// **'Android & iOS'**
  String get platformMobileName;

  /// No description provided for @platformMobileDescription.
  ///
  /// In en, this message translates to:
  /// **'Native ARM-compiled apps distributed via Google Play and the App Store.'**
  String get platformMobileDescription;

  /// No description provided for @platformWebName.
  ///
  /// In en, this message translates to:
  /// **'Web Application'**
  String get platformWebName;

  /// No description provided for @platformWebDescription.
  ///
  /// In en, this message translates to:
  /// **'Progressive Web Apps served from any web server, working offline.'**
  String get platformWebDescription;

  /// No description provided for @platformMacosDescription.
  ///
  /// In en, this message translates to:
  /// **'Native desktop app for Apple Silicon and Intel Macs.'**
  String get platformMacosDescription;

  /// No description provided for @platformWindowsDescription.
  ///
  /// In en, this message translates to:
  /// **'Native Win32 application for Windows 10 and later.'**
  String get platformWindowsDescription;

  /// No description provided for @platformLinuxDescription.
  ///
  /// In en, this message translates to:
  /// **'Native GTK application for popular Linux distributions.'**
  String get platformLinuxDescription;

  /// No description provided for @platformServerName.
  ///
  /// In en, this message translates to:
  /// **'Web Server (Appwrite)'**
  String get platformServerName;

  /// No description provided for @platformServerDescription.
  ///
  /// In en, this message translates to:
  /// **'Self-hosted backend running on any Linux server or Docker host.'**
  String get platformServerDescription;

  /// No description provided for @ctaStackTitle.
  ///
  /// In en, this message translates to:
  /// **'Interested in our stack?'**
  String get ctaStackTitle;

  /// No description provided for @ctaStackDescription.
  ///
  /// In en, this message translates to:
  /// **'Schedule a free 15-minute consultation to see how Flutter + Appwrite can accelerate your next project.'**
  String get ctaStackDescription;

  /// No description provided for @ctaProjectTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready to discuss your project?'**
  String get ctaProjectTitle;

  /// No description provided for @ctaProjectDescription.
  ///
  /// In en, this message translates to:
  /// **'Let\'s have a tea together and explore how we can bring your ideas to life.'**
  String get ctaProjectDescription;

  /// No description provided for @ctaDefaultTitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule an Appointment'**
  String get ctaDefaultTitle;

  /// No description provided for @ctaDefaultDescription.
  ///
  /// In en, this message translates to:
  /// **'Take the first step towards transforming your business with a personalized consultation.'**
  String get ctaDefaultDescription;

  /// No description provided for @servicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Our Services'**
  String get servicesTitle;

  /// No description provided for @servicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'End-to-end development services — from mobile apps to backend infrastructure and team coaching.'**
  String get servicesSubtitle;

  /// No description provided for @serviceAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Application Development'**
  String get serviceAppTitle;

  /// No description provided for @serviceAppDescription.
  ///
  /// In en, this message translates to:
  /// **'We design and build cross-platform applications with Flutter — a single codebase that compiles to native code for Android, iOS, Web, macOS, Windows and Linux.'**
  String get serviceAppDescription;

  /// No description provided for @serviceAppFeature1.
  ///
  /// In en, this message translates to:
  /// **'Mobile apps (Android & iOS)'**
  String get serviceAppFeature1;

  /// No description provided for @serviceAppFeature2.
  ///
  /// In en, this message translates to:
  /// **'Progressive Web Applications'**
  String get serviceAppFeature2;

  /// No description provided for @serviceAppFeature3.
  ///
  /// In en, this message translates to:
  /// **'Desktop apps (macOS, Windows, Linux)'**
  String get serviceAppFeature3;

  /// No description provided for @serviceAppFeature4.
  ///
  /// In en, this message translates to:
  /// **'Custom widget & design-system development'**
  String get serviceAppFeature4;

  /// No description provided for @serviceAppFeature5.
  ///
  /// In en, this message translates to:
  /// **'Performance optimisation & profiling'**
  String get serviceAppFeature5;

  /// No description provided for @serviceAppFeature6.
  ///
  /// In en, this message translates to:
  /// **'CI/CD pipeline setup with GitHub Actions & Fastlane'**
  String get serviceAppFeature6;

  /// No description provided for @serviceBackendTitle.
  ///
  /// In en, this message translates to:
  /// **'Backend Platform with Appwrite'**
  String get serviceBackendTitle;

  /// No description provided for @serviceBackendDescription.
  ///
  /// In en, this message translates to:
  /// **'We set up and operate Appwrite as your backend — authentication, databases, file storage, serverless functions, messaging and real-time events — self-hosted or in the cloud.'**
  String get serviceBackendDescription;

  /// No description provided for @serviceBackendFeature1.
  ///
  /// In en, this message translates to:
  /// **'Authentication (email, OAuth, magic link, SMS)'**
  String get serviceBackendFeature1;

  /// No description provided for @serviceBackendFeature2.
  ///
  /// In en, this message translates to:
  /// **'Relational & document databases'**
  String get serviceBackendFeature2;

  /// No description provided for @serviceBackendFeature3.
  ///
  /// In en, this message translates to:
  /// **'File storage with encryption and image transforms'**
  String get serviceBackendFeature3;

  /// No description provided for @serviceBackendFeature4.
  ///
  /// In en, this message translates to:
  /// **'Serverless functions in 13+ languages'**
  String get serviceBackendFeature4;

  /// No description provided for @serviceBackendFeature5.
  ///
  /// In en, this message translates to:
  /// **'Real-time event subscriptions'**
  String get serviceBackendFeature5;

  /// No description provided for @serviceBackendFeature6.
  ///
  /// In en, this message translates to:
  /// **'Self-hosted deployment or Appwrite Cloud'**
  String get serviceBackendFeature6;

  /// No description provided for @serviceConsultingTitle.
  ///
  /// In en, this message translates to:
  /// **'Technical Consulting'**
  String get serviceConsultingTitle;

  /// No description provided for @serviceConsultingDescription.
  ///
  /// In en, this message translates to:
  /// **'We help teams adopt Flutter & Appwrite, set up architecture, review code and coach developers so the technology transfer is complete.'**
  String get serviceConsultingDescription;

  /// No description provided for @serviceConsultingFeature1.
  ///
  /// In en, this message translates to:
  /// **'Architecture review & design'**
  String get serviceConsultingFeature1;

  /// No description provided for @serviceConsultingFeature2.
  ///
  /// In en, this message translates to:
  /// **'Flutter & Dart training workshops'**
  String get serviceConsultingFeature2;

  /// No description provided for @serviceConsultingFeature3.
  ///
  /// In en, this message translates to:
  /// **'Code review & quality audits'**
  String get serviceConsultingFeature3;

  /// No description provided for @serviceConsultingFeature4.
  ///
  /// In en, this message translates to:
  /// **'Migration strategy from native or legacy stacks'**
  String get serviceConsultingFeature4;

  /// No description provided for @serviceConsultingFeature5.
  ///
  /// In en, this message translates to:
  /// **'Agile coaching (Scrum)'**
  String get serviceConsultingFeature5;

  /// No description provided for @serviceConsultingFeature6.
  ///
  /// In en, this message translates to:
  /// **'Open-source contribution guidance'**
  String get serviceConsultingFeature6;

  /// No description provided for @metricsTitle.
  ///
  /// In en, this message translates to:
  /// **'Why This Stack?'**
  String get metricsTitle;

  /// No description provided for @metricsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Real-world metrics that prove the time-to-market and scalability advantages of Flutter + Appwrite.'**
  String get metricsSubtitle;

  /// No description provided for @metricDevKindHeadline.
  ///
  /// In en, this message translates to:
  /// **'60% faster development'**
  String get metricDevKindHeadline;

  /// No description provided for @metricDevKindDescription.
  ///
  /// In en, this message translates to:
  /// **'DevKind reduced development time by 60% and lowered server costs by 40% after switching to Appwrite as their backend platform.'**
  String get metricDevKindDescription;

  /// No description provided for @metricDevKindSource.
  ///
  /// In en, this message translates to:
  /// **'Appwrite — DevKind Case Study'**
  String get metricDevKindSource;

  /// No description provided for @metricSurfHeadline.
  ///
  /// In en, this message translates to:
  /// **'Up to 50% less code'**
  String get metricSurfHeadline;

  /// No description provided for @metricSurfDescription.
  ///
  /// In en, this message translates to:
  /// **'Flutter\'s single-codebase approach means up to 50% less code compared to maintaining separate native iOS and Android projects, according to Surf, a leading Flutter development agency.'**
  String get metricSurfDescription;

  /// No description provided for @metricSurfSource.
  ///
  /// In en, this message translates to:
  /// **'Surf — Flutter vs Native'**
  String get metricSurfSource;

  /// No description provided for @metricKCollectHeadline.
  ///
  /// In en, this message translates to:
  /// **'700% infrastructure savings'**
  String get metricKCollectHeadline;

  /// No description provided for @metricKCollectDescription.
  ///
  /// In en, this message translates to:
  /// **'K-Collect reduced infrastructure costs by 700% by migrating to Appwrite\'s self-hosted backend, demonstrating the scalability of the open-source stack.'**
  String get metricKCollectDescription;

  /// No description provided for @metricOperationsHeadline.
  ///
  /// In en, this message translates to:
  /// **'1 billion+ monthly DB operations'**
  String get metricOperationsHeadline;

  /// No description provided for @metricOperationsDescription.
  ///
  /// In en, this message translates to:
  /// **'The Appwrite platform handles over 1 billion monthly database operations across its network, proving enterprise-grade scalability.'**
  String get metricOperationsDescription;

  /// No description provided for @metricAppwriteHomepageSource.
  ///
  /// In en, this message translates to:
  /// **'Appwrite — Homepage Metrics'**
  String get metricAppwriteHomepageSource;

  /// No description provided for @contactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactTitle;

  /// No description provided for @contactSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'d love to hear from you. Get in touch with our team.'**
  String get contactSubtitle;

  /// No description provided for @contactGetInTouch.
  ///
  /// In en, this message translates to:
  /// **'Get In Touch'**
  String get contactGetInTouch;

  /// No description provided for @contactIntro.
  ///
  /// In en, this message translates to:
  /// **'Feel free to reach out to us using any of the contact methods below.'**
  String get contactIntro;

  /// No description provided for @contactLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get contactLocation;

  /// No description provided for @footerCopyright.
  ///
  /// In en, this message translates to:
  /// **'© {year} {name}. All rights reserved.'**
  String footerCopyright(String year, String name);

  /// No description provided for @footerBuiltWithFlutter.
  ///
  /// In en, this message translates to:
  /// **'Built with Flutter'**
  String get footerBuiltWithFlutter;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
