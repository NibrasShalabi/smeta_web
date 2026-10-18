import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'My App'**
  String get appTitle;

  /// Shown on the home screen
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcomeMessage;

  /// No description provided for @navAbout.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get navAbout;

  /// No description provided for @navProjects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get navProjects;

  /// No description provided for @navRental.
  ///
  /// In en, this message translates to:
  /// **'Rental'**
  String get navRental;

  /// No description provided for @navSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get navSales;

  /// No description provided for @navEstimator.
  ///
  /// In en, this message translates to:
  /// **'Cost Estimator'**
  String get navEstimator;

  /// No description provided for @navContact.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get navContact;

  /// No description provided for @navRequestQuote.
  ///
  /// In en, this message translates to:
  /// **'Request Quote'**
  String get navRequestQuote;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Smeta'**
  String get appName;

  /// No description provided for @trustLicense.
  ///
  /// In en, this message translates to:
  /// **'Licensed Contractor'**
  String get trustLicense;

  /// No description provided for @trustExperience.
  ///
  /// In en, this message translates to:
  /// **'15+ Years Experience'**
  String get trustExperience;

  /// No description provided for @trustTeam.
  ///
  /// In en, this message translates to:
  /// **'In-house Engineering Team'**
  String get trustTeam;

  /// No description provided for @trustWarranty.
  ///
  /// In en, this message translates to:
  /// **'Post-handover Warranty'**
  String get trustWarranty;

  /// No description provided for @statsProjects.
  ///
  /// In en, this message translates to:
  /// **'Projects Delivered'**
  String get statsProjects;

  /// No description provided for @statsYears.
  ///
  /// In en, this message translates to:
  /// **'Years of Experience'**
  String get statsYears;

  /// No description provided for @statsEngineers.
  ///
  /// In en, this message translates to:
  /// **'Engineers & Specialists'**
  String get statsEngineers;

  /// No description provided for @statsSatisfaction.
  ///
  /// In en, this message translates to:
  /// **'Client Satisfaction'**
  String get statsSatisfaction;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'Smeta Contracting'**
  String get aboutTitle;

  /// No description provided for @aboutParagraph1.
  ///
  /// In en, this message translates to:
  /// **'Smeta delivers integrated construction solutions — from villas and towers to equipment rental and sales.'**
  String get aboutParagraph1;

  /// No description provided for @aboutParagraph2.
  ///
  /// In en, this message translates to:
  /// **'Our engineers and technicians accompany every project from day one to final handover.'**
  String get aboutParagraph2;

  /// No description provided for @aboutFig1.
  ///
  /// In en, this message translates to:
  /// **'Precise engineering design before execution'**
  String get aboutFig1;

  /// No description provided for @aboutFig2.
  ///
  /// In en, this message translates to:
  /// **'Direct execution team, no subcontractors'**
  String get aboutFig2;

  /// No description provided for @aboutFig3.
  ///
  /// In en, this message translates to:
  /// **'Modern equipment, available for rent or in-house use'**
  String get aboutFig3;

  /// No description provided for @aboutPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Team photo'**
  String get aboutPhotoLabel;

  /// No description provided for @whyUsTitle.
  ///
  /// In en, this message translates to:
  /// **'Why Smeta'**
  String get whyUsTitle;

  /// No description provided for @whyUsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Four things that set us apart.'**
  String get whyUsSubtitle;

  /// No description provided for @why1Title.
  ///
  /// In en, this message translates to:
  /// **'Direct Execution'**
  String get why1Title;

  /// No description provided for @why1Desc.
  ///
  /// In en, this message translates to:
  /// **'No subcontractors — our own team executes.'**
  String get why1Desc;

  /// No description provided for @why2Title.
  ///
  /// In en, this message translates to:
  /// **'Transparent Pricing'**
  String get why2Title;

  /// No description provided for @why2Desc.
  ///
  /// In en, this message translates to:
  /// **'Clear quotes, no hidden costs.'**
  String get why2Desc;

  /// No description provided for @why3Title.
  ///
  /// In en, this message translates to:
  /// **'Modern Equipment'**
  String get why3Title;

  /// No description provided for @why3Desc.
  ///
  /// In en, this message translates to:
  /// **'Company-owned equipment, also for rent.'**
  String get why3Desc;

  /// No description provided for @why4Title.
  ///
  /// In en, this message translates to:
  /// **'Post-handover Warranty'**
  String get why4Title;

  /// No description provided for @why4Desc.
  ///
  /// In en, this message translates to:
  /// **'Technical follow-up after delivery.'**
  String get why4Desc;

  /// No description provided for @processTitle.
  ///
  /// In en, this message translates to:
  /// **'How We Work'**
  String get processTitle;

  /// No description provided for @processSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Four stages, consultation to handover.'**
  String get processSubtitle;

  /// No description provided for @step1Title.
  ///
  /// In en, this message translates to:
  /// **'Consultation'**
  String get step1Title;

  /// No description provided for @step1Desc.
  ///
  /// In en, this message translates to:
  /// **'We define requirements and budget.'**
  String get step1Desc;

  /// No description provided for @step2Title.
  ///
  /// In en, this message translates to:
  /// **'Design'**
  String get step2Title;

  /// No description provided for @step2Desc.
  ///
  /// In en, this message translates to:
  /// **'Approved engineering plans and studies.'**
  String get step2Desc;

  /// No description provided for @step3Title.
  ///
  /// In en, this message translates to:
  /// **'Execution'**
  String get step3Title;

  /// No description provided for @step3Desc.
  ///
  /// In en, this message translates to:
  /// **'Daily-supervised construction.'**
  String get step3Desc;

  /// No description provided for @step4Title.
  ///
  /// In en, this message translates to:
  /// **'Handover'**
  String get step4Title;

  /// No description provided for @step4Desc.
  ///
  /// In en, this message translates to:
  /// **'Final delivery with warranty.'**
  String get step4Desc;

  /// No description provided for @servicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Our Services'**
  String get servicesTitle;

  /// No description provided for @servicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From construction to equipment.'**
  String get servicesSubtitle;

  /// No description provided for @service1Title.
  ///
  /// In en, this message translates to:
  /// **'Villa Construction'**
  String get service1Title;

  /// No description provided for @service1Desc.
  ///
  /// In en, this message translates to:
  /// **'Residential villas, high engineering standards.'**
  String get service1Desc;

  /// No description provided for @service1Photo.
  ///
  /// In en, this message translates to:
  /// **'Villa photo'**
  String get service1Photo;

  /// No description provided for @service2Title.
  ///
  /// In en, this message translates to:
  /// **'Buildings & Towers'**
  String get service2Title;

  /// No description provided for @service2Desc.
  ///
  /// In en, this message translates to:
  /// **'Multi-story projects, groundwork to handover.'**
  String get service2Desc;

  /// No description provided for @service2Photo.
  ///
  /// In en, this message translates to:
  /// **'Tower photo'**
  String get service2Photo;

  /// No description provided for @service3Title.
  ///
  /// In en, this message translates to:
  /// **'Equipment Rental & Sales'**
  String get service3Title;

  /// No description provided for @service3Desc.
  ///
  /// In en, this message translates to:
  /// **'Electric, diesel & gas equipment.'**
  String get service3Desc;

  /// No description provided for @service3Photo.
  ///
  /// In en, this message translates to:
  /// **'Equipment photo'**
  String get service3Photo;

  /// No description provided for @projectsTitle.
  ///
  /// In en, this message translates to:
  /// **'Completed Projects'**
  String get projectsTitle;

  /// No description provided for @projectsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Samples of our previous work.'**
  String get projectsSubtitle;

  /// No description provided for @project1Tag.
  ///
  /// In en, this message translates to:
  /// **'Residential Tower'**
  String get project1Tag;

  /// No description provided for @project1Title.
  ///
  /// In en, this message translates to:
  /// **'Palm Tower — Damascus'**
  String get project1Title;

  /// No description provided for @project2Tag.
  ///
  /// In en, this message translates to:
  /// **'Villa'**
  String get project2Tag;

  /// No description provided for @project2Title.
  ///
  /// In en, this message translates to:
  /// **'Rawda Villa'**
  String get project2Title;

  /// No description provided for @project3Tag.
  ///
  /// In en, this message translates to:
  /// **'Building'**
  String get project3Tag;

  /// No description provided for @project3Title.
  ///
  /// In en, this message translates to:
  /// **'Jasmine Building'**
  String get project3Title;

  /// No description provided for @projectPhoto.
  ///
  /// In en, this message translates to:
  /// **'Project photo'**
  String get projectPhoto;

  /// No description provided for @partnersTitle.
  ///
  /// In en, this message translates to:
  /// **'Our Partners'**
  String get partnersTitle;

  /// No description provided for @directorQuote.
  ///
  /// In en, this message translates to:
  /// **'Every project bearing our name must last for generations. That\'s the principle we build on.'**
  String get directorQuote;

  /// No description provided for @directorName.
  ///
  /// In en, this message translates to:
  /// **'Director Name'**
  String get directorName;

  /// No description provided for @directorRole.
  ///
  /// In en, this message translates to:
  /// **'General Manager — Smeta Contracting'**
  String get directorRole;

  /// No description provided for @directorPhoto.
  ///
  /// In en, this message translates to:
  /// **'Director photo'**
  String get directorPhoto;

  /// No description provided for @ctaTitle.
  ///
  /// In en, this message translates to:
  /// **'Planning to build? Estimate your cost in minutes'**
  String get ctaTitle;

  /// No description provided for @ctaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A simple interactive calculator for an initial estimate.'**
  String get ctaSubtitle;

  /// No description provided for @ctaButton.
  ///
  /// In en, this message translates to:
  /// **'Try the Calculator'**
  String get ctaButton;

  /// No description provided for @contactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactTitle;

  /// No description provided for @contactFormName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get contactFormName;

  /// No description provided for @contactFormPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get contactFormPhone;

  /// No description provided for @contactFormService.
  ///
  /// In en, this message translates to:
  /// **'Service Needed'**
  String get contactFormService;

  /// No description provided for @contactFormServiceHint.
  ///
  /// In en, this message translates to:
  /// **'Select service...'**
  String get contactFormServiceHint;

  /// No description provided for @contactFormMessage.
  ///
  /// In en, this message translates to:
  /// **'Your Message'**
  String get contactFormMessage;

  /// No description provided for @contactFormMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Write your request details...'**
  String get contactFormMessageHint;

  /// No description provided for @contactFormSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send Message'**
  String get contactFormSubmit;

  /// No description provided for @contactAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get contactAddressLabel;

  /// No description provided for @contactAddressValue.
  ///
  /// In en, this message translates to:
  /// **'Damascus, Syria'**
  String get contactAddressValue;

  /// No description provided for @contactPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get contactPhoneLabel;

  /// No description provided for @contactEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get contactEmailLabel;

  /// No description provided for @contactHoursLabel.
  ///
  /// In en, this message translates to:
  /// **'Working Hours'**
  String get contactHoursLabel;

  /// No description provided for @contactHoursValue.
  ///
  /// In en, this message translates to:
  /// **'Sun - Thu, 9:00 AM - 6:00 PM'**
  String get contactHoursValue;

  /// No description provided for @mapPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Company location map'**
  String get mapPlaceholder;

  /// No description provided for @footerTagline.
  ///
  /// In en, this message translates to:
  /// **'Contracting company specialized in villas, buildings, and towers.'**
  String get footerTagline;

  /// No description provided for @footerCompanyHeader.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get footerCompanyHeader;

  /// No description provided for @footerEquipmentHeader.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get footerEquipmentHeader;

  /// No description provided for @copyrightText.
  ///
  /// In en, this message translates to:
  /// **'© 2026 Smeta Contracting Company'**
  String get copyrightText;

  /// No description provided for @heroTitle.
  ///
  /// In en, this message translates to:
  /// **'We Build What Lasts\nVillas, Buildings & Towers'**
  String get heroTitle;

  /// No description provided for @heroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From engineering design to final handover, with equipment rental and sales to support your project.'**
  String get heroSubtitle;

  /// No description provided for @heroCtaPrimary.
  ///
  /// In en, this message translates to:
  /// **'Estimate Your Project'**
  String get heroCtaPrimary;

  /// No description provided for @heroCtaSecondary.
  ///
  /// In en, this message translates to:
  /// **'Browse Our Projects'**
  String get heroCtaSecondary;

  /// No description provided for @heroPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Main project photo'**
  String get heroPhotoLabel;

  /// No description provided for @contactHeadline.
  ///
  /// In en, this message translates to:
  /// **'We\'re Here to Help'**
  String get contactHeadline;

  /// No description provided for @contactSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Whether you\'re looking for a consultation or project management — our team is ready.'**
  String get contactSubtitle;

  /// No description provided for @estimatorTitle.
  ///
  /// In en, this message translates to:
  /// **'Estimate Your Project'**
  String get estimatorTitle;

  /// No description provided for @estStepType.
  ///
  /// In en, this message translates to:
  /// **'Building Type'**
  String get estStepType;

  /// No description provided for @estStepFloors.
  ///
  /// In en, this message translates to:
  /// **'Number of Floors'**
  String get estStepFloors;

  /// No description provided for @estStepArea.
  ///
  /// In en, this message translates to:
  /// **'Area (sqm)'**
  String get estStepArea;

  /// No description provided for @estStepFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish Level'**
  String get estStepFinish;

  /// No description provided for @estVilla.
  ///
  /// In en, this message translates to:
  /// **'Villa'**
  String get estVilla;

  /// No description provided for @estBuilding.
  ///
  /// In en, this message translates to:
  /// **'Building'**
  String get estBuilding;

  /// No description provided for @estTower.
  ///
  /// In en, this message translates to:
  /// **'Tower'**
  String get estTower;

  /// No description provided for @estEconomic.
  ///
  /// In en, this message translates to:
  /// **'Economic'**
  String get estEconomic;

  /// No description provided for @estStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get estStandard;

  /// No description provided for @estLuxury.
  ///
  /// In en, this message translates to:
  /// **'Luxury'**
  String get estLuxury;

  /// No description provided for @estBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get estBack;

  /// No description provided for @estNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get estNext;

  /// No description provided for @estResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Estimated Cost'**
  String get estResultTitle;

  /// No description provided for @estResultNote.
  ///
  /// In en, this message translates to:
  /// **'Initial estimate, not final'**
  String get estResultNote;

  /// No description provided for @estWhatsappCta.
  ///
  /// In en, this message translates to:
  /// **'Get an Accurate Quote via WhatsApp'**
  String get estWhatsappCta;

  /// No description provided for @estContactCta.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get estContactCta;

  /// No description provided for @estCurrency.
  ///
  /// In en, this message translates to:
  /// **'SYP'**
  String get estCurrency;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @aboutPageTitle.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutPageTitle;

  /// No description provided for @aboutPageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The team and story behind every project we build'**
  String get aboutPageSubtitle;

  /// No description provided for @teamTitle.
  ///
  /// In en, this message translates to:
  /// **'Our Team'**
  String get teamTitle;

  /// No description provided for @teamSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Engineers and technicians with real field experience'**
  String get teamSubtitle;

  /// No description provided for @member1Name.
  ///
  /// In en, this message translates to:
  /// **'Engineer Name'**
  String get member1Name;

  /// No description provided for @member1Role.
  ///
  /// In en, this message translates to:
  /// **'Senior Structural Engineer'**
  String get member1Role;

  /// No description provided for @member2Name.
  ///
  /// In en, this message translates to:
  /// **'Engineer Name'**
  String get member2Name;

  /// No description provided for @member2Role.
  ///
  /// In en, this message translates to:
  /// **'Architectural Engineer'**
  String get member2Role;

  /// No description provided for @member3Name.
  ///
  /// In en, this message translates to:
  /// **'Supervisor Name'**
  String get member3Name;

  /// No description provided for @member3Role.
  ///
  /// In en, this message translates to:
  /// **'Site Supervisor'**
  String get member3Role;

  /// No description provided for @memberPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get memberPhoto;

  /// No description provided for @projectsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Our Projects'**
  String get projectsPageTitle;

  /// No description provided for @projectsPageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From concept to handover — here\'s what we\'ve built and what we can build for you'**
  String get projectsPageSubtitle;

  /// No description provided for @completedProjectsTitle.
  ///
  /// In en, this message translates to:
  /// **'Completed Projects'**
  String get completedProjectsTitle;

  /// No description provided for @completedProjectsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Real examples of our delivered work'**
  String get completedProjectsSubtitle;

  /// No description provided for @potentialProjectsTitle.
  ///
  /// In en, this message translates to:
  /// **'Projects We Can Build'**
  String get potentialProjectsTitle;

  /// No description provided for @potentialProjectsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Concepts that show what\'s possible for your next project'**
  String get potentialProjectsSubtitle;

  /// No description provided for @projectCardPhoto.
  ///
  /// In en, this message translates to:
  /// **'Project photo'**
  String get projectCardPhoto;

  /// No description provided for @proj1Title.
  ///
  /// In en, this message translates to:
  /// **'Palm Tower'**
  String get proj1Title;

  /// No description provided for @proj1Tag.
  ///
  /// In en, this message translates to:
  /// **'Residential Tower'**
  String get proj1Tag;

  /// No description provided for @proj1Desc.
  ///
  /// In en, this message translates to:
  /// **'A 12-floor residential tower with full shared amenities.'**
  String get proj1Desc;

  /// No description provided for @proj2Title.
  ///
  /// In en, this message translates to:
  /// **'Rawda Villa'**
  String get proj2Title;

  /// No description provided for @proj2Tag.
  ///
  /// In en, this message translates to:
  /// **'Villa'**
  String get proj2Tag;

  /// No description provided for @proj2Desc.
  ///
  /// In en, this message translates to:
  /// **'A private villa with modern design and spacious outdoor areas.'**
  String get proj2Desc;

  /// No description provided for @proj3Title.
  ///
  /// In en, this message translates to:
  /// **'Jasmine Building'**
  String get proj3Title;

  /// No description provided for @proj3Tag.
  ///
  /// In en, this message translates to:
  /// **'Building'**
  String get proj3Tag;

  /// No description provided for @proj3Desc.
  ///
  /// In en, this message translates to:
  /// **'A 6-floor residential building with a stone facade.'**
  String get proj3Desc;

  /// No description provided for @proj4Title.
  ///
  /// In en, this message translates to:
  /// **'Proposed Commercial Complex'**
  String get proj4Title;

  /// No description provided for @proj4Tag.
  ///
  /// In en, this message translates to:
  /// **'Commercial'**
  String get proj4Tag;

  /// No description provided for @proj4Desc.
  ///
  /// In en, this message translates to:
  /// **'A concept for a retail complex with flexible leasing spaces.'**
  String get proj4Desc;

  /// No description provided for @proj5Title.
  ///
  /// In en, this message translates to:
  /// **'Proposed Office Tower'**
  String get proj5Title;

  /// No description provided for @proj5Tag.
  ///
  /// In en, this message translates to:
  /// **'Tower'**
  String get proj5Tag;

  /// No description provided for @proj5Desc.
  ///
  /// In en, this message translates to:
  /// **'A concept for an office tower with modern environmental standards.'**
  String get proj5Desc;

  /// No description provided for @rentalPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Equipment Rental'**
  String get rentalPageTitle;

  /// No description provided for @rentalPageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Modern construction equipment, ready for your project'**
  String get rentalPageSubtitle;

  /// No description provided for @filterFuelType.
  ///
  /// In en, this message translates to:
  /// **'Power Type'**
  String get filterFuelType;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterElectric.
  ///
  /// In en, this message translates to:
  /// **'Electric'**
  String get filterElectric;

  /// No description provided for @filterDiesel.
  ///
  /// In en, this message translates to:
  /// **'Diesel'**
  String get filterDiesel;

  /// No description provided for @filterGasoline.
  ///
  /// In en, this message translates to:
  /// **'Gasoline'**
  String get filterGasoline;

  /// No description provided for @filterSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get filterSize;

  /// No description provided for @filterPrice.
  ///
  /// In en, this message translates to:
  /// **'Price (daily)'**
  String get filterPrice;

  /// No description provided for @perDay.
  ///
  /// In en, this message translates to:
  /// **'/ day'**
  String get perDay;

  /// No description provided for @rentalNoResults.
  ///
  /// In en, this message translates to:
  /// **'No equipment matches this filter'**
  String get rentalNoResults;

  /// No description provided for @rentalWhatsappCta.
  ///
  /// In en, this message translates to:
  /// **'Inquire via WhatsApp'**
  String get rentalWhatsappCta;

  /// No description provided for @rentalItem1Name.
  ///
  /// In en, this message translates to:
  /// **'20kW Generator'**
  String get rentalItem1Name;

  /// No description provided for @rentalItem1Desc.
  ///
  /// In en, this message translates to:
  /// **'Silent diesel generator, suitable for mid-size construction sites.'**
  String get rentalItem1Desc;

  /// No description provided for @rentalItem2Name.
  ///
  /// In en, this message translates to:
  /// **'Small Tower Crane'**
  String get rentalItem2Name;

  /// No description provided for @rentalItem2Desc.
  ///
  /// In en, this message translates to:
  /// **'Electric crane for villas and low-rise buildings.'**
  String get rentalItem2Desc;

  /// No description provided for @rentalItem3Name.
  ///
  /// In en, this message translates to:
  /// **'Concrete Mixer'**
  String get rentalItem3Name;

  /// No description provided for @rentalItem3Desc.
  ///
  /// In en, this message translates to:
  /// **'Portable gasoline mixer, easy to move between sites.'**
  String get rentalItem3Desc;

  /// No description provided for @rentalItem4Name.
  ///
  /// In en, this message translates to:
  /// **'Air Compressor'**
  String get rentalItem4Name;

  /// No description provided for @rentalItem4Desc.
  ///
  /// In en, this message translates to:
  /// **'Electric compressor for finishing and painting work.'**
  String get rentalItem4Desc;

  /// No description provided for @salesPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Equipment Sales'**
  String get salesPageTitle;

  /// No description provided for @salesPageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Construction equipment ready to own'**
  String get salesPageSubtitle;

  /// No description provided for @salesNoResults.
  ///
  /// In en, this message translates to:
  /// **'No equipment matches this filter'**
  String get salesNoResults;

  /// No description provided for @salesWhatsappCta.
  ///
  /// In en, this message translates to:
  /// **'Inquire via WhatsApp'**
  String get salesWhatsappCta;

  /// No description provided for @salesItem1Name.
  ///
  /// In en, this message translates to:
  /// **'Industrial Concrete Mixer'**
  String get salesItem1Name;

  /// No description provided for @salesItem1Desc.
  ///
  /// In en, this message translates to:
  /// **'Large diesel mixer, suitable for long-term projects.'**
  String get salesItem1Desc;

  /// No description provided for @salesItem2Name.
  ///
  /// In en, this message translates to:
  /// **'50kW Generator'**
  String get salesItem2Name;

  /// No description provided for @salesItem2Desc.
  ///
  /// In en, this message translates to:
  /// **'High-capacity industrial diesel generator.'**
  String get salesItem2Desc;

  /// No description provided for @salesItem3Name.
  ///
  /// In en, this message translates to:
  /// **'Electric Rebar Cutter'**
  String get salesItem3Name;

  /// No description provided for @salesItem3Desc.
  ///
  /// In en, this message translates to:
  /// **'Precision cutter for reinforcement work.'**
  String get salesItem3Desc;

  /// No description provided for @salesItem4Name.
  ///
  /// In en, this message translates to:
  /// **'Industrial Air Compressor'**
  String get salesItem4Name;

  /// No description provided for @salesItem4Desc.
  ///
  /// In en, this message translates to:
  /// **'Portable gasoline compressor for workshops.'**
  String get salesItem4Desc;

  /// No description provided for @cartPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Shopping Cart'**
  String get cartPageTitle;

  /// No description provided for @cartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your cart is currently empty'**
  String get cartEmpty;

  /// No description provided for @cartAddToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get cartAddToCart;

  /// No description provided for @cartTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get cartTotal;

  /// No description provided for @cartCheckoutWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Checkout via WhatsApp'**
  String get cartCheckoutWhatsapp;

  /// No description provided for @cartContinueShopping.
  ///
  /// In en, this message translates to:
  /// **'Continue Shopping'**
  String get cartContinueShopping;

  /// No description provided for @filterPriceSale.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get filterPriceSale;

  /// No description provided for @projDetailLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get projDetailLocation;

  /// No description provided for @projDetailArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get projDetailArea;

  /// No description provided for @projDetailFloors.
  ///
  /// In en, this message translates to:
  /// **'Floors'**
  String get projDetailFloors;

  /// No description provided for @projDetailDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get projDetailDuration;

  /// No description provided for @projDetailBack.
  ///
  /// In en, this message translates to:
  /// **'Back to Projects'**
  String get projDetailBack;

  /// No description provided for @navLocation.
  ///
  /// In en, this message translates to:
  /// **'Our Location'**
  String get navLocation;

  /// No description provided for @locationSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Our Location'**
  String get locationSectionTitle;

  /// No description provided for @locationSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'d be honored to welcome you at our office'**
  String get locationSectionSubtitle;

  /// No description provided for @locationWelcome.
  ///
  /// In en, this message translates to:
  /// **'Our team is ready to meet you in person to discuss your project.'**
  String get locationWelcome;

  /// No description provided for @contactSentConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Your message has been sent. We\'ll contact you soon.'**
  String get contactSentConfirmation;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
