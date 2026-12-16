# Changelog

## 1.2.0

- Add `annotationSet` (`annotation-set`) to XenoCantoRecording with `XenoCantoAnnotationSet`, `XenoCantoAnnotation` and `XenoCantoOriginalSetMetadata` models
- Add annotation search tags to XenoCantoQuery: `annAnnotator` (`ann_ann`), `annDir`, `annFrqHigh`, `annFrqLow`, `annGen`, `annSp`, `annSsp`, `annType`, `annSex`, `annStage`, `annSince`, `annRmk`

## 1.1.8

- Read `_meta.redacted_fields` into XenoCantoRecording and add `isAudioRestricted`

## 1.1.7

- Make `loc`, `file` and `fileName` of XenoCantoRecording nullable

## 1.1.4
- Implement JSON serialization for XenoCantoRecording model

## 1.1.3

- Update enum to handle "no score" quality recordings

## 1.1.2

- Make possibly missing fields nullable

## 1.1.0

- Implement custom http.Client
- Add test using mockito and JSON snapshot response

## 1.0.0

- Initial version.