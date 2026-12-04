// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AyahsTable extends Ayahs with TableInfo<$AyahsTable, AyahRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AyahsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _surahMeta = const VerificationMeta('surah');
  @override
  late final GeneratedColumn<int> surah = GeneratedColumn<int>(
    'surah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ayahMeta = const VerificationMeta('ayah');
  @override
  late final GeneratedColumn<int> ayah = GeneratedColumn<int>(
    'ayah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pageMeta = const VerificationMeta('page');
  @override
  late final GeneratedColumn<int> page = GeneratedColumn<int>(
    'page',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _juzMeta = const VerificationMeta('juz');
  @override
  late final GeneratedColumn<int> juz = GeneratedColumn<int>(
    'juz',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ayahTextMeta = const VerificationMeta(
    'ayahText',
  );
  @override
  late final GeneratedColumn<String> ayahText = GeneratedColumn<String>(
    'ayah_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [surah, ayah, page, juz, ayahText];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ayahs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AyahRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('surah')) {
      context.handle(
        _surahMeta,
        surah.isAcceptableOrUnknown(data['surah']!, _surahMeta),
      );
    } else if (isInserting) {
      context.missing(_surahMeta);
    }
    if (data.containsKey('ayah')) {
      context.handle(
        _ayahMeta,
        ayah.isAcceptableOrUnknown(data['ayah']!, _ayahMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahMeta);
    }
    if (data.containsKey('page')) {
      context.handle(
        _pageMeta,
        page.isAcceptableOrUnknown(data['page']!, _pageMeta),
      );
    } else if (isInserting) {
      context.missing(_pageMeta);
    }
    if (data.containsKey('juz')) {
      context.handle(
        _juzMeta,
        juz.isAcceptableOrUnknown(data['juz']!, _juzMeta),
      );
    } else if (isInserting) {
      context.missing(_juzMeta);
    }
    if (data.containsKey('ayah_text')) {
      context.handle(
        _ayahTextMeta,
        ayahText.isAcceptableOrUnknown(data['ayah_text']!, _ayahTextMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahTextMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {surah, ayah};
  @override
  AyahRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AyahRow(
      surah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}surah'],
      )!,
      ayah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah'],
      )!,
      page: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page'],
      )!,
      juz: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}juz'],
      )!,
      ayahText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ayah_text'],
      )!,
    );
  }

  @override
  $AyahsTable createAlias(String alias) {
    return $AyahsTable(attachedDatabase, alias);
  }
}

