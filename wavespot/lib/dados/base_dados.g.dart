// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_dados.dart';

// ignore_for_file: type=lint
class $PraiasTable extends Praias with TableInfo<$PraiasTable, LinhaPraia> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PraiasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoPraia, String> tipo =
      GeneratedColumn<String>(
        'tipo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TipoPraia>($PraiasTable.$convertertipo);
  static const VerificationMeta _classeDeQualidadeMeta = const VerificationMeta(
    'classeDeQualidade',
  );
  @override
  late final GeneratedColumn<String> classeDeQualidade =
      GeneratedColumn<String>(
        'classe_de_qualidade',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<double> rating = GeneratedColumn<double>(
    'rating',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _votosMeta = const VerificationMeta('votos');
  @override
  late final GeneratedColumn<int> votos = GeneratedColumn<int>(
    'votos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _placeIdMeta = const VerificationMeta(
    'placeId',
  );
  @override
  late final GeneratedColumn<String> placeId = GeneratedColumn<String>(
    'place_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beachScoreMeta = const VerificationMeta(
    'beachScore',
  );
  @override
  late final GeneratedColumn<double> beachScore = GeneratedColumn<double>(
    'beach_score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _porConfirmarMeta = const VerificationMeta(
    'porConfirmar',
  );
  @override
  late final GeneratedColumn<bool> porConfirmar = GeneratedColumn<bool>(
    'por_confirmar',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("por_confirmar" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nome,
    latitude,
    longitude,
    tipo,
    classeDeQualidade,
    rating,
    votos,
    placeId,
    beachScore,
    porConfirmar,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'praias';
  @override
  VerificationContext validateIntegrity(
    Insertable<LinhaPraia> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('classe_de_qualidade')) {
      context.handle(
        _classeDeQualidadeMeta,
        classeDeQualidade.isAcceptableOrUnknown(
          data['classe_de_qualidade']!,
          _classeDeQualidadeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_classeDeQualidadeMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    } else if (isInserting) {
      context.missing(_ratingMeta);
    }
    if (data.containsKey('votos')) {
      context.handle(
        _votosMeta,
        votos.isAcceptableOrUnknown(data['votos']!, _votosMeta),
      );
    } else if (isInserting) {
      context.missing(_votosMeta);
    }
    if (data.containsKey('place_id')) {
      context.handle(
        _placeIdMeta,
        placeId.isAcceptableOrUnknown(data['place_id']!, _placeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_placeIdMeta);
    }
    if (data.containsKey('beach_score')) {
      context.handle(
        _beachScoreMeta,
        beachScore.isAcceptableOrUnknown(data['beach_score']!, _beachScoreMeta),
      );
    } else if (isInserting) {
      context.missing(_beachScoreMeta);
    }
    if (data.containsKey('por_confirmar')) {
      context.handle(
        _porConfirmarMeta,
        porConfirmar.isAcceptableOrUnknown(
          data['por_confirmar']!,
          _porConfirmarMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_porConfirmarMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LinhaPraia map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LinhaPraia(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      tipo: $PraiasTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tipo'],
        )!,
      ),
      classeDeQualidade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}classe_de_qualidade'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating'],
      )!,
      votos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}votos'],
      )!,
      placeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}place_id'],
      )!,
      beachScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}beach_score'],
      )!,
      porConfirmar: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}por_confirmar'],
      )!,
    );
  }

  @override
  $PraiasTable createAlias(String alias) {
    return $PraiasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoPraia, String, String> $convertertipo =
      const EnumNameConverter<TipoPraia>(TipoPraia.values);
}

