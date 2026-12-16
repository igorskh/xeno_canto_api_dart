import 'package:test/test.dart';
import 'package:xeno_canto_api_dart/xeno_canto_api_dart.dart';

void main() {
  queryTests();
  final base = <String, dynamic>{
    'id': '1', 'gen': 'Troglodytes', 'sp': 'troglodytes', 'ssp': '',
    'grp': 'birds', 'en': 'Eurasian Wren', 'rec': 'r', 'cnt': 'Spain',
    'alt': '0', 'type': 'song', 'sex': '', 'stage': '', 'method': '',
    'url': 'u', 'file': 'f', 'file-name': 'n', 'sono': <String, dynamic>{},
    'osci': <String, dynamic>{}, 'lic': 'l', 'q': 'A', 'length': '0:07',
    'date': '2026-01-01', 'uploaded': '2026-01-01', 'also': <String>[],
  };

  test('parses annotation-set and round-trips through toJson', () {
    final set = {
      'set_name': 'Annotation set for XC1',
      'set_creator': 'W.P. Vellinga',
      'set_creation_date': '2026-03-18 00:00:00',
      'set_remarks': 'remarks',
      'annotations': [
        {
          'annotation_xc_id': 1,
          'xc_nr': '1',
          'scientific_name': 'Troglodytes troglodytes',
          'annotator': 'W.P. Vellinga',
          'start_time': 0.27,
          'end_time': 3,
          'frequency_high': 10204,
          'frequency_low': 2551,
          'sound_type': 'song',
          'sex': null,
          'life_stage': null,
          'annotation_remarks': 'rain',
          'original_set_metadata': {
            'set_name': 'Demo',
            'set_creator': 'W.P. Vellinga',
            'set_owner': 'W.P. Vellinga',
            'set_license': 'CC-BY-NC-4.0',
            'set_uri': 'https://xeno-canto.org/annotation/set/1',
            'set_creation_date': '2026-03-01 00:00:00',
          },
        },
      ],
    };
    final rec = XenoCantoRecording.fromJson({...base, 'annotation-set': set});
    final a = rec.annotationSet!.annotations.single;

    expect(rec.annotationSet!.setCreator, 'W.P. Vellinga');
    expect(a.startTime, 0.27);
    expect(a.endTime, 3.0);
    expect(a.frequencyHigh, 10204.0);
    expect(a.sex, isNull);
    expect(a.originalSetMetadata!.setLicense, 'CC-BY-NC-4.0');
    expect(rec.toJson()['annotation-set'], set);
  });

  test('annotationSet is null when absent', () {
    final rec = XenoCantoRecording.fromJson(base);
    expect(rec.annotationSet, isNull);
    expect(rec.toJson().containsKey('annotation-set'), isFalse);
  });

  test('empty list or null annotation-set means none', () {
    for (final v in [<dynamic>[], null]) {
      final rec = XenoCantoRecording.fromJson({...base, 'annotation-set': v});
      expect(rec.annotationSet, isNull);
    }
  });
}

void queryTests() {
  test('builds annotation search tags', () {
    final q = XenoCantoQuery(
      sp: 'troglodytes',
      annAnnotator: 'W.P. Vellinga',
      annDir: '42',
      annFrqLow: '>2000',
      annFrqHigh: '<4000',
      annGen: 'Troglodytes',
      annSp: 'troglodytes',
      annSsp: 'x',
      annType: XenoCantoType.song,
      annSex: XenoCantoSex.male,
      annStage: XenoCantoStage.adult,
      annSince: '31',
      annRmk: 'rain',
    ).asQueryString();
    expect(
      q,
      'sp:"troglodytes"+ann_ann:"W.P. Vellinga"+ann_dir:"42"'
      '+ann_frq_high:"<4000"+ann_frq_low:">2000"+ann_gen:"Troglodytes"'
      '+ann_sp:"troglodytes"+ann_ssp:"x"+ann_type:"song"+ann_sex:"male"'
      '+ann_stage:"adult"+ann_since:"31"+ann_rmk:"rain"',
    );
  });
}
