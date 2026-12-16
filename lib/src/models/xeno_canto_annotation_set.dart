/// Metadata of the annotation set an annotation originally belongs to.
class XenoCantoOriginalSetMetadata {
  final String? setName;
  final String? setCreator;
  final String? setOwner;
  final String? setLicense;
  final String? setUri;
  final String? setCreationDate;

  XenoCantoOriginalSetMetadata({
    this.setName,
    this.setCreator,
    this.setOwner,
    this.setLicense,
    this.setUri,
    this.setCreationDate,
  });

  factory XenoCantoOriginalSetMetadata.fromJson(Map<String, dynamic> json) {
    return XenoCantoOriginalSetMetadata(
      setName: json['set_name'],
      setCreator: json['set_creator'],
      setOwner: json['set_owner'],
      setLicense: json['set_license'],
      setUri: json['set_uri'],
      setCreationDate: json['set_creation_date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'set_name': setName,
      'set_creator': setCreator,
      'set_owner': setOwner,
      'set_license': setLicense,
      'set_uri': setUri,
      'set_creation_date': setCreationDate,
    };
  }
}

/// A single annotation (a time/frequency box) within a recording.
class XenoCantoAnnotation {
  final int? annotationXcId;

  /// catalogue number of the annotated recording
  final String? xcNr;
  final String? scientificName;
  final String? annotator;

  /// start of the annotation in seconds
  final double? startTime;

  /// end of the annotation in seconds
  final double? endTime;

  /// upper frequency bound in Hz
  final double? frequencyHigh;

  /// lower frequency bound in Hz
  final double? frequencyLow;
  final String? soundType;
  final String? sex;
  final String? lifeStage;
  final String? annotationRemarks;
  final XenoCantoOriginalSetMetadata? originalSetMetadata;

  XenoCantoAnnotation({
    this.annotationXcId,
    this.xcNr,
    this.scientificName,
    this.annotator,
    this.startTime,
    this.endTime,
    this.frequencyHigh,
    this.frequencyLow,
    this.soundType,
    this.sex,
    this.lifeStage,
    this.annotationRemarks,
    this.originalSetMetadata,
  });

  factory XenoCantoAnnotation.fromJson(Map<String, dynamic> json) {
    final meta = json['original_set_metadata'];
    return XenoCantoAnnotation(
      annotationXcId: (json['annotation_xc_id'] as num?)?.toInt(),
      xcNr: json['xc_nr']?.toString(),
      scientificName: json['scientific_name'],
      annotator: json['annotator'],
      startTime: (json['start_time'] as num?)?.toDouble(),
      endTime: (json['end_time'] as num?)?.toDouble(),
      frequencyHigh: (json['frequency_high'] as num?)?.toDouble(),
      frequencyLow: (json['frequency_low'] as num?)?.toDouble(),
      soundType: json['sound_type'],
      sex: json['sex'],
      lifeStage: json['life_stage'],
      annotationRemarks: json['annotation_remarks'],
      originalSetMetadata: meta == null
          ? null
          : XenoCantoOriginalSetMetadata.fromJson(
              Map<String, dynamic>.from(meta)),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'annotation_xc_id': annotationXcId,
      'xc_nr': xcNr,
      'scientific_name': scientificName,
      'annotator': annotator,
      'start_time': startTime,
      'end_time': endTime,
      'frequency_high': frequencyHigh,
      'frequency_low': frequencyLow,
      'sound_type': soundType,
      'sex': sex,
      'life_stage': lifeStage,
      'annotation_remarks': annotationRemarks,
      'original_set_metadata': originalSetMetadata?.toJson(),
    };
  }
}

/// The annotation set attached to a recording (`annotation-set`).
class XenoCantoAnnotationSet {
  final String? setName;
  final String? setCreator;
  final String? setCreationDate;
  final String? setRemarks;
  final List<XenoCantoAnnotation> annotations;

  XenoCantoAnnotationSet({
    this.setName,
    this.setCreator,
    this.setCreationDate,
    this.setRemarks,
    this.annotations = const [],
  });

  factory XenoCantoAnnotationSet.fromJson(Map<String, dynamic> json) {
    return XenoCantoAnnotationSet(
      setName: json['set_name'],
      setCreator: json['set_creator'],
      setCreationDate: json['set_creation_date'],
      setRemarks: json['set_remarks'],
      annotations: ((json['annotations'] as List?) ?? const [])
          .map((e) =>
              XenoCantoAnnotation.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'set_name': setName,
      'set_creator': setCreator,
      'set_creation_date': setCreationDate,
      'set_remarks': setRemarks,
      'annotations': annotations.map((e) => e.toJson()).toList(),
    };
  }
}