class LinhaPraia extends DataClass implements Insertable<LinhaPraia> {
  final int id;
  final String nome;
  final double latitude;
  final double longitude;
  final TipoPraia tipo;
  final String classeDeQualidade;
  final double rating;
  final int votos;
  final String placeId;
  final double beachScore;
  final bool porConfirmar;
  const LinhaPraia({
    required this.id,
    required this.nome,
    required this.latitude,
    required this.longitude,
    required this.tipo,
    required this.classeDeQualidade,
    required this.rating,
    required this.votos,
    required this.placeId,
    required this.beachScore,
    required this.porConfirmar,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    {
      map['tipo'] = Variable<String>($PraiasTable.$convertertipo.toSql(tipo));
    }
    map['classe_de_qualidade'] = Variable<String>(classeDeQualidade);
    map['rating'] = Variable<double>(rating);
    map['votos'] = Variable<int>(votos);
    map['place_id'] = Variable<String>(placeId);
    map['beach_score'] = Variable<double>(beachScore);
    map['por_confirmar'] = Variable<bool>(porConfirmar);
    return map;
  }

  PraiasCompanion toCompanion(bool nullToAbsent) {
    return PraiasCompanion(
      id: Value(id),
      nome: Value(nome),
      latitude: Value(latitude),
      longitude: Value(longitude),
      tipo: Value(tipo),
      classeDeQualidade: Value(classeDeQualidade),
      rating: Value(rating),
      votos: Value(votos),
      placeId: Value(placeId),
      beachScore: Value(beachScore),
      porConfirmar: Value(porConfirmar),
    );
  }

  factory LinhaPraia.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LinhaPraia(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      tipo: $PraiasTable.$convertertipo.fromJson(
        serializer.fromJson<String>(json['tipo']),
      ),
      classeDeQualidade: serializer.fromJson<String>(json['classeDeQualidade']),
      rating: serializer.fromJson<double>(json['rating']),
      votos: serializer.fromJson<int>(json['votos']),
      placeId: serializer.fromJson<String>(json['placeId']),
      beachScore: serializer.fromJson<double>(json['beachScore']),
      porConfirmar: serializer.fromJson<bool>(json['porConfirmar']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'tipo': serializer.toJson<String>(
        $PraiasTable.$convertertipo.toJson(tipo),
      ),
      'classeDeQualidade': serializer.toJson<String>(classeDeQualidade),
      'rating': serializer.toJson<double>(rating),
      'votos': serializer.toJson<int>(votos),
      'placeId': serializer.toJson<String>(placeId),
      'beachScore': serializer.toJson<double>(beachScore),
      'porConfirmar': serializer.toJson<bool>(porConfirmar),
    };
  }

  LinhaPraia copyWith({
    int? id,
    String? nome,
    double? latitude,
    double? longitude,
    TipoPraia? tipo,
    String? classeDeQualidade,
    double? rating,
    int? votos,
    String? placeId,
    double? beachScore,
    bool? porConfirmar,
  }) => LinhaPraia(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    tipo: tipo ?? this.tipo,
    classeDeQualidade: classeDeQualidade ?? this.classeDeQualidade,
    rating: rating ?? this.rating,
    votos: votos ?? this.votos,
    placeId: placeId ?? this.placeId,
    beachScore: beachScore ?? this.beachScore,
    porConfirmar: porConfirmar ?? this.porConfirmar,
  );
  LinhaPraia copyWithCompanion(PraiasCompanion data) {
    return LinhaPraia(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      classeDeQualidade: data.classeDeQualidade.present
          ? data.classeDeQualidade.value
          : this.classeDeQualidade,
      rating: data.rating.present ? data.rating.value : this.rating,
      votos: data.votos.present ? data.votos.value : this.votos,
      placeId: data.placeId.present ? data.placeId.value : this.placeId,
      beachScore: data.beachScore.present
          ? data.beachScore.value
          : this.beachScore,
      porConfirmar: data.porConfirmar.present
          ? data.porConfirmar.value
          : this.porConfirmar,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LinhaPraia(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('tipo: $tipo, ')
          ..write('classeDeQualidade: $classeDeQualidade, ')
          ..write('rating: $rating, ')
          ..write('votos: $votos, ')
          ..write('placeId: $placeId, ')
          ..write('beachScore: $beachScore, ')
          ..write('porConfirmar: $porConfirmar')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nome,
    latitude,
    longitude,
    tipo,
    classeDeQualidade,
    rating,
    votos,
    placeId,
    beachScore,
    porConfirmar,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LinhaPraia &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.tipo == this.tipo &&
          other.classeDeQualidade == this.classeDeQualidade &&
          other.rating == this.rating &&
          other.votos == this.votos &&
          other.placeId == this.placeId &&
          other.beachScore == this.beachScore &&
          other.porConfirmar == this.porConfirmar);
}

class PraiasCompanion extends UpdateCompanion<LinhaPraia> {
  final Value<int> id;
  final Value<String> nome;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<TipoPraia> tipo;
  final Value<String> classeDeQualidade;
  final Value<double> rating;
  final Value<int> votos;
  final Value<String> placeId;
  final Value<double> beachScore;
  final Value<bool> porConfirmar;
  const PraiasCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.tipo = const Value.absent(),
    this.classeDeQualidade = const Value.absent(),
    this.rating = const Value.absent(),
    this.votos = const Value.absent(),
    this.placeId = const Value.absent(),
    this.beachScore = const Value.absent(),
    this.porConfirmar = const Value.absent(),
  });
  PraiasCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    required double latitude,
    required double longitude,
    required TipoPraia tipo,
    required String classeDeQualidade,
    required double rating,
    required int votos,
    required String placeId,
    required double beachScore,
    required bool porConfirmar,
  }) : nome = Value(nome),
       latitude = Value(latitude),
       longitude = Value(longitude),
       tipo = Value(tipo),
       classeDeQualidade = Value(classeDeQualidade),
       rating = Value(rating),
       votos = Value(votos),
       placeId = Value(placeId),
       beachScore = Value(beachScore),
       porConfirmar = Value(porConfirmar);
  static Insertable<LinhaPraia> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? tipo,
    Expression<String>? classeDeQualidade,
    Expression<double>? rating,
    Expression<int>? votos,
    Expression<String>? placeId,
    Expression<double>? beachScore,
    Expression<bool>? porConfirmar,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (tipo != null) 'tipo': tipo,
      if (classeDeQualidade != null) 'classe_de_qualidade': classeDeQualidade,
      if (rating != null) 'rating': rating,
      if (votos != null) 'votos': votos,
      if (placeId != null) 'place_id': placeId,
      if (beachScore != null) 'beach_score': beachScore,
      if (porConfirmar != null) 'por_confirmar': porConfirmar,
    });
  }

  PraiasCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<TipoPraia>? tipo,
    Value<String>? classeDeQualidade,
    Value<double>? rating,
    Value<int>? votos,
    Value<String>? placeId,
    Value<double>? beachScore,
    Value<bool>? porConfirmar,
  }) {
    return PraiasCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      tipo: tipo ?? this.tipo,
      classeDeQualidade: classeDeQualidade ?? this.classeDeQualidade,
      rating: rating ?? this.rating,
      votos: votos ?? this.votos,
      placeId: placeId ?? this.placeId,
      beachScore: beachScore ?? this.beachScore,
      porConfirmar: porConfirmar ?? this.porConfirmar,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(
        $PraiasTable.$convertertipo.toSql(tipo.value),
      );
    }
    if (classeDeQualidade.present) {
      map['classe_de_qualidade'] = Variable<String>(classeDeQualidade.value);
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    if (votos.present) {
      map['votos'] = Variable<int>(votos.value);
    }
    if (placeId.present) {
      map['place_id'] = Variable<String>(placeId.value);
    }
    if (beachScore.present) {
      map['beach_score'] = Variable<double>(beachScore.value);
    }
    if (porConfirmar.present) {
      map['por_confirmar'] = Variable<bool>(porConfirmar.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PraiasCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('tipo: $tipo, ')
          ..write('classeDeQualidade: $classeDeQualidade, ')
          ..write('rating: $rating, ')
          ..write('votos: $votos, ')
          ..write('placeId: $placeId, ')
          ..write('beachScore: $beachScore, ')
          ..write('porConfirmar: $porConfirmar')
          ..write(')'))
        .toString();
  }
}

