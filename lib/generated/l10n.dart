// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Notes Reminder`
  String get appTitle {
    return Intl.message(
      'Notes Reminder',
      name: 'appTitle',
      desc: '',
      args: [],
    );
  }

  /// `Dark Mode`
  String get darkMode {
    return Intl.message(
      'Dark Mode',
      name: 'darkMode',
      desc: '',
      args: [],
    );
  }

  /// `Light Mode`
  String get lightMode {
    return Intl.message(
      'Light Mode',
      name: 'lightMode',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get language {
    return Intl.message(
      'Language',
      name: 'language',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get about {
    return Intl.message(
      'About',
      name: 'about',
      desc: '',
      args: [],
    );
  }

  /// `Search button pressed`
  String get searchPressed {
    return Intl.message(
      'Search button pressed',
      name: 'searchPressed',
      desc: '',
      args: [],
    );
  }

  /// `📒 Notes will be displayed here soon`
  String get notesPlaceholder {
    return Intl.message(
      '📒 Notes will be displayed here soon',
      name: 'notesPlaceholder',
      desc: '',
      args: [],
    );
  }

  /// `✏️ Text Note`
  String get noteTextTitle {
    return Intl.message(
      '✏️ Text Note',
      name: 'noteTextTitle',
      desc: '',
      args: [],
    );
  }

  /// `🎥 Video Note`
  String get noteVideoTitle {
    return Intl.message(
      '🎥 Video Note',
      name: 'noteVideoTitle',
      desc: '',
      args: [],
    );
  }

  /// `🎙️ Audio Note`
  String get noteAudioTitle {
    return Intl.message(
      '🎙️ Audio Note',
      name: 'noteAudioTitle',
      desc: '',
      args: [],
    );
  }

  /// `Text`
  String get textNote {
    return Intl.message(
      'Text',
      name: 'textNote',
      desc: '',
      args: [],
    );
  }

  /// `Video`
  String get videoNote {
    return Intl.message(
      'Video',
      name: 'videoNote',
      desc: '',
      args: [],
    );
  }

  /// `Audio`
  String get audioNote {
    return Intl.message(
      'Audio',
      name: 'audioNote',
      desc: '',
      args: [],
    );
  }

  /// `Enter your note here...`
  String get textNoteHint {
    return Intl.message(
      'Enter your note here...',
      name: 'textNoteHint',
      desc: '',
      args: [],
    );
  }

  /// `Record Video`
  String get recordVideo {
    return Intl.message(
      'Record Video',
      name: 'recordVideo',
      desc: '',
      args: [],
    );
  }

  /// `Enter note title`
  String get enterNoteTitle {
    return Intl.message(
      'Enter note title',
      name: 'enterNoteTitle',
      desc: '',
      args: [],
    );
  }

  /// `Microphone permission denied`
  String get micPermissionDenied {
    return Intl.message(
      'Microphone permission denied',
      name: 'micPermissionDenied',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
