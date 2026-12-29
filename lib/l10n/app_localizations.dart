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
  /// **'Six stages, consultation to handover.'**
  String get processSubtitle;

  /// No description provided for @step1Title.
  ///
  /// In en, this message translates to:
  /// **'Consultation'**
  String get step1Title;

  /// No description provided for @step1Desc.
  ///
  /// In en, this message translates to:
  /// **'We hear your idea and define requirements and budget.'**
  String get step1Desc;

  /// No description provided for @step2Title.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get step2Title;

  /// No description provided for @step2Desc.
  ///
  /// In en, this message translates to:
  /// **'Site, soil, feasibility and cost estimation study.'**
  String get step2Desc;

  /// No description provided for @step3Title.
  ///
  /// In en, this message translates to:
  /// **'Design'**
  String get step3Title;

  /// No description provided for @step3Desc.
  ///
  /// In en, this message translates to:
  /// **'Approved architectural and structural plans.'**
  String get step3Desc;

  /// No description provided for @step4Title.
  ///
  /// In en, this message translates to:
  /// **'Supervision'**
  String get step4Title;

  /// No description provided for @step4Desc.
  ///
  /// In en, this message translates to:
  /// **'Daily engineering supervision of quality and schedule.'**
  String get step4Desc;

  /// No description provided for @step5Title.
  ///
  /// In en, this message translates to:
  /// **'Execution'**
  String get step5Title;

  /// No description provided for @step5Desc.
  ///
  /// In en, this message translates to:
  /// **'Construction by our own team and equipment.'**
  String get step5Desc;

  /// No description provided for @step6Title.
  ///
  /// In en, this message translates to:
  /// **'Handover'**
  String get step6Title;

  /// No description provided for @step6Desc.
  ///
  /// In en, this message translates to:
  /// **'Final delivery with warranty and technical follow-up.'**
  String get step6Desc;

  /// No description provided for @servicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Our Services'**
  String get servicesTitle;

  /// No description provided for @servicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From construction and restoration to finishing and equipment.'**
  String get servicesSubtitle;

  /// No description provided for @servicesPrev.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get servicesPrev;

  /// No description provided for @servicesNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get servicesNext;

  /// No description provided for @svcBuildTitle.
  ///
  /// In en, this message translates to:
  /// **'Construction'**
  String get svcBuildTitle;

  /// No description provided for @svcVillasTitle.
  ///
  /// In en, this message translates to:
  /// **'Villas'**
  String get svcVillasTitle;

  /// No description provided for @svcVillasDesc.
  ///
  /// In en, this message translates to:
  /// **'Luxury residential villas with modern design and high engineering standards.'**
  String get svcVillasDesc;

  /// No description provided for @svcBuildingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Buildings'**
  String get svcBuildingsTitle;

  /// No description provided for @svcBuildingsDesc.
  ///
  /// In en, this message translates to:
  /// **'Multi-story residential and commercial buildings, groundwork to handover.'**
  String get svcBuildingsDesc;

  /// No description provided for @svcTowersTitle.
  ///
  /// In en, this message translates to:
  /// **'Towers'**
  String get svcTowersTitle;

  /// No description provided for @svcTowersDesc.
  ///
  /// In en, this message translates to:
  /// **'High-rise towers with advanced structural systems and full project management.'**
  String get svcTowersDesc;

  /// No description provided for @svcRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Reinforcement & Restoration'**
  String get svcRestoreTitle;

  /// No description provided for @svcReinforceTitle.
  ///
  /// In en, this message translates to:
  /// **'Structural Reinforcement'**
  String get svcReinforceTitle;

  /// No description provided for @svcReinforceDesc.
  ///
  /// In en, this message translates to:
  /// **'Strengthening columns, beams and foundations with steel jackets and carbon fiber.'**
  String get svcReinforceDesc;

  /// No description provided for @svcRenovateTitle.
  ///
  /// In en, this message translates to:
  /// **'Restoration'**
  String get svcRenovateTitle;

  /// No description provided for @svcRenovateDesc.
  ///
  /// In en, this message translates to:
  /// **'Rehabilitating old buildings and treating cracks and moisture.'**
  String get svcRenovateDesc;

  /// No description provided for @svcFinishTitle.
  ///
  /// In en, this message translates to:
  /// **'Finishing'**
  String get svcFinishTitle;

  /// No description provided for @svcFinishInTitle.
  ///
  /// In en, this message translates to:
  /// **'Interior Finishing'**
  String get svcFinishInTitle;

  /// No description provided for @svcFinishInDesc.
  ///
  /// In en, this message translates to:
  /// **'Floors, walls, gypsum ceilings, lighting and fittings with a luxury touch.'**
  String get svcFinishInDesc;

  /// No description provided for @svcFinishOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Exterior Finishing'**
  String get svcFinishOutTitle;

  /// No description provided for @svcFinishOutDesc.
  ///
  /// In en, this message translates to:
  /// **'Stone facades, modern cladding, and thermal and water insulation.'**
  String get svcFinishOutDesc;

  /// No description provided for @svcCuttingTitle.
  ///
  /// In en, this message translates to:
  /// **'Concrete Cutting'**
  String get svcCuttingTitle;

  /// No description provided for @svcCuttingDesc.
  ///
  /// In en, this message translates to:
  /// **'Precise cutting of concrete walls and slabs, and openings for doors, windows and utilities without demolition.'**
  String get svcCuttingDesc;

  /// No description provided for @svcEquipTitle.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get svcEquipTitle;

  /// No description provided for @svcRentTitle.
  ///
  /// In en, this message translates to:
  /// **'Rental'**
  String get svcRentTitle;

  /// No description provided for @svcRentDesc.
  ///
  /// In en, this message translates to:
  /// **'Generators, cranes and construction equipment for daily and monthly rental.'**
  String get svcRentDesc;

  /// No description provided for @svcSaleTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get svcSaleTitle;

  /// No description provided for @svcSaleDesc.
  ///
  /// In en, this message translates to:
  /// **'New and used electric, diesel and gasoline equipment in excellent condition.'**
  String get svcSaleDesc;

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

  /// No description provided for @contactDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct Contact'**
  String get contactDirect;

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

  /// No description provided for @estimatorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your project specs and see the estimated cost instantly.'**
  String get estimatorSubtitle;

  /// No description provided for @estSecType.
  ///
  /// In en, this message translates to:
  /// **'Project Type'**
  String get estSecType;

  /// No description provided for @estSecFloors.
  ///
  /// In en, this message translates to:
  /// **'Number of Floors'**
  String get estSecFloors;

  /// No description provided for @estSecArea.
  ///
  /// In en, this message translates to:
  /// **'Floor Area'**
  String get estSecArea;

  /// No description provided for @estSecFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish Level'**
  String get estSecFinish;

  /// No description provided for @estSecExtras.
  ///
  /// In en, this message translates to:
  /// **'Luxury & Extras'**
  String get estSecExtras;

  /// No description provided for @estAreaHint.
  ///
  /// In en, this message translates to:
  /// **'Area of a single floor'**
  String get estAreaHint;

  /// No description provided for @estExtrasHint.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get estExtrasHint;

  /// No description provided for @estAreaUnit.
  ///
  /// In en, this message translates to:
  /// **'m²'**
  String get estAreaUnit;

  /// No description provided for @estFloorsUnit.
  ///
  /// In en, this message translates to:
  /// **'floors'**
  String get estFloorsUnit;

  /// No description provided for @estPerSqm.
  ///
  /// In en, this message translates to:
  /// **'/ m²'**
  String get estPerSqm;

  /// No description provided for @estPerFloor.
  ///
  /// In en, this message translates to:
  /// **'/ floor'**
  String get estPerFloor;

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

  /// No description provided for @estVillaDesc.
  ///
  /// In en, this message translates to:
  /// **'Private residence with independent design and full privacy.'**
  String get estVillaDesc;

  /// No description provided for @estBuildingDesc.
  ///
  /// In en, this message translates to:
  /// **'Multi-story residential or commercial.'**
  String get estBuildingDesc;

  /// No description provided for @estTowerDesc.
  ///
  /// In en, this message translates to:
  /// **'High-rise projects with advanced structural systems.'**
  String get estTowerDesc;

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

  /// No description provided for @estEco1.
  ///
  /// In en, this message translates to:
  /// **'Local ceramic tiles'**
  String get estEco1;

  /// No description provided for @estEco2.
  ///
  /// In en, this message translates to:
  /// **'Plastic paint and standard ceilings'**
  String get estEco2;

  /// No description provided for @estEco3.
  ///
  /// In en, this message translates to:
  /// **'MDF doors and aluminum windows'**
  String get estEco3;

  /// No description provided for @estEco4.
  ///
  /// In en, this message translates to:
  /// **'Basic sanitary ware and installations'**
  String get estEco4;

  /// No description provided for @estStd1.
  ///
  /// In en, this message translates to:
  /// **'Imported porcelain'**
  String get estStd1;

  /// No description provided for @estStd2.
  ///
  /// In en, this message translates to:
  /// **'Gypsum decor and spot lighting'**
  String get estStd2;

  /// No description provided for @estStd3.
  ///
  /// In en, this message translates to:
  /// **'Solid wood doors and insulated aluminum windows'**
  String get estStd3;

  /// No description provided for @estStd4.
  ///
  /// In en, this message translates to:
  /// **'Mid-range sanitary ware and kitchen'**
  String get estStd4;

  /// No description provided for @estLux1.
  ///
  /// In en, this message translates to:
  /// **'Natural marble and stone'**
  String get estLux1;

  /// No description provided for @estLux2.
  ///
  /// In en, this message translates to:
  /// **'Gypsum ceilings with hidden lighting and interior design'**
  String get estLux2;

  /// No description provided for @estLux3.
  ///
  /// In en, this message translates to:
  /// **'Walnut wood, armored doors and double-glazed windows'**
  String get estLux3;

  /// No description provided for @estLux4.
  ///
  /// In en, this message translates to:
  /// **'International brand sanitary ware, lighting and kitchen'**
  String get estLux4;

  /// No description provided for @estXBasement.
  ///
  /// In en, this message translates to:
  /// **'Basement'**
  String get estXBasement;

  /// No description provided for @estXPool.
  ///
  /// In en, this message translates to:
  /// **'Swimming Pool'**
  String get estXPool;

  /// No description provided for @estXLandscaping.
  ///
  /// In en, this message translates to:
  /// **'Garden & Landscaping'**
  String get estXLandscaping;

  /// No description provided for @estXWall.
  ///
  /// In en, this message translates to:
  /// **'Boundary Wall & Main Gate'**
  String get estXWall;

  /// No description provided for @estXElevator.
  ///
  /// In en, this message translates to:
  /// **'Elevator'**
  String get estXElevator;

  /// No description provided for @estXAc.
  ///
  /// In en, this message translates to:
  /// **'Central Air Conditioning'**
  String get estXAc;

  /// No description provided for @estXHeating.
  ///
  /// In en, this message translates to:
  /// **'Underfloor Heating'**
  String get estXHeating;

  /// No description provided for @estXSmart.
  ///
  /// In en, this message translates to:
  /// **'Smart Home System'**
  String get estXSmart;

  /// No description provided for @estXSolar.
  ///
  /// In en, this message translates to:
  /// **'Solar Power'**
  String get estXSolar;

  /// No description provided for @estXSecurity.
  ///
  /// In en, this message translates to:
  /// **'Cameras & Security System'**
  String get estXSecurity;

  /// No description provided for @estResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Estimated Cost'**
  String get estResultTitle;

  /// No description provided for @estResultNote.
  ///
  /// In en, this message translates to:
  /// **'Initial estimate with a ±15% margin. Final price is set after site and plan study.'**
  String get estResultNote;

  /// No description provided for @estTotalArea.
  ///
  /// In en, this message translates to:
  /// **'Total Area'**
  String get estTotalArea;

  /// No description provided for @estRate.
  ///
  /// In en, this message translates to:
  /// **'Price per m²'**
  String get estRate;

  /// No description provided for @estBaseCost.
  ///
  /// In en, this message translates to:
  /// **'Construction Cost'**
  String get estBaseCost;

  /// No description provided for @estExtrasCost.
  ///
  /// In en, this message translates to:
  /// **'Extras'**
  String get estExtrasCost;

  /// No description provided for @estWhatsappCta.
  ///
  /// In en, this message translates to:
  /// **'Request an Accurate Quote'**
  String get estWhatsappCta;

  /// No description provided for @estQuoteShort.
  ///
  /// In en, this message translates to:
  /// **'Request Quote'**
  String get estQuoteShort;

  /// No description provided for @estWaIntro.
  ///
  /// In en, this message translates to:
  /// **'Hello, I would like a quote for a project with the following specs:'**
  String get estWaIntro;

  /// No description provided for @adminPricingTitle.
  ///
  /// In en, this message translates to:
  /// **'Estimator Pricing (USD)'**
  String get adminPricingTitle;

  /// No description provided for @adminPricingRateHint.
  ///
  /// In en, this message translates to:
  /// **'Price per m²'**
  String get adminPricingRateHint;

  /// No description provided for @adminPricingSave.
  ///
  /// In en, this message translates to:
  /// **'Save Pricing'**
  String get adminPricingSave;

  /// No description provided for @adminSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get adminSaved;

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

  /// No description provided for @projectsPageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From concept to handover — here\'s some of what we\'ve built.'**
  String get projectsPageSubtitle;

  /// No description provided for @catalogRentBadge.
  ///
  /// In en, this message translates to:
  /// **'For Rent'**
  String get catalogRentBadge;

  /// No description provided for @catalogSaleBadge.
  ///
  /// In en, this message translates to:
  /// **'For Sale'**
  String get catalogSaleBadge;

  /// No description provided for @catalogSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search equipment...'**
  String get catalogSearchHint;

  /// No description provided for @catalogSortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get catalogSortNewest;

  /// No description provided for @catalogSortPriceLow.
  ///
  /// In en, this message translates to:
  /// **'Price: Low to High'**
  String get catalogSortPriceLow;

  /// No description provided for @catalogSortPriceHigh.
  ///
  /// In en, this message translates to:
  /// **'Price: High to Low'**
  String get catalogSortPriceHigh;

  /// No description provided for @catalogResults.
  ///
  /// In en, this message translates to:
  /// **'{count} results'**
  String catalogResults(int count);

  /// No description provided for @catalogClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get catalogClearFilters;

  /// No description provided for @catalogNotFound.
  ///
  /// In en, this message translates to:
  /// **'Product not found'**
  String get catalogNotFound;

  /// No description provided for @catalogBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get catalogBack;

  /// No description provided for @catalogSpecs.
  ///
  /// In en, this message translates to:
  /// **'Specifications'**
  String get catalogSpecs;

  /// No description provided for @catalogQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get catalogQuantity;

  /// No description provided for @catalogDays.
  ///
  /// In en, this message translates to:
  /// **'Number of days'**
  String get catalogDays;

  /// No description provided for @cartDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get cartDays;

  /// No description provided for @cartAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to cart'**
  String get cartAdded;

  /// No description provided for @projCatVilla.
  ///
  /// In en, this message translates to:
  /// **'Villa'**
  String get projCatVilla;

  /// No description provided for @projCatBuilding.
  ///
  /// In en, this message translates to:
  /// **'Building'**
  String get projCatBuilding;

  /// No description provided for @projCatTower.
  ///
  /// In en, this message translates to:
  /// **'Tower'**
  String get projCatTower;

  /// No description provided for @projCatCommercial.
  ///
  /// In en, this message translates to:
  /// **'Commercial'**
  String get projCatCommercial;

  /// No description provided for @projStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get projStatusCompleted;

  /// No description provided for @projStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get projStatusInProgress;

  /// No description provided for @projViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get projViewDetails;

  /// No description provided for @projViewAll.
  ///
  /// In en, this message translates to:
  /// **'All Projects'**
  String get projViewAll;

  /// No description provided for @projNoResults.
  ///
  /// In en, this message translates to:
  /// **'No projects match this filter'**
  String get projNoResults;

  /// No description provided for @projNotFound.
  ///
  /// In en, this message translates to:
  /// **'Project not found'**
  String get projNotFound;

  /// No description provided for @projRelated.
  ///
  /// In en, this message translates to:
  /// **'Related Projects'**
  String get projRelated;

  /// No description provided for @projCtaTitle.
  ///
  /// In en, this message translates to:
  /// **'Have a similar project?'**
  String get projCtaTitle;

  /// No description provided for @projCtaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Estimate your project cost in minutes.'**
  String get projCtaSubtitle;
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
