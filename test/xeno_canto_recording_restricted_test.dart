import 'package:test/test.dart';
import 'package:xeno_canto_api_dart/xeno_canto_api_dart.dart';

void main() {
  final json = <String, dynamic>{
    'id': '1', 'gen': 'Oriolus', 'sp': 'chinensis', 'ssp': '', 'grp': 'birds',
    'en': 'Black-naped Oriole', 'rec': 'r', 'cnt': 'Thailand', 'alt': '0',
    'type': 'call', 'sex': '', 'stage': '', 'method': '', 'url': 'u',
    'file': null, 'file-name': null, 'sono': <String, dynamic>{},
    'osci': <String, dynamic>{}, 'lic': 'l', 'q': 'A', 'length': '0:07',
    'date': '2026-01-01', 'uploaded': '2026-01-01', 'also': <String>[],
  };

  test('reads why fields were withheld and keeps it through toJson', () {
    final recording = XenoCantoRecording.fromJson({
      ...json,
      '_meta': {
        'redacted_fields': {'file': 'restricted_species'},
      },
    });

    expect(recording.isAudioRestricted, isTrue);
    expect(recording.toJson()['_meta'], {
      'redacted_fields': {'file': 'restricted_species'},
    });
  });

  test('is not restricted without metadata', () {
    final recording = XenoCantoRecording.fromJson(json);

    expect(recording.isAudioRestricted, isFalse);
    expect(recording.toJson().containsKey('_meta'), isFalse);
  });
}