class $EstadoDaListaTable extends EstadoDaLista
    with TableInfo<$EstadoDaListaTable, LinhaEstado> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EstadoDaListaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _versaoIncluidaMeta = const VerificationMeta(
    'versaoIncluida',
  );
  @override
  late final GeneratedColumn<String> versaoIncluida = GeneratedColumn<String>(
    'versao_incluida',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versaoRemotaMeta = const VerificationMeta(
    'versaoRemota',
  );
  @override
  late final GeneratedColumn<String> versaoRemota = GeneratedColumn<String>(
    'versao_remota',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _verificadaEmMeta = const VerificationMeta(
    'verificadaEm',
  );
  @override
  late final GeneratedColumn<DateTime> verificadaEm = GeneratedColumn<DateTime>(
    'verificada_em',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    versaoIncluida,
    versaoRemota,
    verificadaEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'estado_da_lista';
  @override
  VerificationContext validateIntegrity(
    Insertable<LinhaEstado> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('versao_incluida')) {
      context.handle(
        _versaoIncluidaMeta,
        versaoIncluida.isAcceptableOrUnknown(
          data['versao_incluida']!,
          _versaoIncluidaMeta,
        ),
      );
    }
    if (data.containsKey('versao_remota')) {
      context.handle(
        _versaoRemotaMeta,
        versaoRemota.isAcceptableOrUnknown(
          data['versao_remota']!,
          _versaoRemotaMeta,
        ),
      );
    }
    if (data.containsKey('verificada_em')) {
      context.handle(
        _verificadaEmMeta,
        verificadaEm.isAcceptableOrUnknown(
          data['verificada_em']!,
          _verificadaEmMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LinhaEstado map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LinhaEstado(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      versaoIncluida: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}versao_incluida'],
      ),
      versaoRemota: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}versao_remota'],
      ),
      verificadaEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}verificada_em'],
      ),
    );
  }

  @override
  $EstadoDaListaTable createAlias(String alias) {
    return $EstadoDaListaTable(attachedDatabase, alias);
  }
}

class LinhaEstado extends DataClass implements Insertable<LinhaEstado> {
  final int id;
  final String? versaoIncluida;
  final String? versaoRemota;
  final DateTime? verificadaEm;
  const LinhaEstado({
    required this.id,
    this.versaoIncluida,
    this.versaoRemota,
    this.verificadaEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || versaoIncluida != null) {
      map['versao_incluida'] = Variable<String>(versaoIncluida);
    }
    if (!nullToAbsent || versaoRemota != null) {
      map['versao_remota'] = Variable<String>(versaoRemota);
    }
    if (!nullToAbsent || verificadaEm != null) {
      map['verificada_em'] = Variable<DateTime>(verificadaEm);
    }
    return map;
  }

  EstadoDaListaCompanion toCompanion(bool nullToAbsent) {
    return EstadoDaListaCompanion(
      id: Value(id),
      versaoIncluida: versaoIncluida == null && nullToAbsent
          ? const Value.absent()
          : Value(versaoIncluida),
      versaoRemota: versaoRemota == null && nullToAbsent
          ? const Value.absent()
          : Value(versaoRemota),
      verificadaEm: verificadaEm == null && nullToAbsent
          ? const Value.absent()
          : Value(verificadaEm),
    );
  }

