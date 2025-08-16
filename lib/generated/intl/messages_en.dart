// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "about": MessageLookupByLibrary.simpleMessage("About"),
        "appTitle": MessageLookupByLibrary.simpleMessage("Notes Reminder"),
        "audioNote": MessageLookupByLibrary.simpleMessage("Audio"),
        "darkMode": MessageLookupByLibrary.simpleMessage("Dark Mode"),
        "enterNoteTitle":
            MessageLookupByLibrary.simpleMessage("Enter note title"),
        "language": MessageLookupByLibrary.simpleMessage("Language"),
        "lightMode": MessageLookupByLibrary.simpleMessage("Light Mode"),
        "micPermissionDenied": MessageLookupByLibrary.simpleMessage(
            "Microphone permission denied"),
        "noteAudioTitle":
            MessageLookupByLibrary.simpleMessage("🎙️ Audio Note"),
        "noteTextTitle": MessageLookupByLibrary.simpleMessage("✏️ Text Note"),
        "noteVideoTitle": MessageLookupByLibrary.simpleMessage("🎥 Video Note"),
        "notesPlaceholder": MessageLookupByLibrary.simpleMessage(
            "📒 Notes will be displayed here soon"),
        "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
        "recordVideo": MessageLookupByLibrary.simpleMessage("Record Video"),
        "searchPressed":
            MessageLookupByLibrary.simpleMessage("Search button pressed"),
        "textNote": MessageLookupByLibrary.simpleMessage("Text"),
        "textNoteHint":
            MessageLookupByLibrary.simpleMessage("Enter your note here..."),
        "videoNote": MessageLookupByLibrary.simpleMessage("Video")
      };
}