class AyahRow extends DataClass implements Insertable<AyahRow> {
  final int surah;
  final int ayah;
  final int page;
  final int juz;
  final String ayahText;
  const AyahRow({
    required this.surah,
    required this.ayah,
    required this.page,
    required this.juz,
    required this.ayahText,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['surah'] = Variable<int>(surah);
    map['ayah'] = Variable<int>(ayah);
    map['page'] = Variable<int>(page);
    map['juz'] = Variable<int>(juz);
    map['ayah_text'] = Variable<String>(ayahText);
    return map;
  }

  AyahsCompanion toCompanion(bool nullToAbsent) {
    return AyahsCompanion(
      surah: Value(surah),
      ayah: Value(ayah),
      page: Value(page),
      juz: Value(juz),
      ayahText: Value(ayahText),
    );
  }

  factory AyahRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AyahRow(
      surah: serializer.fromJson<int>(json['surah']),
      ayah: serializer.fromJson<int>(json['ayah']),
      page: serializer.fromJson<int>(json['page']),
      juz: serializer.fromJson<int>(json['juz']),
      ayahText: serializer.fromJson<String>(json['ayahText']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'surah': serializer.toJson<int>(surah),
      'ayah': serializer.toJson<int>(ayah),
      'page': serializer.toJson<int>(page),
      'juz': serializer.toJson<int>(juz),
      'ayahText': serializer.toJson<String>(ayahText),
    };
  }

  AyahRow copyWith({
    int? surah,
    int? ayah,
    int? page,
    int? juz,
    String? ayahText,
  }) => AyahRow(
    surah: surah ?? this.surah,
    ayah: ayah ?? this.ayah,
    page: page ?? this.page,
    juz: juz ?? this.juz,
    ayahText: ayahText ?? this.ayahText,
  );
  AyahRow copyWithCompanion(AyahsCompanion data) {
    return AyahRow(
      surah: data.surah.present ? data.surah.value : this.surah,
      ayah: data.ayah.present ? data.ayah.value : this.ayah,
      page: data.page.present ? data.page.value : this.page,
      juz: data.juz.present ? data.juz.value : this.juz,
      ayahText: data.ayahText.present ? data.ayahText.value : this.ayahText,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AyahRow(')
          ..write('surah: $surah, ')
          ..write('ayah: $ayah, ')
          ..write('page: $page, ')
          ..write('juz: $juz, ')
          ..write('ayahText: $ayahText')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(surah, ayah, page, juz, ayahText);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AyahRow &&
          other.surah == this.surah &&
          other.ayah == this.ayah &&
          other.page == this.page &&
          other.juz == this.juz &&
          other.ayahText == this.ayahText);
}

class AyahsCompanion extends UpdateCompanion<AyahRow> {
  final Value<int> surah;
  final Value<int> ayah;
  final Value<int> page;
  final Value<int> juz;
  final Value<String> ayahText;
  final Value<int> rowid;
  const AyahsCompanion({
    this.surah = const Value.absent(),
    this.ayah = const Value.absent(),
    this.page = const Value.absent(),
    this.juz = const Value.absent(),
    this.ayahText = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AyahsCompanion.insert({
    required int surah,
    required int ayah,
    required int page,
    required int juz,
    required String ayahText,
    this.rowid = const Value.absent(),
  }) : surah = Value(surah),
       ayah = Value(ayah),
       page = Value(page),
       juz = Value(juz),
       ayahText = Value(ayahText);
  static Insertable<AyahRow> custom({
    Expression<int>? surah,
    Expression<int>? ayah,
    Expression<int>? page,
    Expression<int>? juz,
    Expression<String>? ayahText,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (surah != null) 'surah': surah,
      if (ayah != null) 'ayah': ayah,
      if (page != null) 'page': page,
      if (juz != null) 'juz': juz,
      if (ayahText != null) 'ayah_text': ayahText,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AyahsCompanion copyWith({
    Value<int>? surah,
    Value<int>? ayah,
    Value<int>? page,
    Value<int>? juz,
    Value<String>? ayahText,
    Value<int>? rowid,
  }) {
    return AyahsCompanion(
      surah: surah ?? this.surah,
      ayah: ayah ?? this.ayah,
      page: page ?? this.page,
      juz: juz ?? this.juz,
      ayahText: ayahText ?? this.ayahText,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (surah.present) {
      map['surah'] = Variable<int>(surah.value);
    }
    if (ayah.present) {
      map['ayah'] = Variable<int>(ayah.value);
    }
    if (page.present) {
      map['page'] = Variable<int>(page.value);
    }
    if (juz.present) {
      map['juz'] = Variable<int>(juz.value);
    }
    if (ayahText.present) {
      map['ayah_text'] = Variable<String>(ayahText.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AyahsCompanion(')
          ..write('surah: $surah, ')
          ..write('ayah: $ayah, ')
          ..write('page: $page, ')
          ..write('juz: $juz, ')
          ..write('ayahText: $ayahText, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SurahsTable extends Surahs with TableInfo<$SurahsTable, SurahRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SurahsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<int> number = GeneratedColumn<int>(
    'number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ayahCountMeta = const VerificationMeta(
    'ayahCount',
  );
  @override
  late final GeneratedColumn<int> ayahCount = GeneratedColumn<int>(
    'ayah_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startPageMeta = const VerificationMeta(
    'startPage',
  );
  @override
  late final GeneratedColumn<int> startPage = GeneratedColumn<int>(
    'start_page',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [number, name, ayahCount, startPage];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'surahs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SurahRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('ayah_count')) {
      context.handle(
        _ayahCountMeta,
        ayahCount.isAcceptableOrUnknown(data['ayah_count']!, _ayahCountMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahCountMeta);
    }
    if (data.containsKey('start_page')) {
      context.handle(
        _startPageMeta,
        startPage.isAcceptableOrUnknown(data['start_page']!, _startPageMeta),
      );
    } else if (isInserting) {
      context.missing(_startPageMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {number};
  @override
  SurahRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SurahRow(
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      ayahCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah_count'],
      )!,
      startPage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_page'],
      )!,
    );
  }

  @override
  $SurahsTable createAlias(String alias) {
    return $SurahsTable(attachedDatabase, alias);
  }
}

class SurahRow extends DataClass implements Insertable<SurahRow> {
  final int number;
  final String name;
  final int ayahCount;
  final int startPage;
  const SurahRow({
    required this.number,
    required this.name,
    required this.ayahCount,
    required this.startPage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['number'] = Variable<int>(number);
    map['name'] = Variable<String>(name);
    map['ayah_count'] = Variable<int>(ayahCount);
    map['start_page'] = Variable<int>(startPage);
    return map;
  }

  SurahsCompanion toCompanion(bool nullToAbsent) {
    return SurahsCompanion(
      number: Value(number),
      name: Value(name),
      ayahCount: Value(ayahCount),
      startPage: Value(startPage),
    );
  }

  factory SurahRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SurahRow(
      number: serializer.fromJson<int>(json['number']),
      name: serializer.fromJson<String>(json['name']),
      ayahCount: serializer.fromJson<int>(json['ayahCount']),
      startPage: serializer.fromJson<int>(json['startPage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'number': serializer.toJson<int>(number),
      'name': serializer.toJson<String>(name),
      'ayahCount': serializer.toJson<int>(ayahCount),
      'startPage': serializer.toJson<int>(startPage),
    };
  }

  SurahRow copyWith({
    int? number,
    String? name,
    int? ayahCount,
    int? startPage,
  }) => SurahRow(
    number: number ?? this.number,
    name: name ?? this.name,
    ayahCount: ayahCount ?? this.ayahCount,
    startPage: startPage ?? this.startPage,
  );
  SurahRow copyWithCompanion(SurahsCompanion data) {
    return SurahRow(
      number: data.number.present ? data.number.value : this.number,
      name: data.name.present ? data.name.value : this.name,
      ayahCount: data.ayahCount.present ? data.ayahCount.value : this.ayahCount,
      startPage: data.startPage.present ? data.startPage.value : this.startPage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SurahRow(')
          ..write('number: $number, ')
          ..write('name: $name, ')
          ..write('ayahCount: $ayahCount, ')
          ..write('startPage: $startPage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(number, name, ayahCount, startPage);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SurahRow &&
          other.number == this.number &&
          other.name == this.name &&
          other.ayahCount == this.ayahCount &&
          other.startPage == this.startPage);
}

class SurahsCompanion extends UpdateCompanion<SurahRow> {
  final Value<int> number;
  final Value<String> name;
  final Value<int> ayahCount;
  final Value<int> startPage;
  const SurahsCompanion({
    this.number = const Value.absent(),
    this.name = const Value.absent(),
    this.ayahCount = const Value.absent(),
    this.startPage = const Value.absent(),
  });
  SurahsCompanion.insert({
    this.number = const Value.absent(),
    required String name,
    required int ayahCount,
    required int startPage,
  }) : name = Value(name),
       ayahCount = Value(ayahCount),
       startPage = Value(startPage);
  static Insertable<SurahRow> custom({
    Expression<int>? number,
    Expression<String>? name,
    Expression<int>? ayahCount,
    Expression<int>? startPage,
  }) {
    return RawValuesInsertable({
      if (number != null) 'number': number,
      if (name != null) 'name': name,
      if (ayahCount != null) 'ayah_count': ayahCount,
      if (startPage != null) 'start_page': startPage,
    });
  }

  SurahsCompanion copyWith({
    Value<int>? number,
    Value<String>? name,
    Value<int>? ayahCount,
    Value<int>? startPage,
  }) {
    return SurahsCompanion(
      number: number ?? this.number,
      name: name ?? this.name,
      ayahCount: ayahCount ?? this.ayahCount,
      startPage: startPage ?? this.startPage,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (number.present) {
      map['number'] = Variable<int>(number.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (ayahCount.present) {
      map['ayah_count'] = Variable<int>(ayahCount.value);
    }
    if (startPage.present) {
      map['start_page'] = Variable<int>(startPage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SurahsCompanion(')
          ..write('number: $number, ')
          ..write('name: $name, ')
          ..write('ayahCount: $ayahCount, ')
          ..write('startPage: $startPage')
          ..write(')'))
        .toString();
  }
}

class $MushafPagesTable extends MushafPages
    with TableInfo<$MushafPagesTable, MushafPageRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MushafPagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pageMeta = const VerificationMeta('page');
  @override
  late final GeneratedColumn<int> page = GeneratedColumn<int>(
    'page',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _firstSurahMeta = const VerificationMeta(
    'firstSurah',
  );
  @override
  late final GeneratedColumn<int> firstSurah = GeneratedColumn<int>(
    'first_surah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _firstAyahMeta = const VerificationMeta(
    'firstAyah',
  );
  @override
  late final GeneratedColumn<int> firstAyah = GeneratedColumn<int>(
    'first_ayah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSurahMeta = const VerificationMeta(
    'lastSurah',
  );
  @override
  late final GeneratedColumn<int> lastSurah = GeneratedColumn<int>(
    'last_surah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastAyahMeta = const VerificationMeta(
    'lastAyah',
  );
  @override
  late final GeneratedColumn<int> lastAyah = GeneratedColumn<int>(
    'last_ayah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _juzMeta = const VerificationMeta('juz');
  @override
  late final GeneratedColumn<int> juz = GeneratedColumn<int>(
    'juz',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    page,
    firstSurah,
    firstAyah,
    lastSurah,
    lastAyah,
    juz,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mushaf_pages';
  @override
  VerificationContext validateIntegrity(
    Insertable<MushafPageRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('page')) {
      context.handle(
        _pageMeta,
        page.isAcceptableOrUnknown(data['page']!, _pageMeta),
      );
    }
    if (data.containsKey('first_surah')) {
      context.handle(
        _firstSurahMeta,
        firstSurah.isAcceptableOrUnknown(data['first_surah']!, _firstSurahMeta),
      );
    } else if (isInserting) {
      context.missing(_firstSurahMeta);
    }
    if (data.containsKey('first_ayah')) {
      context.handle(
        _firstAyahMeta,
        firstAyah.isAcceptableOrUnknown(data['first_ayah']!, _firstAyahMeta),
      );
    } else if (isInserting) {
      context.missing(_firstAyahMeta);
    }
    if (data.containsKey('last_surah')) {
      context.handle(
        _lastSurahMeta,
        lastSurah.isAcceptableOrUnknown(data['last_surah']!, _lastSurahMeta),
      );
    } else if (isInserting) {
      context.missing(_lastSurahMeta);
    }
    if (data.containsKey('last_ayah')) {
      context.handle(
        _lastAyahMeta,
        lastAyah.isAcceptableOrUnknown(data['last_ayah']!, _lastAyahMeta),
      );
    } else if (isInserting) {
      context.missing(_lastAyahMeta);
    }
    if (data.containsKey('juz')) {
      context.handle(
        _juzMeta,
        juz.isAcceptableOrUnknown(data['juz']!, _juzMeta),
      );
    } else if (isInserting) {
      context.missing(_juzMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {page};
  @override
  MushafPageRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MushafPageRow(
      page: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page'],
      )!,
      firstSurah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}first_surah'],
      )!,
      firstAyah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}first_ayah'],
      )!,
      lastSurah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_surah'],
      )!,
      lastAyah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_ayah'],
      )!,
      juz: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}juz'],
      )!,
    );
  }

  @override
  $MushafPagesTable createAlias(String alias) {
    return $MushafPagesTable(attachedDatabase, alias);
  }
}

class MushafPageRow extends DataClass implements Insertable<MushafPageRow> {
  final int page;
  final int firstSurah;
  final int firstAyah;
  final int lastSurah;
  final int lastAyah;
  final int juz;
  const MushafPageRow({
    required this.page,
    required this.firstSurah,
    required this.firstAyah,
    required this.lastSurah,
    required this.lastAyah,
    required this.juz,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['page'] = Variable<int>(page);
    map['first_surah'] = Variable<int>(firstSurah);
    map['first_ayah'] = Variable<int>(firstAyah);
    map['last_surah'] = Variable<int>(lastSurah);
    map['last_ayah'] = Variable<int>(lastAyah);
    map['juz'] = Variable<int>(juz);
    return map;
  }

  MushafPagesCompanion toCompanion(bool nullToAbsent) {
    return MushafPagesCompanion(
      page: Value(page),
      firstSurah: Value(firstSurah),
      firstAyah: Value(firstAyah),
      lastSurah: Value(lastSurah),
      lastAyah: Value(lastAyah),
      juz: Value(juz),
    );
  }

  factory MushafPageRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MushafPageRow(
      page: serializer.fromJson<int>(json['page']),
      firstSurah: serializer.fromJson<int>(json['firstSurah']),
      firstAyah: serializer.fromJson<int>(json['firstAyah']),
      lastSurah: serializer.fromJson<int>(json['lastSurah']),
      lastAyah: serializer.fromJson<int>(json['lastAyah']),
      juz: serializer.fromJson<int>(json['juz']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'page': serializer.toJson<int>(page),
      'firstSurah': serializer.toJson<int>(firstSurah),
      'firstAyah': serializer.toJson<int>(firstAyah),
      'lastSurah': serializer.toJson<int>(lastSurah),
      'lastAyah': serializer.toJson<int>(lastAyah),
      'juz': serializer.toJson<int>(juz),
    };
  }

  MushafPageRow copyWith({
    int? page,
    int? firstSurah,
    int? firstAyah,
    int? lastSurah,
    int? lastAyah,
    int? juz,
  }) => MushafPageRow(
    page: page ?? this.page,
    firstSurah: firstSurah ?? this.firstSurah,
    firstAyah: firstAyah ?? this.firstAyah,
    lastSurah: lastSurah ?? this.lastSurah,
    lastAyah: lastAyah ?? this.lastAyah,
    juz: juz ?? this.juz,
  );
  MushafPageRow copyWithCompanion(MushafPagesCompanion data) {
    return MushafPageRow(
      page: data.page.present ? data.page.value : this.page,
      firstSurah: data.firstSurah.present
          ? data.firstSurah.value
          : this.firstSurah,
      firstAyah: data.firstAyah.present ? data.firstAyah.value : this.firstAyah,
      lastSurah: data.lastSurah.present ? data.lastSurah.value : this.lastSurah,
      lastAyah: data.lastAyah.present ? data.lastAyah.value : this.lastAyah,
      juz: data.juz.present ? data.juz.value : this.juz,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MushafPageRow(')
          ..write('page: $page, ')
          ..write('firstSurah: $firstSurah, ')
          ..write('firstAyah: $firstAyah, ')
          ..write('lastSurah: $lastSurah, ')
          ..write('lastAyah: $lastAyah, ')
          ..write('juz: $juz')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(page, firstSurah, firstAyah, lastSurah, lastAyah, juz);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MushafPageRow &&
          other.page == this.page &&
          other.firstSurah == this.firstSurah &&
          other.firstAyah == this.firstAyah &&
          other.lastSurah == this.lastSurah &&
          other.lastAyah == this.lastAyah &&
          other.juz == this.juz);
}

class MushafPagesCompanion extends UpdateCompanion<MushafPageRow> {
  final Value<int> page;
  final Value<int> firstSurah;
  final Value<int> firstAyah;
  final Value<int> lastSurah;
  final Value<int> lastAyah;
  final Value<int> juz;
  const MushafPagesCompanion({
    this.page = const Value.absent(),
    this.firstSurah = const Value.absent(),
    this.firstAyah = const Value.absent(),
    this.lastSurah = const Value.absent(),
    this.lastAyah = const Value.absent(),
    this.juz = const Value.absent(),
  });
  MushafPagesCompanion.insert({
    this.page = const Value.absent(),
    required int firstSurah,
    required int firstAyah,
    required int lastSurah,
    required int lastAyah,
    required int juz,
  }) : firstSurah = Value(firstSurah),
       firstAyah = Value(firstAyah),
       lastSurah = Value(lastSurah),
       lastAyah = Value(lastAyah),
       juz = Value(juz);
  static Insertable<MushafPageRow> custom({
    Expression<int>? page,
    Expression<int>? firstSurah,
    Expression<int>? firstAyah,
    Expression<int>? lastSurah,
    Expression<int>? lastAyah,
    Expression<int>? juz,
  }) {
    return RawValuesInsertable({
      if (page != null) 'page': page,
      if (firstSurah != null) 'first_surah': firstSurah,
      if (firstAyah != null) 'first_ayah': firstAyah,
      if (lastSurah != null) 'last_surah': lastSurah,
      if (lastAyah != null) 'last_ayah': lastAyah,
      if (juz != null) 'juz': juz,
    });
  }

  MushafPagesCompanion copyWith({
    Value<int>? page,
    Value<int>? firstSurah,
    Value<int>? firstAyah,
    Value<int>? lastSurah,
    Value<int>? lastAyah,
    Value<int>? juz,
  }) {
    return MushafPagesCompanion(
      page: page ?? this.page,
      firstSurah: firstSurah ?? this.firstSurah,
      firstAyah: firstAyah ?? this.firstAyah,
      lastSurah: lastSurah ?? this.lastSurah,
      lastAyah: lastAyah ?? this.lastAyah,
      juz: juz ?? this.juz,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (page.present) {
      map['page'] = Variable<int>(page.value);
    }
    if (firstSurah.present) {
      map['first_surah'] = Variable<int>(firstSurah.value);
    }
    if (firstAyah.present) {
      map['first_ayah'] = Variable<int>(firstAyah.value);
    }
    if (lastSurah.present) {
      map['last_surah'] = Variable<int>(lastSurah.value);
    }
    if (lastAyah.present) {
      map['last_ayah'] = Variable<int>(lastAyah.value);
    }
    if (juz.present) {
      map['juz'] = Variable<int>(juz.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MushafPagesCompanion(')
          ..write('page: $page, ')
          ..write('firstSurah: $firstSurah, ')
          ..write('firstAyah: $firstAyah, ')
          ..write('lastSurah: $lastSurah, ')
          ..write('lastAyah: $lastAyah, ')
          ..write('juz: $juz')
          ..write(')'))
        .toString();
  }
}

class $BookmarksTable extends Bookmarks
    with TableInfo<$BookmarksTable, BookmarkRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BookmarksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pageMeta = const VerificationMeta('page');
  @override
  late final GeneratedColumn<int> page = GeneratedColumn<int>(
    'page',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [page, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bookmarks';
  @override
  VerificationContext validateIntegrity(
    Insertable<BookmarkRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('page')) {
      context.handle(
        _pageMeta,
        page.isAcceptableOrUnknown(data['page']!, _pageMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {page};
  @override
  BookmarkRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BookmarkRow(
      page: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BookmarksTable createAlias(String alias) {
    return $BookmarksTable(attachedDatabase, alias);
  }
}

class BookmarkRow extends DataClass implements Insertable<BookmarkRow> {
  final int page;
  final DateTime createdAt;
  const BookmarkRow({required this.page, required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['page'] = Variable<int>(page);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BookmarksCompanion toCompanion(bool nullToAbsent) {
    return BookmarksCompanion(page: Value(page), createdAt: Value(createdAt));
  }

  factory BookmarkRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BookmarkRow(
      page: serializer.fromJson<int>(json['page']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'page': serializer.toJson<int>(page),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BookmarkRow copyWith({int? page, DateTime? createdAt}) => BookmarkRow(
    page: page ?? this.page,
    createdAt: createdAt ?? this.createdAt,
  );
  BookmarkRow copyWithCompanion(BookmarksCompanion data) {
    return BookmarkRow(
      page: data.page.present ? data.page.value : this.page,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BookmarkRow(')
          ..write('page: $page, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(page, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BookmarkRow &&
          other.page == this.page &&
          other.createdAt == this.createdAt);
}

class BookmarksCompanion extends UpdateCompanion<BookmarkRow> {
  final Value<int> page;
  final Value<DateTime> createdAt;
  const BookmarksCompanion({
    this.page = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BookmarksCompanion.insert({
    this.page = const Value.absent(),
    required DateTime createdAt,
  }) : createdAt = Value(createdAt);
  static Insertable<BookmarkRow> custom({
    Expression<int>? page,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (page != null) 'page': page,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BookmarksCompanion copyWith({Value<int>? page, Value<DateTime>? createdAt}) {
    return BookmarksCompanion(
      page: page ?? this.page,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (page.present) {
      map['page'] = Variable<int>(page.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BookmarksCompanion(')
          ..write('page: $page, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FavouritesTable extends Favourites
    with TableInfo<$FavouritesTable, FavouriteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavouritesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _surahMeta = const VerificationMeta('surah');
  @override
  late final GeneratedColumn<int> surah = GeneratedColumn<int>(
    'surah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ayahMeta = const VerificationMeta('ayah');
  @override
  late final GeneratedColumn<int> ayah = GeneratedColumn<int>(
    'ayah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [surah, ayah];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favourites';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavouriteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('surah')) {
      context.handle(
        _surahMeta,
        surah.isAcceptableOrUnknown(data['surah']!, _surahMeta),
      );
    } else if (isInserting) {
      context.missing(_surahMeta);
    }
    if (data.containsKey('ayah')) {
      context.handle(
        _ayahMeta,
        ayah.isAcceptableOrUnknown(data['ayah']!, _ayahMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {surah, ayah};
  @override
  FavouriteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavouriteRow(
      surah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}surah'],
      )!,
      ayah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah'],
      )!,
    );
  }

  @override
  $FavouritesTable createAlias(String alias) {
    return $FavouritesTable(attachedDatabase, alias);
  }
}

class FavouriteRow extends DataClass implements Insertable<FavouriteRow> {
  final int surah;
  final int ayah;
  const FavouriteRow({required this.surah, required this.ayah});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['surah'] = Variable<int>(surah);
    map['ayah'] = Variable<int>(ayah);
    return map;
  }

  FavouritesCompanion toCompanion(bool nullToAbsent) {
    return FavouritesCompanion(surah: Value(surah), ayah: Value(ayah));
  }

  factory FavouriteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavouriteRow(
      surah: serializer.fromJson<int>(json['surah']),
      ayah: serializer.fromJson<int>(json['ayah']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'surah': serializer.toJson<int>(surah),
      'ayah': serializer.toJson<int>(ayah),
    };
  }

  FavouriteRow copyWith({int? surah, int? ayah}) =>
      FavouriteRow(surah: surah ?? this.surah, ayah: ayah ?? this.ayah);
  FavouriteRow copyWithCompanion(FavouritesCompanion data) {
    return FavouriteRow(
      surah: data.surah.present ? data.surah.value : this.surah,
      ayah: data.ayah.present ? data.ayah.value : this.ayah,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavouriteRow(')
          ..write('surah: $surah, ')
          ..write('ayah: $ayah')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(surah, ayah);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavouriteRow &&
          other.surah == this.surah &&
          other.ayah == this.ayah);
}

class FavouritesCompanion extends UpdateCompanion<FavouriteRow> {
  final Value<int> surah;
  final Value<int> ayah;
  final Value<int> rowid;
  const FavouritesCompanion({
    this.surah = const Value.absent(),
    this.ayah = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FavouritesCompanion.insert({
    required int surah,
    required int ayah,
    this.rowid = const Value.absent(),
  }) : surah = Value(surah),
       ayah = Value(ayah);
  static Insertable<FavouriteRow> custom({
    Expression<int>? surah,
    Expression<int>? ayah,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (surah != null) 'surah': surah,
      if (ayah != null) 'ayah': ayah,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FavouritesCompanion copyWith({
    Value<int>? surah,
    Value<int>? ayah,
    Value<int>? rowid,
  }) {
    return FavouritesCompanion(
      surah: surah ?? this.surah,
      ayah: ayah ?? this.ayah,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (surah.present) {
      map['surah'] = Variable<int>(surah.value);
    }
    if (ayah.present) {
      map['ayah'] = Variable<int>(ayah.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavouritesCompanion(')
          ..write('surah: $surah, ')
          ..write('ayah: $ayah, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TafsirsTable extends Tafsirs with TableInfo<$TafsirsTable, TafsirRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TafsirsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _surahMeta = const VerificationMeta('surah');
  @override
  late final GeneratedColumn<int> surah = GeneratedColumn<int>(
    'surah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ayahMeta = const VerificationMeta('ayah');
  @override
  late final GeneratedColumn<int> ayah = GeneratedColumn<int>(
    'ayah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tafsirTextMeta = const VerificationMeta(
    'tafsirText',
  );
  @override
  late final GeneratedColumn<String> tafsirText = GeneratedColumn<String>(
    'tafsir_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cachedAtMeta = const VerificationMeta(
    'cachedAt',
  );
  @override
  late final GeneratedColumn<DateTime> cachedAt = GeneratedColumn<DateTime>(
    'cached_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [surah, ayah, tafsirText, cachedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tafsirs';
  @override
  VerificationContext validateIntegrity(
    Insertable<TafsirRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('surah')) {
      context.handle(
        _surahMeta,
        surah.isAcceptableOrUnknown(data['surah']!, _surahMeta),
      );
    } else if (isInserting) {
      context.missing(_surahMeta);
    }
    if (data.containsKey('ayah')) {
      context.handle(
        _ayahMeta,
        ayah.isAcceptableOrUnknown(data['ayah']!, _ayahMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahMeta);
    }
    if (data.containsKey('tafsir_text')) {
      context.handle(
        _tafsirTextMeta,
        tafsirText.isAcceptableOrUnknown(data['tafsir_text']!, _tafsirTextMeta),
      );
    } else if (isInserting) {
      context.missing(_tafsirTextMeta);
    }
    if (data.containsKey('cached_at')) {
      context.handle(
        _cachedAtMeta,
        cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_cachedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {surah, ayah};
  @override
  TafsirRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TafsirRow(
      surah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}surah'],
      )!,
      ayah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah'],
      )!,
      tafsirText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tafsir_text'],
      )!,
      cachedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cached_at'],
      )!,
    );
  }

  @override
  $TafsirsTable createAlias(String alias) {
    return $TafsirsTable(attachedDatabase, alias);
  }
}

class TafsirRow extends DataClass implements Insertable<TafsirRow> {
  final int surah;
  final int ayah;
  final String tafsirText;
  final DateTime cachedAt;
  const TafsirRow({
    required this.surah,
    required this.ayah,
    required this.tafsirText,
    required this.cachedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['surah'] = Variable<int>(surah);
    map['ayah'] = Variable<int>(ayah);
    map['tafsir_text'] = Variable<String>(tafsirText);
    map['cached_at'] = Variable<DateTime>(cachedAt);
    return map;
  }

  TafsirsCompanion toCompanion(bool nullToAbsent) {
    return TafsirsCompanion(
      surah: Value(surah),
      ayah: Value(ayah),
      tafsirText: Value(tafsirText),
      cachedAt: Value(cachedAt),
    );
  }

  factory TafsirRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TafsirRow(
      surah: serializer.fromJson<int>(json['surah']),
      ayah: serializer.fromJson<int>(json['ayah']),
      tafsirText: serializer.fromJson<String>(json['tafsirText']),
      cachedAt: serializer.fromJson<DateTime>(json['cachedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'surah': serializer.toJson<int>(surah),
      'ayah': serializer.toJson<int>(ayah),
      'tafsirText': serializer.toJson<String>(tafsirText),
      'cachedAt': serializer.toJson<DateTime>(cachedAt),
    };
  }

  TafsirRow copyWith({
    int? surah,
    int? ayah,
    String? tafsirText,
    DateTime? cachedAt,
  }) => TafsirRow(
    surah: surah ?? this.surah,
    ayah: ayah ?? this.ayah,
    tafsirText: tafsirText ?? this.tafsirText,
    cachedAt: cachedAt ?? this.cachedAt,
  );
  TafsirRow copyWithCompanion(TafsirsCompanion data) {
    return TafsirRow(
      surah: data.surah.present ? data.surah.value : this.surah,
      ayah: data.ayah.present ? data.ayah.value : this.ayah,
      tafsirText: data.tafsirText.present
          ? data.tafsirText.value
          : this.tafsirText,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TafsirRow(')
          ..write('surah: $surah, ')
          ..write('ayah: $ayah, ')
          ..write('tafsirText: $tafsirText, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(surah, ayah, tafsirText, cachedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TafsirRow &&
          other.surah == this.surah &&
          other.ayah == this.ayah &&
          other.tafsirText == this.tafsirText &&
          other.cachedAt == this.cachedAt);
}

class TafsirsCompanion extends UpdateCompanion<TafsirRow> {
  final Value<int> surah;
  final Value<int> ayah;
  final Value<String> tafsirText;
  final Value<DateTime> cachedAt;
  final Value<int> rowid;
  const TafsirsCompanion({
    this.surah = const Value.absent(),
    this.ayah = const Value.absent(),
    this.tafsirText = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TafsirsCompanion.insert({
    required int surah,
    required int ayah,
    required String tafsirText,
    required DateTime cachedAt,
    this.rowid = const Value.absent(),
  }) : surah = Value(surah),
       ayah = Value(ayah),
       tafsirText = Value(tafsirText),
       cachedAt = Value(cachedAt);
  static Insertable<TafsirRow> custom({
    Expression<int>? surah,
    Expression<int>? ayah,
    Expression<String>? tafsirText,
    Expression<DateTime>? cachedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (surah != null) 'surah': surah,
      if (ayah != null) 'ayah': ayah,
      if (tafsirText != null) 'tafsir_text': tafsirText,
      if (cachedAt != null) 'cached_at': cachedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TafsirsCompanion copyWith({
    Value<int>? surah,
    Value<int>? ayah,
    Value<String>? tafsirText,
    Value<DateTime>? cachedAt,
    Value<int>? rowid,
  }) {
    return TafsirsCompanion(
      surah: surah ?? this.surah,
      ayah: ayah ?? this.ayah,
      tafsirText: tafsirText ?? this.tafsirText,
      cachedAt: cachedAt ?? this.cachedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (surah.present) {
      map['surah'] = Variable<int>(surah.value);
    }
    if (ayah.present) {
      map['ayah'] = Variable<int>(ayah.value);
    }
    if (tafsirText.present) {
      map['tafsir_text'] = Variable<String>(tafsirText.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<DateTime>(cachedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TafsirsCompanion(')
          ..write('surah: $surah, ')
          ..write('ayah: $ayah, ')
          ..write('tafsirText: $tafsirText, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WirdSettingsTable extends WirdSettings
    with TableInfo<$WirdSettingsTable, WirdSettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WirdSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startPageMeta = const VerificationMeta(
    'startPage',
  );
  @override
  late final GeneratedColumn<int> startPage = GeneratedColumn<int>(
    'start_page',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, mode, amount, startPage];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wird_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<WirdSettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('start_page')) {
      context.handle(
        _startPageMeta,
        startPage.isAcceptableOrUnknown(data['start_page']!, _startPageMeta),
      );
    } else if (isInserting) {
      context.missing(_startPageMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WirdSettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WirdSettingRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
      startPage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_page'],
      )!,
    );
  }

  @override
  $WirdSettingsTable createAlias(String alias) {
    return $WirdSettingsTable(attachedDatabase, alias);
  }
}

class WirdSettingRow extends DataClass implements Insertable<WirdSettingRow> {
  final int id;
  final String mode;
  final int amount;
  final int startPage;
  const WirdSettingRow({
    required this.id,
    required this.mode,
    required this.amount,
    required this.startPage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['mode'] = Variable<String>(mode);
    map['amount'] = Variable<int>(amount);
    map['start_page'] = Variable<int>(startPage);
    return map;
  }

  WirdSettingsCompanion toCompanion(bool nullToAbsent) {
    return WirdSettingsCompanion(
      id: Value(id),
      mode: Value(mode),
      amount: Value(amount),
      startPage: Value(startPage),
    );
  }

  factory WirdSettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WirdSettingRow(
      id: serializer.fromJson<int>(json['id']),
      mode: serializer.fromJson<String>(json['mode']),
      amount: serializer.fromJson<int>(json['amount']),
      startPage: serializer.fromJson<int>(json['startPage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'mode': serializer.toJson<String>(mode),
      'amount': serializer.toJson<int>(amount),
      'startPage': serializer.toJson<int>(startPage),
    };
  }

  WirdSettingRow copyWith({
    int? id,
    String? mode,
    int? amount,
    int? startPage,
  }) => WirdSettingRow(
    id: id ?? this.id,
    mode: mode ?? this.mode,
    amount: amount ?? this.amount,
    startPage: startPage ?? this.startPage,
  );
  WirdSettingRow copyWithCompanion(WirdSettingsCompanion data) {
    return WirdSettingRow(
      id: data.id.present ? data.id.value : this.id,
      mode: data.mode.present ? data.mode.value : this.mode,
      amount: data.amount.present ? data.amount.value : this.amount,
      startPage: data.startPage.present ? data.startPage.value : this.startPage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WirdSettingRow(')
          ..write('id: $id, ')
          ..write('mode: $mode, ')
          ..write('amount: $amount, ')
          ..write('startPage: $startPage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, mode, amount, startPage);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WirdSettingRow &&
          other.id == this.id &&
          other.mode == this.mode &&
          other.amount == this.amount &&
          other.startPage == this.startPage);
}

class WirdSettingsCompanion extends UpdateCompanion<WirdSettingRow> {
  final Value<int> id;
  final Value<String> mode;
  final Value<int> amount;
  final Value<int> startPage;
  const WirdSettingsCompanion({
    this.id = const Value.absent(),
    this.mode = const Value.absent(),
    this.amount = const Value.absent(),
    this.startPage = const Value.absent(),
  });
  WirdSettingsCompanion.insert({
    this.id = const Value.absent(),
    required String mode,
    required int amount,
    required int startPage,
  }) : mode = Value(mode),
       amount = Value(amount),
       startPage = Value(startPage);
  static Insertable<WirdSettingRow> custom({
    Expression<int>? id,
    Expression<String>? mode,
    Expression<int>? amount,
    Expression<int>? startPage,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mode != null) 'mode': mode,
      if (amount != null) 'amount': amount,
      if (startPage != null) 'start_page': startPage,
    });
  }

  WirdSettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? mode,
    Value<int>? amount,
    Value<int>? startPage,
  }) {
    return WirdSettingsCompanion(
      id: id ?? this.id,
      mode: mode ?? this.mode,
      amount: amount ?? this.amount,
      startPage: startPage ?? this.startPage,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (startPage.present) {
      map['start_page'] = Variable<int>(startPage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WirdSettingsCompanion(')
          ..write('id: $id, ')
          ..write('mode: $mode, ')
          ..write('amount: $amount, ')
          ..write('startPage: $startPage')
          ..write(')'))
        .toString();
  }
}

class $WirdProgressTable extends WirdProgress
    with TableInfo<$WirdProgressTable, WirdProgressRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WirdProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromPageMeta = const VerificationMeta(
    'fromPage',
  );
  @override
  late final GeneratedColumn<int> fromPage = GeneratedColumn<int>(
    'from_page',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toPageMeta = const VerificationMeta('toPage');
  @override
  late final GeneratedColumn<int> toPage = GeneratedColumn<int>(
    'to_page',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastPageReachedMeta = const VerificationMeta(
    'lastPageReached',
  );
  @override
  late final GeneratedColumn<int> lastPageReached = GeneratedColumn<int>(
    'last_page_reached',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSurahMeta = const VerificationMeta(
    'lastSurah',
  );
  @override
  late final GeneratedColumn<int> lastSurah = GeneratedColumn<int>(
    'last_surah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastAyahMeta = const VerificationMeta(
    'lastAyah',
  );
  @override
  late final GeneratedColumn<int> lastAyah = GeneratedColumn<int>(
    'last_ayah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    day,
    fromPage,
    toPage,
    lastPageReached,
    lastSurah,
    lastAyah,
    completed,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wird_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<WirdProgressRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('from_page')) {
      context.handle(
        _fromPageMeta,
        fromPage.isAcceptableOrUnknown(data['from_page']!, _fromPageMeta),
      );
    } else if (isInserting) {
      context.missing(_fromPageMeta);
    }
    if (data.containsKey('to_page')) {
      context.handle(
        _toPageMeta,
        toPage.isAcceptableOrUnknown(data['to_page']!, _toPageMeta),
      );
    } else if (isInserting) {
      context.missing(_toPageMeta);
    }
    if (data.containsKey('last_page_reached')) {
      context.handle(
        _lastPageReachedMeta,
        lastPageReached.isAcceptableOrUnknown(
          data['last_page_reached']!,
          _lastPageReachedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastPageReachedMeta);
    }
    if (data.containsKey('last_surah')) {
      context.handle(
        _lastSurahMeta,
        lastSurah.isAcceptableOrUnknown(data['last_surah']!, _lastSurahMeta),
      );
    } else if (isInserting) {
      context.missing(_lastSurahMeta);
    }
    if (data.containsKey('last_ayah')) {
      context.handle(
        _lastAyahMeta,
        lastAyah.isAcceptableOrUnknown(data['last_ayah']!, _lastAyahMeta),
      );
    } else if (isInserting) {
      context.missing(_lastAyahMeta);
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day};
  @override
  WirdProgressRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WirdProgressRow(
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      fromPage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}from_page'],
      )!,
      toPage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}to_page'],
      )!,
      lastPageReached: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_page_reached'],
      )!,
      lastSurah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_surah'],
      )!,
      lastAyah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_ayah'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $WirdProgressTable createAlias(String alias) {
    return $WirdProgressTable(attachedDatabase, alias);
  }
}

class WirdProgressRow extends DataClass implements Insertable<WirdProgressRow> {
  final String day;
  final int fromPage;
  final int toPage;
  final int lastPageReached;
  final int lastSurah;
  final int lastAyah;
  final bool completed;
  final DateTime? completedAt;
  const WirdProgressRow({
    required this.day,
    required this.fromPage,
    required this.toPage,
    required this.lastPageReached,
    required this.lastSurah,
    required this.lastAyah,
    required this.completed,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<String>(day);
    map['from_page'] = Variable<int>(fromPage);
    map['to_page'] = Variable<int>(toPage);
    map['last_page_reached'] = Variable<int>(lastPageReached);
    map['last_surah'] = Variable<int>(lastSurah);
    map['last_ayah'] = Variable<int>(lastAyah);
    map['completed'] = Variable<bool>(completed);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  WirdProgressCompanion toCompanion(bool nullToAbsent) {
    return WirdProgressCompanion(
      day: Value(day),
      fromPage: Value(fromPage),
      toPage: Value(toPage),
      lastPageReached: Value(lastPageReached),
      lastSurah: Value(lastSurah),
      lastAyah: Value(lastAyah),
      completed: Value(completed),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory WirdProgressRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WirdProgressRow(
      day: serializer.fromJson<String>(json['day']),
      fromPage: serializer.fromJson<int>(json['fromPage']),
      toPage: serializer.fromJson<int>(json['toPage']),
      lastPageReached: serializer.fromJson<int>(json['lastPageReached']),
      lastSurah: serializer.fromJson<int>(json['lastSurah']),
      lastAyah: serializer.fromJson<int>(json['lastAyah']),
      completed: serializer.fromJson<bool>(json['completed']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'day': serializer.toJson<String>(day),
      'fromPage': serializer.toJson<int>(fromPage),
      'toPage': serializer.toJson<int>(toPage),
      'lastPageReached': serializer.toJson<int>(lastPageReached),
      'lastSurah': serializer.toJson<int>(lastSurah),
      'lastAyah': serializer.toJson<int>(lastAyah),
      'completed': serializer.toJson<bool>(completed),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  WirdProgressRow copyWith({
    String? day,
    int? fromPage,
    int? toPage,
    int? lastPageReached,
    int? lastSurah,
    int? lastAyah,
    bool? completed,
    Value<DateTime?> completedAt = const Value.absent(),
  }) => WirdProgressRow(
    day: day ?? this.day,
    fromPage: fromPage ?? this.fromPage,
    toPage: toPage ?? this.toPage,
    lastPageReached: lastPageReached ?? this.lastPageReached,
    lastSurah: lastSurah ?? this.lastSurah,
    lastAyah: lastAyah ?? this.lastAyah,
    completed: completed ?? this.completed,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  WirdProgressRow copyWithCompanion(WirdProgressCompanion data) {
    return WirdProgressRow(
      day: data.day.present ? data.day.value : this.day,
      fromPage: data.fromPage.present ? data.fromPage.value : this.fromPage,
      toPage: data.toPage.present ? data.toPage.value : this.toPage,
      lastPageReached: data.lastPageReached.present
          ? data.lastPageReached.value
          : this.lastPageReached,
      lastSurah: data.lastSurah.present ? data.lastSurah.value : this.lastSurah,
      lastAyah: data.lastAyah.present ? data.lastAyah.value : this.lastAyah,
      completed: data.completed.present ? data.completed.value : this.completed,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WirdProgressRow(')
          ..write('day: $day, ')
          ..write('fromPage: $fromPage, ')
          ..write('toPage: $toPage, ')
          ..write('lastPageReached: $lastPageReached, ')
          ..write('lastSurah: $lastSurah, ')
          ..write('lastAyah: $lastAyah, ')
          ..write('completed: $completed, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    day,
    fromPage,
    toPage,
    lastPageReached,
    lastSurah,
    lastAyah,
    completed,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WirdProgressRow &&
          other.day == this.day &&
          other.fromPage == this.fromPage &&
          other.toPage == this.toPage &&
          other.lastPageReached == this.lastPageReached &&
          other.lastSurah == this.lastSurah &&
          other.lastAyah == this.lastAyah &&
          other.completed == this.completed &&
          other.completedAt == this.completedAt);
}

class WirdProgressCompanion extends UpdateCompanion<WirdProgressRow> {
  final Value<String> day;
  final Value<int> fromPage;
  final Value<int> toPage;
  final Value<int> lastPageReached;
  final Value<int> lastSurah;
  final Value<int> lastAyah;
  final Value<bool> completed;
  final Value<DateTime?> completedAt;
  final Value<int> rowid;
  const WirdProgressCompanion({
    this.day = const Value.absent(),
    this.fromPage = const Value.absent(),
    this.toPage = const Value.absent(),
    this.lastPageReached = const Value.absent(),
    this.lastSurah = const Value.absent(),
    this.lastAyah = const Value.absent(),
    this.completed = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WirdProgressCompanion.insert({
    required String day,
    required int fromPage,
    required int toPage,
    required int lastPageReached,
    required int lastSurah,
    required int lastAyah,
    this.completed = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : day = Value(day),
       fromPage = Value(fromPage),
       toPage = Value(toPage),
       lastPageReached = Value(lastPageReached),
       lastSurah = Value(lastSurah),
       lastAyah = Value(lastAyah);
  static Insertable<WirdProgressRow> custom({
    Expression<String>? day,
    Expression<int>? fromPage,
    Expression<int>? toPage,
    Expression<int>? lastPageReached,
    Expression<int>? lastSurah,
    Expression<int>? lastAyah,
    Expression<bool>? completed,
    Expression<DateTime>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (fromPage != null) 'from_page': fromPage,
      if (toPage != null) 'to_page': toPage,
      if (lastPageReached != null) 'last_page_reached': lastPageReached,
      if (lastSurah != null) 'last_surah': lastSurah,
      if (lastAyah != null) 'last_ayah': lastAyah,
      if (completed != null) 'completed': completed,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WirdProgressCompanion copyWith({
    Value<String>? day,
    Value<int>? fromPage,
    Value<int>? toPage,
    Value<int>? lastPageReached,
    Value<int>? lastSurah,
    Value<int>? lastAyah,
    Value<bool>? completed,
    Value<DateTime?>? completedAt,
    Value<int>? rowid,
  }) {
    return WirdProgressCompanion(
      day: day ?? this.day,
      fromPage: fromPage ?? this.fromPage,
      toPage: toPage ?? this.toPage,
      lastPageReached: lastPageReached ?? this.lastPageReached,
      lastSurah: lastSurah ?? this.lastSurah,
      lastAyah: lastAyah ?? this.lastAyah,
      completed: completed ?? this.completed,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (fromPage.present) {
      map['from_page'] = Variable<int>(fromPage.value);
    }
    if (toPage.present) {
      map['to_page'] = Variable<int>(toPage.value);
    }
    if (lastPageReached.present) {
      map['last_page_reached'] = Variable<int>(lastPageReached.value);
    }
    if (lastSurah.present) {
      map['last_surah'] = Variable<int>(lastSurah.value);
    }
    if (lastAyah.present) {
      map['last_ayah'] = Variable<int>(lastAyah.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WirdProgressCompanion(')
          ..write('day: $day, ')
          ..write('fromPage: $fromPage, ')
          ..write('toPage: $toPage, ')
          ..write('lastPageReached: $lastPageReached, ')
          ..write('lastSurah: $lastSurah, ')
          ..write('lastAyah: $lastAyah, ')
          ..write('completed: $completed, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AyahsTable ayahs = $AyahsTable(this);
  late final $SurahsTable surahs = $SurahsTable(this);
  late final $MushafPagesTable mushafPages = $MushafPagesTable(this);
  late final $BookmarksTable bookmarks = $BookmarksTable(this);
  late final $FavouritesTable favourites = $FavouritesTable(this);
  late final $TafsirsTable tafsirs = $TafsirsTable(this);
  late final $WirdSettingsTable wirdSettings = $WirdSettingsTable(this);
  late final $WirdProgressTable wirdProgress = $WirdProgressTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    ayahs,
    surahs,
    mushafPages,
    bookmarks,
    favourites,
    tafsirs,
    wirdSettings,
    wirdProgress,
  ];
}

typedef $$AyahsTableCreateCompanionBuilder =
    AyahsCompanion Function({
      required int surah,
      required int ayah,
      required int page,
      required int juz,
      required String ayahText,
      Value<int> rowid,
    });
typedef $$AyahsTableUpdateCompanionBuilder =
    AyahsCompanion Function({
      Value<int> surah,
      Value<int> ayah,
      Value<int> page,
      Value<int> juz,
      Value<String> ayahText,
      Value<int> rowid,
    });

class $$AyahsTableFilterComposer extends Composer<_$AppDatabase, $AyahsTable> {
  $$AyahsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayah => $composableBuilder(
    column: $table.ayah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get juz => $composableBuilder(
    column: $table.juz,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ayahText => $composableBuilder(
    column: $table.ayahText,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AyahsTableOrderingComposer
    extends Composer<_$AppDatabase, $AyahsTable> {
  $$AyahsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayah => $composableBuilder(
    column: $table.ayah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get juz => $composableBuilder(
    column: $table.juz,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ayahText => $composableBuilder(
    column: $table.ayahText,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AyahsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AyahsTable> {
  $$AyahsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get surah =>
      $composableBuilder(column: $table.surah, builder: (column) => column);

  GeneratedColumn<int> get ayah =>
      $composableBuilder(column: $table.ayah, builder: (column) => column);

  GeneratedColumn<int> get page =>
      $composableBuilder(column: $table.page, builder: (column) => column);

  GeneratedColumn<int> get juz =>
      $composableBuilder(column: $table.juz, builder: (column) => column);

  GeneratedColumn<String> get ayahText =>
      $composableBuilder(column: $table.ayahText, builder: (column) => column);
}

class $$AyahsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AyahsTable,
          AyahRow,
          $$AyahsTableFilterComposer,
          $$AyahsTableOrderingComposer,
          $$AyahsTableAnnotationComposer,
          $$AyahsTableCreateCompanionBuilder,
          $$AyahsTableUpdateCompanionBuilder,
          (AyahRow, BaseReferences<_$AppDatabase, $AyahsTable, AyahRow>),
          AyahRow,
          PrefetchHooks Function()
        > {
  $$AyahsTableTableManager(_$AppDatabase db, $AyahsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AyahsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AyahsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AyahsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> surah = const Value.absent(),
                Value<int> ayah = const Value.absent(),
                Value<int> page = const Value.absent(),
                Value<int> juz = const Value.absent(),
                Value<String> ayahText = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AyahsCompanion(
                surah: surah,
                ayah: ayah,
                page: page,
                juz: juz,
                ayahText: ayahText,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int surah,
                required int ayah,
                required int page,
                required int juz,
                required String ayahText,
                Value<int> rowid = const Value.absent(),
              }) => AyahsCompanion.insert(
                surah: surah,
                ayah: ayah,
                page: page,
                juz: juz,
                ayahText: ayahText,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AyahsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AyahsTable,
      AyahRow,
      $$AyahsTableFilterComposer,
      $$AyahsTableOrderingComposer,
      $$AyahsTableAnnotationComposer,
      $$AyahsTableCreateCompanionBuilder,
      $$AyahsTableUpdateCompanionBuilder,
      (AyahRow, BaseReferences<_$AppDatabase, $AyahsTable, AyahRow>),
      AyahRow,
      PrefetchHooks Function()
    >;
typedef $$SurahsTableCreateCompanionBuilder =
    SurahsCompanion Function({
      Value<int> number,
      required String name,
      required int ayahCount,
      required int startPage,
    });
typedef $$SurahsTableUpdateCompanionBuilder =
    SurahsCompanion Function({
      Value<int> number,
      Value<String> name,
      Value<int> ayahCount,
      Value<int> startPage,
    });

class $$SurahsTableFilterComposer
    extends Composer<_$AppDatabase, $SurahsTable> {
  $$SurahsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayahCount => $composableBuilder(
    column: $table.ayahCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startPage => $composableBuilder(
    column: $table.startPage,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SurahsTableOrderingComposer
    extends Composer<_$AppDatabase, $SurahsTable> {
  $$SurahsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayahCount => $composableBuilder(
    column: $table.ayahCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startPage => $composableBuilder(
    column: $table.startPage,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SurahsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SurahsTable> {
  $$SurahsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get ayahCount =>
      $composableBuilder(column: $table.ayahCount, builder: (column) => column);

  GeneratedColumn<int> get startPage =>
      $composableBuilder(column: $table.startPage, builder: (column) => column);
}

class $$SurahsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SurahsTable,
          SurahRow,
          $$SurahsTableFilterComposer,
          $$SurahsTableOrderingComposer,
          $$SurahsTableAnnotationComposer,
          $$SurahsTableCreateCompanionBuilder,
          $$SurahsTableUpdateCompanionBuilder,
          (SurahRow, BaseReferences<_$AppDatabase, $SurahsTable, SurahRow>),
          SurahRow,
          PrefetchHooks Function()
        > {
  $$SurahsTableTableManager(_$AppDatabase db, $SurahsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SurahsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SurahsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SurahsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> number = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> ayahCount = const Value.absent(),
                Value<int> startPage = const Value.absent(),
              }) => SurahsCompanion(
                number: number,
                name: name,
                ayahCount: ayahCount,
                startPage: startPage,
              ),
          createCompanionCallback:
              ({
                Value<int> number = const Value.absent(),
                required String name,
                required int ayahCount,
                required int startPage,
              }) => SurahsCompanion.insert(
                number: number,
                name: name,
                ayahCount: ayahCount,
                startPage: startPage,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SurahsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SurahsTable,
      SurahRow,
      $$SurahsTableFilterComposer,
      $$SurahsTableOrderingComposer,
      $$SurahsTableAnnotationComposer,
      $$SurahsTableCreateCompanionBuilder,
      $$SurahsTableUpdateCompanionBuilder,
      (SurahRow, BaseReferences<_$AppDatabase, $SurahsTable, SurahRow>),
      SurahRow,
      PrefetchHooks Function()
    >;
typedef $$MushafPagesTableCreateCompanionBuilder =
    MushafPagesCompanion Function({
      Value<int> page,
      required int firstSurah,
      required int firstAyah,
      required int lastSurah,
      required int lastAyah,
      required int juz,
    });
typedef $$MushafPagesTableUpdateCompanionBuilder =
    MushafPagesCompanion Function({
      Value<int> page,
      Value<int> firstSurah,
      Value<int> firstAyah,
      Value<int> lastSurah,
      Value<int> lastAyah,
      Value<int> juz,
    });

class $$MushafPagesTableFilterComposer
    extends Composer<_$AppDatabase, $MushafPagesTable> {
  $$MushafPagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get firstSurah => $composableBuilder(
    column: $table.firstSurah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get firstAyah => $composableBuilder(
    column: $table.firstAyah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSurah => $composableBuilder(
    column: $table.lastSurah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastAyah => $composableBuilder(
    column: $table.lastAyah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get juz => $composableBuilder(
    column: $table.juz,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MushafPagesTableOrderingComposer
    extends Composer<_$AppDatabase, $MushafPagesTable> {
  $$MushafPagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get firstSurah => $composableBuilder(
    column: $table.firstSurah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get firstAyah => $composableBuilder(
    column: $table.firstAyah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSurah => $composableBuilder(
    column: $table.lastSurah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastAyah => $composableBuilder(
    column: $table.lastAyah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get juz => $composableBuilder(
    column: $table.juz,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MushafPagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MushafPagesTable> {
  $$MushafPagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get page =>
      $composableBuilder(column: $table.page, builder: (column) => column);

  GeneratedColumn<int> get firstSurah => $composableBuilder(
    column: $table.firstSurah,
    builder: (column) => column,
  );

  GeneratedColumn<int> get firstAyah =>
      $composableBuilder(column: $table.firstAyah, builder: (column) => column);

  GeneratedColumn<int> get lastSurah =>
      $composableBuilder(column: $table.lastSurah, builder: (column) => column);

  GeneratedColumn<int> get lastAyah =>
      $composableBuilder(column: $table.lastAyah, builder: (column) => column);

  GeneratedColumn<int> get juz =>
      $composableBuilder(column: $table.juz, builder: (column) => column);
}

class $$MushafPagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MushafPagesTable,
          MushafPageRow,
          $$MushafPagesTableFilterComposer,
          $$MushafPagesTableOrderingComposer,
          $$MushafPagesTableAnnotationComposer,
          $$MushafPagesTableCreateCompanionBuilder,
          $$MushafPagesTableUpdateCompanionBuilder,
          (
            MushafPageRow,
            BaseReferences<_$AppDatabase, $MushafPagesTable, MushafPageRow>,
          ),
          MushafPageRow,
          PrefetchHooks Function()
        > {
  $$MushafPagesTableTableManager(_$AppDatabase db, $MushafPagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MushafPagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MushafPagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MushafPagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> page = const Value.absent(),
                Value<int> firstSurah = const Value.absent(),
                Value<int> firstAyah = const Value.absent(),
                Value<int> lastSurah = const Value.absent(),
                Value<int> lastAyah = const Value.absent(),
                Value<int> juz = const Value.absent(),
              }) => MushafPagesCompanion(
                page: page,
                firstSurah: firstSurah,
                firstAyah: firstAyah,
                lastSurah: lastSurah,
                lastAyah: lastAyah,
                juz: juz,
              ),
          createCompanionCallback:
              ({
                Value<int> page = const Value.absent(),
                required int firstSurah,
                required int firstAyah,
                required int lastSurah,
                required int lastAyah,
                required int juz,
              }) => MushafPagesCompanion.insert(
                page: page,
                firstSurah: firstSurah,
                firstAyah: firstAyah,
                lastSurah: lastSurah,
                lastAyah: lastAyah,
                juz: juz,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MushafPagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MushafPagesTable,
      MushafPageRow,
      $$MushafPagesTableFilterComposer,
      $$MushafPagesTableOrderingComposer,
      $$MushafPagesTableAnnotationComposer,
      $$MushafPagesTableCreateCompanionBuilder,
      $$MushafPagesTableUpdateCompanionBuilder,
      (
        MushafPageRow,
        BaseReferences<_$AppDatabase, $MushafPagesTable, MushafPageRow>,
      ),
      MushafPageRow,
      PrefetchHooks Function()
    >;
typedef $$BookmarksTableCreateCompanionBuilder =
    BookmarksCompanion Function({Value<int> page, required DateTime createdAt});
typedef $$BookmarksTableUpdateCompanionBuilder =
    BookmarksCompanion Function({Value<int> page, Value<DateTime> createdAt});

class $$BookmarksTableFilterComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BookmarksTableOrderingComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BookmarksTableAnnotationComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get page =>
      $composableBuilder(column: $table.page, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BookmarksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BookmarksTable,
          BookmarkRow,
          $$BookmarksTableFilterComposer,
          $$BookmarksTableOrderingComposer,
          $$BookmarksTableAnnotationComposer,
          $$BookmarksTableCreateCompanionBuilder,
          $$BookmarksTableUpdateCompanionBuilder,
          (
            BookmarkRow,
            BaseReferences<_$AppDatabase, $BookmarksTable, BookmarkRow>,
          ),
          BookmarkRow,
          PrefetchHooks Function()
        > {
  $$BookmarksTableTableManager(_$AppDatabase db, $BookmarksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BookmarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BookmarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BookmarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> page = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BookmarksCompanion(page: page, createdAt: createdAt),
          createCompanionCallback:
              ({
                Value<int> page = const Value.absent(),
                required DateTime createdAt,
              }) => BookmarksCompanion.insert(page: page, createdAt: createdAt),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BookmarksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BookmarksTable,
      BookmarkRow,
      $$BookmarksTableFilterComposer,
      $$BookmarksTableOrderingComposer,
      $$BookmarksTableAnnotationComposer,
      $$BookmarksTableCreateCompanionBuilder,
      $$BookmarksTableUpdateCompanionBuilder,
      (
        BookmarkRow,
        BaseReferences<_$AppDatabase, $BookmarksTable, BookmarkRow>,
      ),
      BookmarkRow,
      PrefetchHooks Function()
    >;
typedef $$FavouritesTableCreateCompanionBuilder =
    FavouritesCompanion Function({
      required int surah,
      required int ayah,
      Value<int> rowid,
    });
typedef $$FavouritesTableUpdateCompanionBuilder =
    FavouritesCompanion Function({
      Value<int> surah,
      Value<int> ayah,
      Value<int> rowid,
    });

class $$FavouritesTableFilterComposer
    extends Composer<_$AppDatabase, $FavouritesTable> {
  $$FavouritesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayah => $composableBuilder(
    column: $table.ayah,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavouritesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavouritesTable> {
  $$FavouritesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayah => $composableBuilder(
    column: $table.ayah,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavouritesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavouritesTable> {
  $$FavouritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get surah =>
      $composableBuilder(column: $table.surah, builder: (column) => column);

  GeneratedColumn<int> get ayah =>
      $composableBuilder(column: $table.ayah, builder: (column) => column);
}

class $$FavouritesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavouritesTable,
          FavouriteRow,
          $$FavouritesTableFilterComposer,
          $$FavouritesTableOrderingComposer,
          $$FavouritesTableAnnotationComposer,
          $$FavouritesTableCreateCompanionBuilder,
          $$FavouritesTableUpdateCompanionBuilder,
          (
            FavouriteRow,
            BaseReferences<_$AppDatabase, $FavouritesTable, FavouriteRow>,
          ),
          FavouriteRow,
          PrefetchHooks Function()
        > {
  $$FavouritesTableTableManager(_$AppDatabase db, $FavouritesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavouritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavouritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavouritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> surah = const Value.absent(),
                Value<int> ayah = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavouritesCompanion(surah: surah, ayah: ayah, rowid: rowid),
          createCompanionCallback:
              ({
                required int surah,
                required int ayah,
                Value<int> rowid = const Value.absent(),
              }) => FavouritesCompanion.insert(
                surah: surah,
                ayah: ayah,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavouritesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavouritesTable,
      FavouriteRow,
      $$FavouritesTableFilterComposer,
      $$FavouritesTableOrderingComposer,
      $$FavouritesTableAnnotationComposer,
      $$FavouritesTableCreateCompanionBuilder,
      $$FavouritesTableUpdateCompanionBuilder,
      (
        FavouriteRow,
        BaseReferences<_$AppDatabase, $FavouritesTable, FavouriteRow>,
      ),
      FavouriteRow,
      PrefetchHooks Function()
    >;
typedef $$TafsirsTableCreateCompanionBuilder =
    TafsirsCompanion Function({
      required int surah,
      required int ayah,
      required String tafsirText,
      required DateTime cachedAt,
      Value<int> rowid,
    });
typedef $$TafsirsTableUpdateCompanionBuilder =
    TafsirsCompanion Function({
      Value<int> surah,
      Value<int> ayah,
      Value<String> tafsirText,
      Value<DateTime> cachedAt,
      Value<int> rowid,
    });

class $$TafsirsTableFilterComposer
    extends Composer<_$AppDatabase, $TafsirsTable> {
  $$TafsirsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayah => $composableBuilder(
    column: $table.ayah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tafsirText => $composableBuilder(
    column: $table.tafsirText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TafsirsTableOrderingComposer
    extends Composer<_$AppDatabase, $TafsirsTable> {
  $$TafsirsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayah => $composableBuilder(
    column: $table.ayah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tafsirText => $composableBuilder(
    column: $table.tafsirText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TafsirsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TafsirsTable> {
  $$TafsirsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get surah =>
      $composableBuilder(column: $table.surah, builder: (column) => column);

  GeneratedColumn<int> get ayah =>
      $composableBuilder(column: $table.ayah, builder: (column) => column);

  GeneratedColumn<String> get tafsirText => $composableBuilder(
    column: $table.tafsirText,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);
}

class $$TafsirsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TafsirsTable,
          TafsirRow,
          $$TafsirsTableFilterComposer,
          $$TafsirsTableOrderingComposer,
          $$TafsirsTableAnnotationComposer,
          $$TafsirsTableCreateCompanionBuilder,
          $$TafsirsTableUpdateCompanionBuilder,
          (TafsirRow, BaseReferences<_$AppDatabase, $TafsirsTable, TafsirRow>),
          TafsirRow,
          PrefetchHooks Function()
        > {
  $$TafsirsTableTableManager(_$AppDatabase db, $TafsirsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TafsirsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TafsirsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TafsirsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> surah = const Value.absent(),
                Value<int> ayah = const Value.absent(),
                Value<String> tafsirText = const Value.absent(),
                Value<DateTime> cachedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TafsirsCompanion(
                surah: surah,
                ayah: ayah,
                tafsirText: tafsirText,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int surah,
                required int ayah,
                required String tafsirText,
                required DateTime cachedAt,
                Value<int> rowid = const Value.absent(),
              }) => TafsirsCompanion.insert(
                surah: surah,
                ayah: ayah,
                tafsirText: tafsirText,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TafsirsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TafsirsTable,
      TafsirRow,
      $$TafsirsTableFilterComposer,
      $$TafsirsTableOrderingComposer,
      $$TafsirsTableAnnotationComposer,
      $$TafsirsTableCreateCompanionBuilder,
      $$TafsirsTableUpdateCompanionBuilder,
      (TafsirRow, BaseReferences<_$AppDatabase, $TafsirsTable, TafsirRow>),
      TafsirRow,
      PrefetchHooks Function()
    >;
typedef $$WirdSettingsTableCreateCompanionBuilder =
    WirdSettingsCompanion Function({
      Value<int> id,
      required String mode,
      required int amount,
      required int startPage,
    });
typedef $$WirdSettingsTableUpdateCompanionBuilder =
    WirdSettingsCompanion Function({
      Value<int> id,
      Value<String> mode,
      Value<int> amount,
      Value<int> startPage,
    });

class $$WirdSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $WirdSettingsTable> {
  $$WirdSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startPage => $composableBuilder(
    column: $table.startPage,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WirdSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $WirdSettingsTable> {
  $$WirdSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startPage => $composableBuilder(
    column: $table.startPage,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WirdSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WirdSettingsTable> {
  $$WirdSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<int> get startPage =>
      $composableBuilder(column: $table.startPage, builder: (column) => column);
}

class $$WirdSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WirdSettingsTable,
          WirdSettingRow,
          $$WirdSettingsTableFilterComposer,
          $$WirdSettingsTableOrderingComposer,
          $$WirdSettingsTableAnnotationComposer,
          $$WirdSettingsTableCreateCompanionBuilder,
          $$WirdSettingsTableUpdateCompanionBuilder,
          (
            WirdSettingRow,
            BaseReferences<_$AppDatabase, $WirdSettingsTable, WirdSettingRow>,
          ),
          WirdSettingRow,
          PrefetchHooks Function()
        > {
  $$WirdSettingsTableTableManager(_$AppDatabase db, $WirdSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WirdSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WirdSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WirdSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<int> startPage = const Value.absent(),
              }) => WirdSettingsCompanion(
                id: id,
                mode: mode,
                amount: amount,
                startPage: startPage,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String mode,
                required int amount,
                required int startPage,
              }) => WirdSettingsCompanion.insert(
                id: id,
                mode: mode,
                amount: amount,
                startPage: startPage,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WirdSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WirdSettingsTable,
      WirdSettingRow,
      $$WirdSettingsTableFilterComposer,
      $$WirdSettingsTableOrderingComposer,
      $$WirdSettingsTableAnnotationComposer,
      $$WirdSettingsTableCreateCompanionBuilder,
      $$WirdSettingsTableUpdateCompanionBuilder,
      (
        WirdSettingRow,
        BaseReferences<_$AppDatabase, $WirdSettingsTable, WirdSettingRow>,
      ),
      WirdSettingRow,
      PrefetchHooks Function()
    >;
typedef $$WirdProgressTableCreateCompanionBuilder =
    WirdProgressCompanion Function({
      required String day,
      required int fromPage,
      required int toPage,
      required int lastPageReached,
      required int lastSurah,
      required int lastAyah,
      Value<bool> completed,
      Value<DateTime?> completedAt,
      Value<int> rowid,
    });
typedef $$WirdProgressTableUpdateCompanionBuilder =
    WirdProgressCompanion Function({
      Value<String> day,
      Value<int> fromPage,
      Value<int> toPage,
      Value<int> lastPageReached,
      Value<int> lastSurah,
      Value<int> lastAyah,
      Value<bool> completed,
      Value<DateTime?> completedAt,
      Value<int> rowid,
    });

class $$WirdProgressTableFilterComposer
    extends Composer<_$AppDatabase, $WirdProgressTable> {
  $$WirdProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fromPage => $composableBuilder(
    column: $table.fromPage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get toPage => $composableBuilder(
    column: $table.toPage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastPageReached => $composableBuilder(
    column: $table.lastPageReached,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSurah => $composableBuilder(
    column: $table.lastSurah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastAyah => $composableBuilder(
    column: $table.lastAyah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WirdProgressTableOrderingComposer
    extends Composer<_$AppDatabase, $WirdProgressTable> {
  $$WirdProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fromPage => $composableBuilder(
    column: $table.fromPage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get toPage => $composableBuilder(
    column: $table.toPage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastPageReached => $composableBuilder(
    column: $table.lastPageReached,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSurah => $composableBuilder(
    column: $table.lastSurah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastAyah => $composableBuilder(
    column: $table.lastAyah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WirdProgressTableAnnotationComposer
    extends Composer<_$AppDatabase, $WirdProgressTable> {
  $$WirdProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<int> get fromPage =>
      $composableBuilder(column: $table.fromPage, builder: (column) => column);

  GeneratedColumn<int> get toPage =>
      $composableBuilder(column: $table.toPage, builder: (column) => column);

  GeneratedColumn<int> get lastPageReached => $composableBuilder(
    column: $table.lastPageReached,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastSurah =>
      $composableBuilder(column: $table.lastSurah, builder: (column) => column);

  GeneratedColumn<int> get lastAyah =>
      $composableBuilder(column: $table.lastAyah, builder: (column) => column);

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$WirdProgressTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WirdProgressTable,
          WirdProgressRow,
          $$WirdProgressTableFilterComposer,
          $$WirdProgressTableOrderingComposer,
          $$WirdProgressTableAnnotationComposer,
          $$WirdProgressTableCreateCompanionBuilder,
          $$WirdProgressTableUpdateCompanionBuilder,
          (
            WirdProgressRow,
            BaseReferences<_$AppDatabase, $WirdProgressTable, WirdProgressRow>,
          ),
          WirdProgressRow,
          PrefetchHooks Function()
        > {
  $$WirdProgressTableTableManager(_$AppDatabase db, $WirdProgressTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WirdProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WirdProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WirdProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> day = const Value.absent(),
                Value<int> fromPage = const Value.absent(),
                Value<int> toPage = const Value.absent(),
                Value<int> lastPageReached = const Value.absent(),
                Value<int> lastSurah = const Value.absent(),
                Value<int> lastAyah = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WirdProgressCompanion(
                day: day,
                fromPage: fromPage,
                toPage: toPage,
                lastPageReached: lastPageReached,
                lastSurah: lastSurah,
                lastAyah: lastAyah,
                completed: completed,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String day,
                required int fromPage,
                required int toPage,
                required int lastPageReached,
                required int lastSurah,
                required int lastAyah,
                Value<bool> completed = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WirdProgressCompanion.insert(
                day: day,
                fromPage: fromPage,
                toPage: toPage,
                lastPageReached: lastPageReached,
                lastSurah: lastSurah,
                lastAyah: lastAyah,
                completed: completed,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WirdProgressTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WirdProgressTable,
      WirdProgressRow,
      $$WirdProgressTableFilterComposer,
      $$WirdProgressTableOrderingComposer,
      $$WirdProgressTableAnnotationComposer,
      $$WirdProgressTableCreateCompanionBuilder,
      $$WirdProgressTableUpdateCompanionBuilder,
      (
        WirdProgressRow,
        BaseReferences<_$AppDatabase, $WirdProgressTable, WirdProgressRow>,
      ),
      WirdProgressRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AyahsTableTableManager get ayahs =>
      $$AyahsTableTableManager(_db, _db.ayahs);
  $$SurahsTableTableManager get surahs =>
      $$SurahsTableTableManager(_db, _db.surahs);
  $$MushafPagesTableTableManager get mushafPages =>
      $$MushafPagesTableTableManager(_db, _db.mushafPages);
  $$BookmarksTableTableManager get bookmarks =>
      $$BookmarksTableTableManager(_db, _db.bookmarks);
  $$FavouritesTableTableManager get favourites =>
      $$FavouritesTableTableManager(_db, _db.favourites);
  $$TafsirsTableTableManager get tafsirs =>
      $$TafsirsTableTableManager(_db, _db.tafsirs);
  $$WirdSettingsTableTableManager get wirdSettings =>
      $$WirdSettingsTableTableManager(_db, _db.wirdSettings);
  $$WirdProgressTableTableManager get wirdProgress =>
      $$WirdProgressTableTableManager(_db, _db.wirdProgress);
}