  factory LinhaEstado.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LinhaEstado(
      id: serializer.fromJson<int>(json['id']),
      versaoIncluida: serializer.fromJson<String?>(json['versaoIncluida']),
      versaoRemota: serializer.fromJson<String?>(json['versaoRemota']),
      verificadaEm: serializer.fromJson<DateTime?>(json['verificadaEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'versaoIncluida': serializer.toJson<String?>(versaoIncluida),
      'versaoRemota': serializer.toJson<String?>(versaoRemota),
      'verificadaEm': serializer.toJson<DateTime?>(verificadaEm),
    };
  }

  LinhaEstado copyWith({
    int? id,
    Value<String?> versaoIncluida = const Value.absent(),
    Value<String?> versaoRemota = const Value.absent(),
    Value<DateTime?> verificadaEm = const Value.absent(),
  }) => LinhaEstado(
    id: id ?? this.id,
    versaoIncluida: versaoIncluida.present
        ? versaoIncluida.value
        : this.versaoIncluida,
    versaoRemota: versaoRemota.present ? versaoRemota.value : this.versaoRemota,
    verificadaEm: verificadaEm.present ? verificadaEm.value : this.verificadaEm,
  );
  LinhaEstado copyWithCompanion(EstadoDaListaCompanion data) {
    return LinhaEstado(
      id: data.id.present ? data.id.value : this.id,
      versaoIncluida: data.versaoIncluida.present
          ? data.versaoIncluida.value
          : this.versaoIncluida,
      versaoRemota: data.versaoRemota.present
          ? data.versaoRemota.value
          : this.versaoRemota,
      verificadaEm: data.verificadaEm.present
          ? data.verificadaEm.value
          : this.verificadaEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LinhaEstado(')
          ..write('id: $id, ')
          ..write('versaoIncluida: $versaoIncluida, ')
          ..write('versaoRemota: $versaoRemota, ')
          ..write('verificadaEm: $verificadaEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, versaoIncluida, versaoRemota, verificadaEm);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LinhaEstado &&
          other.id == this.id &&
          other.versaoIncluida == this.versaoIncluida &&
          other.versaoRemota == this.versaoRemota &&
          other.verificadaEm == this.verificadaEm);
}

class EstadoDaListaCompanion extends UpdateCompanion<LinhaEstado> {
  final Value<int> id;
  final Value<String?> versaoIncluida;
  final Value<String?> versaoRemota;
  final Value<DateTime?> verificadaEm;
  const EstadoDaListaCompanion({
    this.id = const Value.absent(),
    this.versaoIncluida = const Value.absent(),
    this.versaoRemota = const Value.absent(),
    this.verificadaEm = const Value.absent(),
  });
  EstadoDaListaCompanion.insert({
    this.id = const Value.absent(),
    this.versaoIncluida = const Value.absent(),
    this.versaoRemota = const Value.absent(),
    this.verificadaEm = const Value.absent(),
  });
  static Insertable<LinhaEstado> custom({
    Expression<int>? id,
    Expression<String>? versaoIncluida,
    Expression<String>? versaoRemota,
    Expression<DateTime>? verificadaEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (versaoIncluida != null) 'versao_incluida': versaoIncluida,
      if (versaoRemota != null) 'versao_remota': versaoRemota,
      if (verificadaEm != null) 'verificada_em': verificadaEm,
    });
  }

  EstadoDaListaCompanion copyWith({
    Value<int>? id,
    Value<String?>? versaoIncluida,
    Value<String?>? versaoRemota,
    Value<DateTime?>? verificadaEm,
  }) {
    return EstadoDaListaCompanion(
      id: id ?? this.id,
      versaoIncluida: versaoIncluida ?? this.versaoIncluida,
      versaoRemota: versaoRemota ?? this.versaoRemota,
      verificadaEm: verificadaEm ?? this.verificadaEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (versaoIncluida.present) {
      map['versao_incluida'] = Variable<String>(versaoIncluida.value);
    }
    if (versaoRemota.present) {
      map['versao_remota'] = Variable<String>(versaoRemota.value);
    }
    if (verificadaEm.present) {
      map['verificada_em'] = Variable<DateTime>(verificadaEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EstadoDaListaCompanion(')
          ..write('id: $id, ')
          ..write('versaoIncluida: $versaoIncluida, ')
          ..write('versaoRemota: $versaoRemota, ')
          ..write('verificadaEm: $verificadaEm')
          ..write(')'))
        .toString();
  }
}

class $FavoritasTable extends Favoritas
    with TableInfo<$FavoritasTable, LinhaFavorita> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoPraia, String> tipo =
      GeneratedColumn<String>(
        'tipo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TipoPraia>($FavoritasTable.$convertertipo);
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<double> rating = GeneratedColumn<double>(
    'rating',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _votosMeta = const VerificationMeta('votos');
  @override
  late final GeneratedColumn<int> votos = GeneratedColumn<int>(
    'votos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beachScoreMeta = const VerificationMeta(
    'beachScore',
  );
  @override
  late final GeneratedColumn<double> beachScore = GeneratedColumn<double>(
    'beach_score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nome,
    latitude,
    longitude,
    tipo,
    rating,
    votos,
    beachScore,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favoritas';
  @override
  VerificationContext validateIntegrity(
    Insertable<LinhaFavorita> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    } else if (isInserting) {
      context.missing(_ratingMeta);
    }
    if (data.containsKey('votos')) {
      context.handle(
        _votosMeta,
        votos.isAcceptableOrUnknown(data['votos']!, _votosMeta),
      );
    } else if (isInserting) {
      context.missing(_votosMeta);
    }
    if (data.containsKey('beach_score')) {
      context.handle(
        _beachScoreMeta,
        beachScore.isAcceptableOrUnknown(data['beach_score']!, _beachScoreMeta),
      );
    } else if (isInserting) {
      context.missing(_beachScoreMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LinhaFavorita map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LinhaFavorita(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      tipo: $FavoritasTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tipo'],
        )!,
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating'],
      )!,
      votos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}votos'],
      )!,
      beachScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}beach_score'],
      )!,
    );
  }

  @override
  $FavoritasTable createAlias(String alias) {
    return $FavoritasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoPraia, String, String> $convertertipo =
      const EnumNameConverter<TipoPraia>(TipoPraia.values);
}

class LinhaFavorita extends DataClass implements Insertable<LinhaFavorita> {
  final int id;
  final String nome;
  final double latitude;
  final double longitude;
  final TipoPraia tipo;
  final double rating;
  final int votos;
  final double beachScore;
  const LinhaFavorita({
    required this.id,
    required this.nome,
    required this.latitude,
    required this.longitude,
    required this.tipo,
    required this.rating,
    required this.votos,
    required this.beachScore,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    {
      map['tipo'] = Variable<String>(
        $FavoritasTable.$convertertipo.toSql(tipo),
      );
    }
    map['rating'] = Variable<double>(rating);
    map['votos'] = Variable<int>(votos);
    map['beach_score'] = Variable<double>(beachScore);
    return map;
  }

  FavoritasCompanion toCompanion(bool nullToAbsent) {
    return FavoritasCompanion(
      id: Value(id),
      nome: Value(nome),
      latitude: Value(latitude),
      longitude: Value(longitude),
      tipo: Value(tipo),
      rating: Value(rating),
      votos: Value(votos),
      beachScore: Value(beachScore),
    );
  }

  factory LinhaFavorita.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LinhaFavorita(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      tipo: $FavoritasTable.$convertertipo.fromJson(
        serializer.fromJson<String>(json['tipo']),
      ),
      rating: serializer.fromJson<double>(json['rating']),
      votos: serializer.fromJson<int>(json['votos']),
      beachScore: serializer.fromJson<double>(json['beachScore']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'tipo': serializer.toJson<String>(
        $FavoritasTable.$convertertipo.toJson(tipo),
      ),
      'rating': serializer.toJson<double>(rating),
      'votos': serializer.toJson<int>(votos),
      'beachScore': serializer.toJson<double>(beachScore),
    };
  }

  LinhaFavorita copyWith({
    int? id,
    String? nome,
    double? latitude,
    double? longitude,
    TipoPraia? tipo,
    double? rating,
    int? votos,
    double? beachScore,
  }) => LinhaFavorita(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    tipo: tipo ?? this.tipo,
    rating: rating ?? this.rating,
    votos: votos ?? this.votos,
    beachScore: beachScore ?? this.beachScore,
  );
  LinhaFavorita copyWithCompanion(FavoritasCompanion data) {
    return LinhaFavorita(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      rating: data.rating.present ? data.rating.value : this.rating,
      votos: data.votos.present ? data.votos.value : this.votos,
      beachScore: data.beachScore.present
          ? data.beachScore.value
          : this.beachScore,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LinhaFavorita(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('tipo: $tipo, ')
          ..write('rating: $rating, ')
          ..write('votos: $votos, ')
          ..write('beachScore: $beachScore')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nome,
    latitude,
    longitude,
    tipo,
    rating,
    votos,
    beachScore,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LinhaFavorita &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.tipo == this.tipo &&
          other.rating == this.rating &&
          other.votos == this.votos &&
          other.beachScore == this.beachScore);
}

class FavoritasCompanion extends UpdateCompanion<LinhaFavorita> {
  final Value<int> id;
  final Value<String> nome;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<TipoPraia> tipo;
  final Value<double> rating;
  final Value<int> votos;
  final Value<double> beachScore;
  const FavoritasCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.tipo = const Value.absent(),
    this.rating = const Value.absent(),
    this.votos = const Value.absent(),
    this.beachScore = const Value.absent(),
  });
  FavoritasCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    required double latitude,
    required double longitude,
    required TipoPraia tipo,
    required double rating,
    required int votos,
    required double beachScore,
  }) : nome = Value(nome),
       latitude = Value(latitude),
       longitude = Value(longitude),
       tipo = Value(tipo),
       rating = Value(rating),
       votos = Value(votos),
       beachScore = Value(beachScore);
  static Insertable<LinhaFavorita> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? tipo,
    Expression<double>? rating,
    Expression<int>? votos,
    Expression<double>? beachScore,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (tipo != null) 'tipo': tipo,
      if (rating != null) 'rating': rating,
      if (votos != null) 'votos': votos,
      if (beachScore != null) 'beach_score': beachScore,
    });
  }

  FavoritasCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<TipoPraia>? tipo,
    Value<double>? rating,
    Value<int>? votos,
    Value<double>? beachScore,
  }) {
    return FavoritasCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      tipo: tipo ?? this.tipo,
      rating: rating ?? this.rating,
      votos: votos ?? this.votos,
      beachScore: beachScore ?? this.beachScore,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(
        $FavoritasTable.$convertertipo.toSql(tipo.value),
      );
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    if (votos.present) {
      map['votos'] = Variable<int>(votos.value);
    }
    if (beachScore.present) {
      map['beach_score'] = Variable<double>(beachScore.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoritasCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('tipo: $tipo, ')
          ..write('rating: $rating, ')
          ..write('votos: $votos, ')
          ..write('beachScore: $beachScore')
          ..write(')'))
        .toString();
  }
}

class $VisitasTable extends Visitas with TableInfo<$VisitasTable, LinhaVisita> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VisitasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _placeIdMeta = const VerificationMeta(
    'placeId',
  );
  @override
  late final GeneratedColumn<String> placeId = GeneratedColumn<String>(
    'place_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoPraia, String> tipo =
      GeneratedColumn<String>(
        'tipo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TipoPraia>($VisitasTable.$convertertipo);
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notaMeta = const VerificationMeta('nota');
  @override
  late final GeneratedColumn<String> nota = GeneratedColumn<String>(
    'nota',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 500),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nome,
    placeId,
    latitude,
    longitude,
    tipo,
    data,
    nota,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'visitas';
  @override
  VerificationContext validateIntegrity(
    Insertable<LinhaVisita> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('place_id')) {
      context.handle(
        _placeIdMeta,
        placeId.isAcceptableOrUnknown(data['place_id']!, _placeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_placeIdMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    if (data.containsKey('nota')) {
      context.handle(
        _notaMeta,
        nota.isAcceptableOrUnknown(data['nota']!, _notaMeta),
      );
    } else if (isInserting) {
      context.missing(_notaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LinhaVisita map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LinhaVisita(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      placeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}place_id'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      tipo: $VisitasTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tipo'],
        )!,
      ),
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      nota: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nota'],
      )!,
    );
  }

  @override
  $VisitasTable createAlias(String alias) {
    return $VisitasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoPraia, String, String> $convertertipo =
      const EnumNameConverter<TipoPraia>(TipoPraia.values);
}

class LinhaVisita extends DataClass implements Insertable<LinhaVisita> {
  final int id;
  final String nome;
  final String placeId;
  final double latitude;
  final double longitude;
  final TipoPraia tipo;

  /// Só o dia, como `2026-12-27`: assim não muda com o fuso do telefone.
  final String data;
  final String nota;
  const LinhaVisita({
    required this.id,
    required this.nome,
    required this.placeId,
    required this.latitude,
    required this.longitude,
    required this.tipo,
    required this.data,
    required this.nota,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    map['place_id'] = Variable<String>(placeId);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    {
      map['tipo'] = Variable<String>($VisitasTable.$convertertipo.toSql(tipo));
    }
    map['data'] = Variable<String>(data);
    map['nota'] = Variable<String>(nota);
    return map;
  }

  VisitasCompanion toCompanion(bool nullToAbsent) {
    return VisitasCompanion(
      id: Value(id),
      nome: Value(nome),
      placeId: Value(placeId),
      latitude: Value(latitude),
      longitude: Value(longitude),
      tipo: Value(tipo),
      data: Value(data),
      nota: Value(nota),
    );
  }

  factory LinhaVisita.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LinhaVisita(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      placeId: serializer.fromJson<String>(json['placeId']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      tipo: $VisitasTable.$convertertipo.fromJson(
        serializer.fromJson<String>(json['tipo']),
      ),
      data: serializer.fromJson<String>(json['data']),
      nota: serializer.fromJson<String>(json['nota']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'placeId': serializer.toJson<String>(placeId),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'tipo': serializer.toJson<String>(
        $VisitasTable.$convertertipo.toJson(tipo),
      ),
      'data': serializer.toJson<String>(data),
      'nota': serializer.toJson<String>(nota),
    };
  }

  LinhaVisita copyWith({
    int? id,
    String? nome,
    String? placeId,
    double? latitude,
    double? longitude,
    TipoPraia? tipo,
    String? data,
    String? nota,
  }) => LinhaVisita(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    placeId: placeId ?? this.placeId,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    tipo: tipo ?? this.tipo,
    data: data ?? this.data,
    nota: nota ?? this.nota,
  );
  LinhaVisita copyWithCompanion(VisitasCompanion data) {
    return LinhaVisita(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      placeId: data.placeId.present ? data.placeId.value : this.placeId,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      data: data.data.present ? data.data.value : this.data,
      nota: data.nota.present ? data.nota.value : this.nota,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LinhaVisita(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('placeId: $placeId, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('tipo: $tipo, ')
          ..write('data: $data, ')
          ..write('nota: $nota')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nome, placeId, latitude, longitude, tipo, data, nota);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LinhaVisita &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.placeId == this.placeId &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.tipo == this.tipo &&
          other.data == this.data &&
          other.nota == this.nota);
}

class VisitasCompanion extends UpdateCompanion<LinhaVisita> {
  final Value<int> id;
  final Value<String> nome;
  final Value<String> placeId;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<TipoPraia> tipo;
  final Value<String> data;
  final Value<String> nota;
  const VisitasCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.placeId = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.tipo = const Value.absent(),
    this.data = const Value.absent(),
    this.nota = const Value.absent(),
  });
  VisitasCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    required String placeId,
    required double latitude,
    required double longitude,
    required TipoPraia tipo,
    required String data,
    required String nota,
  }) : nome = Value(nome),
       placeId = Value(placeId),
       latitude = Value(latitude),
       longitude = Value(longitude),
       tipo = Value(tipo),
       data = Value(data),
       nota = Value(nota);
  static Insertable<LinhaVisita> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<String>? placeId,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? tipo,
    Expression<String>? data,
    Expression<String>? nota,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (placeId != null) 'place_id': placeId,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (tipo != null) 'tipo': tipo,
      if (data != null) 'data': data,
      if (nota != null) 'nota': nota,
    });
  }

  VisitasCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<String>? placeId,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<TipoPraia>? tipo,
    Value<String>? data,
    Value<String>? nota,
  }) {
    return VisitasCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      placeId: placeId ?? this.placeId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      tipo: tipo ?? this.tipo,
      data: data ?? this.data,
      nota: nota ?? this.nota,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (placeId.present) {
      map['place_id'] = Variable<String>(placeId.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(
        $VisitasTable.$convertertipo.toSql(tipo.value),
      );
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (nota.present) {
      map['nota'] = Variable<String>(nota.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VisitasCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('placeId: $placeId, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('tipo: $tipo, ')
          ..write('data: $data, ')
          ..write('nota: $nota')
          ..write(')'))
        .toString();
  }
}

abstract class _$BaseDados extends GeneratedDatabase {
  _$BaseDados(QueryExecutor e) : super(e);
  $BaseDadosManager get managers => $BaseDadosManager(this);
  late final $PraiasTable praias = $PraiasTable(this);
  late final $EstadoDaListaTable estadoDaLista = $EstadoDaListaTable(this);
  late final $FavoritasTable favoritas = $FavoritasTable(this);
  late final $VisitasTable visitas = $VisitasTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    praias,
    estadoDaLista,
    favoritas,
    visitas,
  ];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$PraiasTableCreateCompanionBuilder = PraiasCompanion Function({
  Value<int> id,
  required String nome,
  required double latitude,
  required double longitude,
  required TipoPraia tipo,
  required String classeDeQualidade,
  required double rating,
  required int votos,
  required String placeId,
  required double beachScore,
  required bool porConfirmar,
});
typedef $$PraiasTableUpdateCompanionBuilder = PraiasCompanion Function({
  Value<int> id,
  Value<String> nome,
  Value<double> latitude,
  Value<double> longitude,
  Value<TipoPraia> tipo,
  Value<String> classeDeQualidade,
  Value<double> rating,
  Value<int> votos,
  Value<String> placeId,
  Value<double> beachScore,
  Value<bool> porConfirmar,
});

class $$PraiasTableFilterComposer extends Composer<_$BaseDados, $PraiasTable> {
  $$PraiasTableFilterComposer({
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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TipoPraia, TipoPraia, String> get tipo =>
      $composableBuilder(
        column: $table.tipo,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get classeDeQualidade => $composableBuilder(
    column: $table.classeDeQualidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get votos => $composableBuilder(
    column: $table.votos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get placeId => $composableBuilder(
    column: $table.placeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get beachScore => $composableBuilder(
    column: $table.beachScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get porConfirmar => $composableBuilder(
    column: $table.porConfirmar,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PraiasTableOrderingComposer
    extends Composer<_$BaseDados, $PraiasTable> {
  $$PraiasTableOrderingComposer({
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get classeDeQualidade => $composableBuilder(
    column: $table.classeDeQualidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get votos => $composableBuilder(
    column: $table.votos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get placeId => $composableBuilder(
    column: $table.placeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get beachScore => $composableBuilder(
    column: $table.beachScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get porConfirmar => $composableBuilder(
    column: $table.porConfirmar,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PraiasTableAnnotationComposer
    extends Composer<_$BaseDados, $PraiasTable> {
  $$PraiasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoPraia, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get classeDeQualidade => $composableBuilder(
    column: $table.classeDeQualidade,
    builder: (column) => column,
  );

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<int> get votos =>
      $composableBuilder(column: $table.votos, builder: (column) => column);

  GeneratedColumn<String> get placeId =>
      $composableBuilder(column: $table.placeId, builder: (column) => column);

  GeneratedColumn<double> get beachScore => $composableBuilder(
    column: $table.beachScore,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get porConfirmar => $composableBuilder(
    column: $table.porConfirmar,
    builder: (column) => column,
  );
}

class $$PraiasTableTableManager
    extends
        RootTableManager<
          _$BaseDados,
          $PraiasTable,
          LinhaPraia,
          $$PraiasTableFilterComposer,
          $$PraiasTableOrderingComposer,
          $$PraiasTableAnnotationComposer,
          $$PraiasTableCreateCompanionBuilder,
          $$PraiasTableUpdateCompanionBuilder,
          (LinhaPraia, BaseReferences<_$BaseDados, $PraiasTable, LinhaPraia>),
          LinhaPraia,
          PrefetchHooks Function()
        > {
  $$PraiasTableTableManager(_$BaseDados db, $PraiasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PraiasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PraiasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PraiasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<TipoPraia> tipo = const Value.absent(),
                Value<String> classeDeQualidade = const Value.absent(),
                Value<double> rating = const Value.absent(),
                Value<int> votos = const Value.absent(),
                Value<String> placeId = const Value.absent(),
                Value<double> beachScore = const Value.absent(),
                Value<bool> porConfirmar = const Value.absent(),
              }) => PraiasCompanion(
                id: id,
                nome: nome,
                latitude: latitude,
                longitude: longitude,
                tipo: tipo,
                classeDeQualidade: classeDeQualidade,
                rating: rating,
                votos: votos,
                placeId: placeId,
                beachScore: beachScore,
                porConfirmar: porConfirmar,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                required double latitude,
                required double longitude,
                required TipoPraia tipo,
                required String classeDeQualidade,
                required double rating,
                required int votos,
                required String placeId,
                required double beachScore,
                required bool porConfirmar,
              }) => PraiasCompanion.insert(
                id: id,
                nome: nome,
                latitude: latitude,
                longitude: longitude,
                tipo: tipo,
                classeDeQualidade: classeDeQualidade,
                rating: rating,
                votos: votos,
                placeId: placeId,
                beachScore: beachScore,
                porConfirmar: porConfirmar,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PraiasTable, LinhaPraia>(table),
                  BaseReferences<_$BaseDados, $PraiasTable, LinhaPraia>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PraiasTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDados,
      $PraiasTable,
      LinhaPraia,
      $$PraiasTableFilterComposer,
      $$PraiasTableOrderingComposer,
      $$PraiasTableAnnotationComposer,
      $$PraiasTableCreateCompanionBuilder,
      $$PraiasTableUpdateCompanionBuilder,
      (LinhaPraia, BaseReferences<_$BaseDados, $PraiasTable, LinhaPraia>),
      LinhaPraia,
      PrefetchHooks Function()
    >;
typedef $$EstadoDaListaTableCreateCompanionBuilder =
    EstadoDaListaCompanion Function({
      Value<int> id,
      Value<String?> versaoIncluida,
      Value<String?> versaoRemota,
      Value<DateTime?> verificadaEm,
    });
typedef $$EstadoDaListaTableUpdateCompanionBuilder =
    EstadoDaListaCompanion Function({
      Value<int> id,
      Value<String?> versaoIncluida,
      Value<String?> versaoRemota,
      Value<DateTime?> verificadaEm,
    });

class $$EstadoDaListaTableFilterComposer
    extends Composer<_$BaseDados, $EstadoDaListaTable> {
  $$EstadoDaListaTableFilterComposer({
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

  ColumnFilters<String> get versaoIncluida => $composableBuilder(
    column: $table.versaoIncluida,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get versaoRemota => $composableBuilder(
    column: $table.versaoRemota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get verificadaEm => $composableBuilder(
    column: $table.verificadaEm,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EstadoDaListaTableOrderingComposer
    extends Composer<_$BaseDados, $EstadoDaListaTable> {
  $$EstadoDaListaTableOrderingComposer({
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

  ColumnOrderings<String> get versaoIncluida => $composableBuilder(
    column: $table.versaoIncluida,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get versaoRemota => $composableBuilder(
    column: $table.versaoRemota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get verificadaEm => $composableBuilder(
    column: $table.verificadaEm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EstadoDaListaTableAnnotationComposer
    extends Composer<_$BaseDados, $EstadoDaListaTable> {
  $$EstadoDaListaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get versaoIncluida => $composableBuilder(
    column: $table.versaoIncluida,
    builder: (column) => column,
  );

  GeneratedColumn<String> get versaoRemota => $composableBuilder(
    column: $table.versaoRemota,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get verificadaEm => $composableBuilder(
    column: $table.verificadaEm,
    builder: (column) => column,
  );
}

class $$EstadoDaListaTableTableManager
    extends
        RootTableManager<
          _$BaseDados,
          $EstadoDaListaTable,
          LinhaEstado,
          $$EstadoDaListaTableFilterComposer,
          $$EstadoDaListaTableOrderingComposer,
          $$EstadoDaListaTableAnnotationComposer,
          $$EstadoDaListaTableCreateCompanionBuilder,
          $$EstadoDaListaTableUpdateCompanionBuilder,
          (
            LinhaEstado,
            BaseReferences<_$BaseDados, $EstadoDaListaTable, LinhaEstado>,
          ),
          LinhaEstado,
          PrefetchHooks Function()
        > {
  $$EstadoDaListaTableTableManager(_$BaseDados db, $EstadoDaListaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EstadoDaListaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EstadoDaListaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EstadoDaListaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> versaoIncluida = const Value.absent(),
                Value<String?> versaoRemota = const Value.absent(),
                Value<DateTime?> verificadaEm = const Value.absent(),
              }) => EstadoDaListaCompanion(
                id: id,
                versaoIncluida: versaoIncluida,
                versaoRemota: versaoRemota,
                verificadaEm: verificadaEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> versaoIncluida = const Value.absent(),
                Value<String?> versaoRemota = const Value.absent(),
                Value<DateTime?> verificadaEm = const Value.absent(),
              }) => EstadoDaListaCompanion.insert(
                id: id,
                versaoIncluida: versaoIncluida,
                versaoRemota: versaoRemota,
                verificadaEm: verificadaEm,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EstadoDaListaTable, LinhaEstado>(table),
                  BaseReferences<_$BaseDados, $EstadoDaListaTable, LinhaEstado>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EstadoDaListaTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDados,
      $EstadoDaListaTable,
      LinhaEstado,
      $$EstadoDaListaTableFilterComposer,
      $$EstadoDaListaTableOrderingComposer,
      $$EstadoDaListaTableAnnotationComposer,
      $$EstadoDaListaTableCreateCompanionBuilder,
      $$EstadoDaListaTableUpdateCompanionBuilder,
      (
        LinhaEstado,
        BaseReferences<_$BaseDados, $EstadoDaListaTable, LinhaEstado>,
      ),
      LinhaEstado,
      PrefetchHooks Function()
    >;
typedef $$FavoritasTableCreateCompanionBuilder = FavoritasCompanion Function({
  Value<int> id,
  required String nome,
  required double latitude,
  required double longitude,
  required TipoPraia tipo,
  required double rating,
  required int votos,
  required double beachScore,
});
typedef $$FavoritasTableUpdateCompanionBuilder = FavoritasCompanion Function({
  Value<int> id,
  Value<String> nome,
  Value<double> latitude,
  Value<double> longitude,
  Value<TipoPraia> tipo,
  Value<double> rating,
  Value<int> votos,
  Value<double> beachScore,
});

class $$FavoritasTableFilterComposer
    extends Composer<_$BaseDados, $FavoritasTable> {
  $$FavoritasTableFilterComposer({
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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TipoPraia, TipoPraia, String> get tipo =>
      $composableBuilder(
        column: $table.tipo,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get votos => $composableBuilder(
    column: $table.votos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get beachScore => $composableBuilder(
    column: $table.beachScore,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoritasTableOrderingComposer
    extends Composer<_$BaseDados, $FavoritasTable> {
  $$FavoritasTableOrderingComposer({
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get votos => $composableBuilder(
    column: $table.votos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get beachScore => $composableBuilder(
    column: $table.beachScore,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoritasTableAnnotationComposer
    extends Composer<_$BaseDados, $FavoritasTable> {
  $$FavoritasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoPraia, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<int> get votos =>
      $composableBuilder(column: $table.votos, builder: (column) => column);

  GeneratedColumn<double> get beachScore => $composableBuilder(
    column: $table.beachScore,
    builder: (column) => column,
  );
}

class $$FavoritasTableTableManager
    extends
        RootTableManager<
          _$BaseDados,
          $FavoritasTable,
          LinhaFavorita,
          $$FavoritasTableFilterComposer,
          $$FavoritasTableOrderingComposer,
          $$FavoritasTableAnnotationComposer,
          $$FavoritasTableCreateCompanionBuilder,
          $$FavoritasTableUpdateCompanionBuilder,
          (
            LinhaFavorita,
            BaseReferences<_$BaseDados, $FavoritasTable, LinhaFavorita>,
          ),
          LinhaFavorita,
          PrefetchHooks Function()
        > {
  $$FavoritasTableTableManager(_$BaseDados db, $FavoritasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<TipoPraia> tipo = const Value.absent(),
                Value<double> rating = const Value.absent(),
                Value<int> votos = const Value.absent(),
                Value<double> beachScore = const Value.absent(),
              }) => FavoritasCompanion(
                id: id,
                nome: nome,
                latitude: latitude,
                longitude: longitude,
                tipo: tipo,
                rating: rating,
                votos: votos,
                beachScore: beachScore,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                required double latitude,
                required double longitude,
                required TipoPraia tipo,
                required double rating,
                required int votos,
                required double beachScore,
              }) => FavoritasCompanion.insert(
                id: id,
                nome: nome,
                latitude: latitude,
                longitude: longitude,
                tipo: tipo,
                rating: rating,
                votos: votos,
                beachScore: beachScore,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FavoritasTable, LinhaFavorita>(table),
                  BaseReferences<_$BaseDados, $FavoritasTable, LinhaFavorita>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoritasTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDados,
      $FavoritasTable,
      LinhaFavorita,
      $$FavoritasTableFilterComposer,
      $$FavoritasTableOrderingComposer,
      $$FavoritasTableAnnotationComposer,
      $$FavoritasTableCreateCompanionBuilder,
      $$FavoritasTableUpdateCompanionBuilder,
      (
        LinhaFavorita,
        BaseReferences<_$BaseDados, $FavoritasTable, LinhaFavorita>,
      ),
      LinhaFavorita,
      PrefetchHooks Function()
    >;
typedef $$VisitasTableCreateCompanionBuilder = VisitasCompanion Function({
  Value<int> id,
  required String nome,
  required String placeId,
  required double latitude,
  required double longitude,
  required TipoPraia tipo,
  required String data,
  required String nota,
});
typedef $$VisitasTableUpdateCompanionBuilder = VisitasCompanion Function({
  Value<int> id,
  Value<String> nome,
  Value<String> placeId,
  Value<double> latitude,
  Value<double> longitude,
  Value<TipoPraia> tipo,
  Value<String> data,
  Value<String> nota,
});

class $$VisitasTableFilterComposer
    extends Composer<_$BaseDados, $VisitasTable> {
  $$VisitasTableFilterComposer({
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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get placeId => $composableBuilder(
    column: $table.placeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TipoPraia, TipoPraia, String> get tipo =>
      $composableBuilder(
        column: $table.tipo,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VisitasTableOrderingComposer
    extends Composer<_$BaseDados, $VisitasTable> {
  $$VisitasTableOrderingComposer({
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get placeId => $composableBuilder(
    column: $table.placeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VisitasTableAnnotationComposer
    extends Composer<_$BaseDados, $VisitasTable> {
  $$VisitasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get placeId =>
      $composableBuilder(column: $table.placeId, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoPraia, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<String> get nota =>
      $composableBuilder(column: $table.nota, builder: (column) => column);
}

class $$VisitasTableTableManager
    extends
        RootTableManager<
          _$BaseDados,
          $VisitasTable,
          LinhaVisita,
          $$VisitasTableFilterComposer,
          $$VisitasTableOrderingComposer,
          $$VisitasTableAnnotationComposer,
          $$VisitasTableCreateCompanionBuilder,
          $$VisitasTableUpdateCompanionBuilder,
          (
            LinhaVisita,
            BaseReferences<_$BaseDados, $VisitasTable, LinhaVisita>,
          ),
          LinhaVisita,
          PrefetchHooks Function()
        > {
  $$VisitasTableTableManager(_$BaseDados db, $VisitasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VisitasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VisitasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VisitasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> placeId = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<TipoPraia> tipo = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<String> nota = const Value.absent(),
              }) => VisitasCompanion(
                id: id,
                nome: nome,
                placeId: placeId,
                latitude: latitude,
                longitude: longitude,
                tipo: tipo,
                data: data,
                nota: nota,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                required String placeId,
                required double latitude,
                required double longitude,
                required TipoPraia tipo,
                required String data,
                required String nota,
              }) => VisitasCompanion.insert(
                id: id,
                nome: nome,
                placeId: placeId,
                latitude: latitude,
                longitude: longitude,
                tipo: tipo,
                data: data,
                nota: nota,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VisitasTable, LinhaVisita>(table),
                  BaseReferences<_$BaseDados, $VisitasTable, LinhaVisita>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VisitasTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDados,
      $VisitasTable,
      LinhaVisita,
      $$VisitasTableFilterComposer,
      $$VisitasTableOrderingComposer,
      $$VisitasTableAnnotationComposer,
      $$VisitasTableCreateCompanionBuilder,
      $$VisitasTableUpdateCompanionBuilder,
      (LinhaVisita, BaseReferences<_$BaseDados, $VisitasTable, LinhaVisita>),
      LinhaVisita,
      PrefetchHooks Function()
    >;

class $BaseDadosManager {
  final _$BaseDados _db;
  $BaseDadosManager(this._db);
  $$PraiasTableTableManager get praias =>
      $$PraiasTableTableManager(_db, _db.praias);
  $$EstadoDaListaTableTableManager get estadoDaLista =>
      $$EstadoDaListaTableTableManager(_db, _db.estadoDaLista);
  $$FavoritasTableTableManager get favoritas =>
      $$FavoritasTableTableManager(_db, _db.favoritas);
  $$VisitasTableTableManager get visitas =>
      $$VisitasTableTableManager(_db, _db.visitas);
}
