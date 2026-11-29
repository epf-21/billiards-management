// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsersTable extends Users with TableInfo<$UsersTable, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usuarioMeta = const VerificationMeta(
    'usuario',
  );
  @override
  late final GeneratedColumn<String> usuario = GeneratedColumn<String>(
    'usuario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hashAccesoMeta = const VerificationMeta(
    'hashAcceso',
  );
  @override
  late final GeneratedColumn<String> hashAcceso = GeneratedColumn<String>(
    'hash_acceso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rolMeta = const VerificationMeta('rol');
  @override
  late final GeneratedColumn<String> rol = GeneratedColumn<String>(
    'rol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('cajero'),
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        clientDefault: () => DateTime.now().toUtc(),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    usuario,
    hashAcceso,
    rol,
    activo,
    creadoEn,
    actualizadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'usuarios';
  @override
  VerificationContext validateIntegrity(
    Insertable<User> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('usuario')) {
      context.handle(
        _usuarioMeta,
        usuario.isAcceptableOrUnknown(data['usuario']!, _usuarioMeta),
      );
    } else if (isInserting) {
      context.missing(_usuarioMeta);
    }
    if (data.containsKey('hash_acceso')) {
      context.handle(
        _hashAccesoMeta,
        hashAcceso.isAcceptableOrUnknown(data['hash_acceso']!, _hashAccesoMeta),
      );
    } else if (isInserting) {
      context.missing(_hashAccesoMeta);
    }
    if (data.containsKey('rol')) {
      context.handle(
        _rolMeta,
        rol.isAcceptableOrUnknown(data['rol']!, _rolMeta),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      usuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}usuario'],
      )!,
      hashAcceso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hash_acceso'],
      )!,
      rol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rol'],
      )!,
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final int id;
  final String nombre;
  final String usuario;
  final String hashAcceso;
  final String rol;
  final bool activo;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  const User({
    required this.id,
    required this.nombre,
    required this.usuario,
    required this.hashAcceso,
    required this.rol,
    required this.activo,
    required this.creadoEn,
    required this.actualizadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    map['usuario'] = Variable<String>(usuario);
    map['hash_acceso'] = Variable<String>(hashAcceso);
    map['rol'] = Variable<String>(rol);
    map['activo'] = Variable<bool>(activo);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      nombre: Value(nombre),
      usuario: Value(usuario),
      hashAcceso: Value(hashAcceso),
      rol: Value(rol),
      activo: Value(activo),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
    );
  }

  factory User.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      usuario: serializer.fromJson<String>(json['usuario']),
      hashAcceso: serializer.fromJson<String>(json['hashAcceso']),
      rol: serializer.fromJson<String>(json['rol']),
      activo: serializer.fromJson<bool>(json['activo']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'usuario': serializer.toJson<String>(usuario),
      'hashAcceso': serializer.toJson<String>(hashAcceso),
      'rol': serializer.toJson<String>(rol),
      'activo': serializer.toJson<bool>(activo),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
    };
  }

  User copyWith({
    int? id,
    String? nombre,
    String? usuario,
    String? hashAcceso,
    String? rol,
    bool? activo,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
  }) => User(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    usuario: usuario ?? this.usuario,
    hashAcceso: hashAcceso ?? this.hashAcceso,
    rol: rol ?? this.rol,
    activo: activo ?? this.activo,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
  );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      usuario: data.usuario.present ? data.usuario.value : this.usuario,
      hashAcceso: data.hashAcceso.present
          ? data.hashAcceso.value
          : this.hashAcceso,
      rol: data.rol.present ? data.rol.value : this.rol,
      activo: data.activo.present ? data.activo.value : this.activo,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('usuario: $usuario, ')
          ..write('hashAcceso: $hashAcceso, ')
          ..write('rol: $rol, ')
          ..write('activo: $activo, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombre,
    usuario,
    hashAcceso,
    rol,
    activo,
    creadoEn,
    actualizadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.usuario == this.usuario &&
          other.hashAcceso == this.hashAcceso &&
          other.rol == this.rol &&
          other.activo == this.activo &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<String> usuario;
  final Value<String> hashAcceso;
  final Value<String> rol;
  final Value<bool> activo;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.usuario = const Value.absent(),
    this.hashAcceso = const Value.absent(),
    this.rol = const Value.absent(),
    this.activo = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  });
  UsersCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    required String usuario,
    required String hashAcceso,
    this.rol = const Value.absent(),
    this.activo = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  }) : nombre = Value(nombre),
       usuario = Value(usuario),
       hashAcceso = Value(hashAcceso);
  static Insertable<User> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? usuario,
    Expression<String>? hashAcceso,
    Expression<String>? rol,
    Expression<bool>? activo,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (usuario != null) 'usuario': usuario,
      if (hashAcceso != null) 'hash_acceso': hashAcceso,
      if (rol != null) 'rol': rol,
      if (activo != null) 'activo': activo,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
    });
  }

  UsersCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<String>? usuario,
    Value<String>? hashAcceso,
    Value<String>? rol,
    Value<bool>? activo,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      usuario: usuario ?? this.usuario,
      hashAcceso: hashAcceso ?? this.hashAcceso,
      rol: rol ?? this.rol,
      activo: activo ?? this.activo,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (usuario.present) {
      map['usuario'] = Variable<String>(usuario.value);
    }
    if (hashAcceso.present) {
      map['hash_acceso'] = Variable<String>(hashAcceso.value);
    }
    if (rol.present) {
      map['rol'] = Variable<String>(rol.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('usuario: $usuario, ')
          ..write('hashAcceso: $hashAcceso, ')
          ..write('rol: $rol, ')
          ..write('activo: $activo, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }
}

class $ProductCategoriesTable extends ProductCategories
    with TableInfo<$ProductCategoriesTable, ProductCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductCategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nombre];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categorias_producto';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
    );
  }

  @override
  $ProductCategoriesTable createAlias(String alias) {
    return $ProductCategoriesTable(attachedDatabase, alias);
  }
}

class ProductCategory extends DataClass implements Insertable<ProductCategory> {
  final int id;
  final String nombre;
  const ProductCategory({required this.id, required this.nombre});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    return map;
  }

  ProductCategoriesCompanion toCompanion(bool nullToAbsent) {
    return ProductCategoriesCompanion(id: Value(id), nombre: Value(nombre));
  }

  factory ProductCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductCategory(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
    };
  }

  ProductCategory copyWith({int? id, String? nombre}) =>
      ProductCategory(id: id ?? this.id, nombre: nombre ?? this.nombre);
  ProductCategory copyWithCompanion(ProductCategoriesCompanion data) {
    return ProductCategory(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductCategory(')
          ..write('id: $id, ')
          ..write('nombre: $nombre')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nombre);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductCategory &&
          other.id == this.id &&
          other.nombre == this.nombre);
}

class ProductCategoriesCompanion extends UpdateCompanion<ProductCategory> {
  final Value<int> id;
  final Value<String> nombre;
  const ProductCategoriesCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
  });
  ProductCategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
  }) : nombre = Value(nombre);
  static Insertable<ProductCategory> custom({
    Expression<int>? id,
    Expression<String>? nombre,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
    });
  }

  ProductCategoriesCompanion copyWith({Value<int>? id, Value<String>? nombre}) {
    return ProductCategoriesCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre')
          ..write(')'))
        .toString();
  }
}

class $ProductsTable extends Products with TableInfo<$ProductsTable, Product> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _categoriaIdMeta = const VerificationMeta(
    'categoriaId',
  );
  @override
  late final GeneratedColumn<int> categoriaId = GeneratedColumn<int>(
    'categoria_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categorias_producto (id)',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _precioMeta = const VerificationMeta('precio');
  @override
  late final GeneratedColumn<int> precio = GeneratedColumn<int>(
    'precio',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stockMeta = const VerificationMeta('stock');
  @override
  late final GeneratedColumn<int> stock = GeneratedColumn<int>(
    'stock',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _esServicioMeta = const VerificationMeta(
    'esServicio',
  );
  @override
  late final GeneratedColumn<bool> esServicio = GeneratedColumn<bool>(
    'es_servicio',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("es_servicio" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        clientDefault: () => DateTime.now().toUtc(),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoriaId,
    nombre,
    precio,
    stock,
    esServicio,
    activo,
    creadoEn,
    actualizadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'productos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Product> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
        _categoriaIdMeta,
        categoriaId.isAcceptableOrUnknown(
          data['categoria_id']!,
          _categoriaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoriaIdMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('precio')) {
      context.handle(
        _precioMeta,
        precio.isAcceptableOrUnknown(data['precio']!, _precioMeta),
      );
    } else if (isInserting) {
      context.missing(_precioMeta);
    }
    if (data.containsKey('stock')) {
      context.handle(
        _stockMeta,
        stock.isAcceptableOrUnknown(data['stock']!, _stockMeta),
      );
    }
    if (data.containsKey('es_servicio')) {
      context.handle(
        _esServicioMeta,
        esServicio.isAcceptableOrUnknown(data['es_servicio']!, _esServicioMeta),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Product map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Product(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      categoriaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}categoria_id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      precio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}precio'],
      )!,
      stock: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stock'],
      )!,
      esServicio: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}es_servicio'],
      )!,
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class Product extends DataClass implements Insertable<Product> {
  final int id;
  final int categoriaId;
  final String nombre;
  final int precio;
  final int stock;
  final bool esServicio;
  final bool activo;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  const Product({
    required this.id,
    required this.categoriaId,
    required this.nombre,
    required this.precio,
    required this.stock,
    required this.esServicio,
    required this.activo,
    required this.creadoEn,
    required this.actualizadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['categoria_id'] = Variable<int>(categoriaId);
    map['nombre'] = Variable<String>(nombre);
    map['precio'] = Variable<int>(precio);
    map['stock'] = Variable<int>(stock);
    map['es_servicio'] = Variable<bool>(esServicio);
    map['activo'] = Variable<bool>(activo);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(
      id: Value(id),
      categoriaId: Value(categoriaId),
      nombre: Value(nombre),
      precio: Value(precio),
      stock: Value(stock),
      esServicio: Value(esServicio),
      activo: Value(activo),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
    );
  }

  factory Product.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Product(
      id: serializer.fromJson<int>(json['id']),
      categoriaId: serializer.fromJson<int>(json['categoriaId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      precio: serializer.fromJson<int>(json['precio']),
      stock: serializer.fromJson<int>(json['stock']),
      esServicio: serializer.fromJson<bool>(json['esServicio']),
      activo: serializer.fromJson<bool>(json['activo']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'categoriaId': serializer.toJson<int>(categoriaId),
      'nombre': serializer.toJson<String>(nombre),
      'precio': serializer.toJson<int>(precio),
      'stock': serializer.toJson<int>(stock),
      'esServicio': serializer.toJson<bool>(esServicio),
      'activo': serializer.toJson<bool>(activo),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
    };
  }

  Product copyWith({
    int? id,
    int? categoriaId,
    String? nombre,
    int? precio,
    int? stock,
    bool? esServicio,
    bool? activo,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
  }) => Product(
    id: id ?? this.id,
    categoriaId: categoriaId ?? this.categoriaId,
    nombre: nombre ?? this.nombre,
    precio: precio ?? this.precio,
    stock: stock ?? this.stock,
    esServicio: esServicio ?? this.esServicio,
    activo: activo ?? this.activo,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
  );
  Product copyWithCompanion(ProductsCompanion data) {
    return Product(
      id: data.id.present ? data.id.value : this.id,
      categoriaId: data.categoriaId.present
          ? data.categoriaId.value
          : this.categoriaId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      precio: data.precio.present ? data.precio.value : this.precio,
      stock: data.stock.present ? data.stock.value : this.stock,
      esServicio: data.esServicio.present
          ? data.esServicio.value
          : this.esServicio,
      activo: data.activo.present ? data.activo.value : this.activo,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Product(')
          ..write('id: $id, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('nombre: $nombre, ')
          ..write('precio: $precio, ')
          ..write('stock: $stock, ')
          ..write('esServicio: $esServicio, ')
          ..write('activo: $activo, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    categoriaId,
    nombre,
    precio,
    stock,
    esServicio,
    activo,
    creadoEn,
    actualizadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Product &&
          other.id == this.id &&
          other.categoriaId == this.categoriaId &&
          other.nombre == this.nombre &&
          other.precio == this.precio &&
          other.stock == this.stock &&
          other.esServicio == this.esServicio &&
          other.activo == this.activo &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn);
}

class ProductsCompanion extends UpdateCompanion<Product> {
  final Value<int> id;
  final Value<int> categoriaId;
  final Value<String> nombre;
  final Value<int> precio;
  final Value<int> stock;
  final Value<bool> esServicio;
  final Value<bool> activo;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.precio = const Value.absent(),
    this.stock = const Value.absent(),
    this.esServicio = const Value.absent(),
    this.activo = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  });
  ProductsCompanion.insert({
    this.id = const Value.absent(),
    required int categoriaId,
    required String nombre,
    required int precio,
    this.stock = const Value.absent(),
    this.esServicio = const Value.absent(),
    this.activo = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  }) : categoriaId = Value(categoriaId),
       nombre = Value(nombre),
       precio = Value(precio);
  static Insertable<Product> custom({
    Expression<int>? id,
    Expression<int>? categoriaId,
    Expression<String>? nombre,
    Expression<int>? precio,
    Expression<int>? stock,
    Expression<bool>? esServicio,
    Expression<bool>? activo,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (nombre != null) 'nombre': nombre,
      if (precio != null) 'precio': precio,
      if (stock != null) 'stock': stock,
      if (esServicio != null) 'es_servicio': esServicio,
      if (activo != null) 'activo': activo,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
    });
  }

  ProductsCompanion copyWith({
    Value<int>? id,
    Value<int>? categoriaId,
    Value<String>? nombre,
    Value<int>? precio,
    Value<int>? stock,
    Value<bool>? esServicio,
    Value<bool>? activo,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
  }) {
    return ProductsCompanion(
      id: id ?? this.id,
      categoriaId: categoriaId ?? this.categoriaId,
      nombre: nombre ?? this.nombre,
      precio: precio ?? this.precio,
      stock: stock ?? this.stock,
      esServicio: esServicio ?? this.esServicio,
      activo: activo ?? this.activo,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<int>(categoriaId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (precio.present) {
      map['precio'] = Variable<int>(precio.value);
    }
    if (stock.present) {
      map['stock'] = Variable<int>(stock.value);
    }
    if (esServicio.present) {
      map['es_servicio'] = Variable<bool>(esServicio.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('nombre: $nombre, ')
          ..write('precio: $precio, ')
          ..write('stock: $stock, ')
          ..write('esServicio: $esServicio, ')
          ..write('activo: $activo, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }
}

class $RatesTable extends Rates with TableInfo<$RatesTable, Rate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RatesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _precioHoraMeta = const VerificationMeta(
    'precioHora',
  );
  @override
  late final GeneratedColumn<int> precioHora = GeneratedColumn<int>(
    'precio_hora',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activaMeta = const VerificationMeta('activa');
  @override
  late final GeneratedColumn<bool> activa = GeneratedColumn<bool>(
    'activa',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activa" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        clientDefault: () => DateTime.now().toUtc(),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    precioHora,
    activa,
    creadoEn,
    actualizadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tarifas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Rate> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('precio_hora')) {
      context.handle(
        _precioHoraMeta,
        precioHora.isAcceptableOrUnknown(data['precio_hora']!, _precioHoraMeta),
      );
    } else if (isInserting) {
      context.missing(_precioHoraMeta);
    }
    if (data.containsKey('activa')) {
      context.handle(
        _activaMeta,
        activa.isAcceptableOrUnknown(data['activa']!, _activaMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Rate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Rate(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      precioHora: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}precio_hora'],
      )!,
      activa: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activa'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
    );
  }

  @override
  $RatesTable createAlias(String alias) {
    return $RatesTable(attachedDatabase, alias);
  }
}

class Rate extends DataClass implements Insertable<Rate> {
  final int id;
  final String nombre;
  final int precioHora;
  final bool activa;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  const Rate({
    required this.id,
    required this.nombre,
    required this.precioHora,
    required this.activa,
    required this.creadoEn,
    required this.actualizadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    map['precio_hora'] = Variable<int>(precioHora);
    map['activa'] = Variable<bool>(activa);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    return map;
  }

  RatesCompanion toCompanion(bool nullToAbsent) {
    return RatesCompanion(
      id: Value(id),
      nombre: Value(nombre),
      precioHora: Value(precioHora),
      activa: Value(activa),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
    );
  }

  factory Rate.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Rate(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      precioHora: serializer.fromJson<int>(json['precioHora']),
      activa: serializer.fromJson<bool>(json['activa']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'precioHora': serializer.toJson<int>(precioHora),
      'activa': serializer.toJson<bool>(activa),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
    };
  }

  Rate copyWith({
    int? id,
    String? nombre,
    int? precioHora,
    bool? activa,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
  }) => Rate(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    precioHora: precioHora ?? this.precioHora,
    activa: activa ?? this.activa,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
  );
  Rate copyWithCompanion(RatesCompanion data) {
    return Rate(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      precioHora: data.precioHora.present
          ? data.precioHora.value
          : this.precioHora,
      activa: data.activa.present ? data.activa.value : this.activa,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Rate(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('precioHora: $precioHora, ')
          ..write('activa: $activa, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nombre, precioHora, activa, creadoEn, actualizadoEn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Rate &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.precioHora == this.precioHora &&
          other.activa == this.activa &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn);
}

class RatesCompanion extends UpdateCompanion<Rate> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<int> precioHora;
  final Value<bool> activa;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  const RatesCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.precioHora = const Value.absent(),
    this.activa = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  });
  RatesCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    required int precioHora,
    this.activa = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  }) : nombre = Value(nombre),
       precioHora = Value(precioHora);
  static Insertable<Rate> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<int>? precioHora,
    Expression<bool>? activa,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (precioHora != null) 'precio_hora': precioHora,
      if (activa != null) 'activa': activa,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
    });
  }

  RatesCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<int>? precioHora,
    Value<bool>? activa,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
  }) {
    return RatesCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      precioHora: precioHora ?? this.precioHora,
      activa: activa ?? this.activa,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (precioHora.present) {
      map['precio_hora'] = Variable<int>(precioHora.value);
    }
    if (activa.present) {
      map['activa'] = Variable<bool>(activa.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RatesCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('precioHora: $precioHora, ')
          ..write('activa: $activa, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }
}

class $BilliardTablesTable extends BilliardTables
    with TableInfo<$BilliardTablesTable, BilliardTable> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BilliardTablesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tarifaIdMeta = const VerificationMeta(
    'tarifaId',
  );
  @override
  late final GeneratedColumn<int> tarifaId = GeneratedColumn<int>(
    'tarifa_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tarifas (id)',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('libre'),
  );
  static const VerificationMeta _activaMeta = const VerificationMeta('activa');
  @override
  late final GeneratedColumn<bool> activa = GeneratedColumn<bool>(
    'activa',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activa" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        clientDefault: () => DateTime.now().toUtc(),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tarifaId,
    nombre,
    estado,
    activa,
    creadoEn,
    actualizadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mesas';
  @override
  VerificationContext validateIntegrity(
    Insertable<BilliardTable> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('tarifa_id')) {
      context.handle(
        _tarifaIdMeta,
        tarifaId.isAcceptableOrUnknown(data['tarifa_id']!, _tarifaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tarifaIdMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('activa')) {
      context.handle(
        _activaMeta,
        activa.isAcceptableOrUnknown(data['activa']!, _activaMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BilliardTable map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BilliardTable(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      tarifaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tarifa_id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      activa: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activa'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
    );
  }

  @override
  $BilliardTablesTable createAlias(String alias) {
    return $BilliardTablesTable(attachedDatabase, alias);
  }
}

class BilliardTable extends DataClass implements Insertable<BilliardTable> {
  final int id;
  final int tarifaId;
  final String nombre;
  final String estado;
  final bool activa;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  const BilliardTable({
    required this.id,
    required this.tarifaId,
    required this.nombre,
    required this.estado,
    required this.activa,
    required this.creadoEn,
    required this.actualizadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['tarifa_id'] = Variable<int>(tarifaId);
    map['nombre'] = Variable<String>(nombre);
    map['estado'] = Variable<String>(estado);
    map['activa'] = Variable<bool>(activa);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    return map;
  }

  BilliardTablesCompanion toCompanion(bool nullToAbsent) {
    return BilliardTablesCompanion(
      id: Value(id),
      tarifaId: Value(tarifaId),
      nombre: Value(nombre),
      estado: Value(estado),
      activa: Value(activa),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
    );
  }

  factory BilliardTable.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BilliardTable(
      id: serializer.fromJson<int>(json['id']),
      tarifaId: serializer.fromJson<int>(json['tarifaId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      estado: serializer.fromJson<String>(json['estado']),
      activa: serializer.fromJson<bool>(json['activa']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tarifaId': serializer.toJson<int>(tarifaId),
      'nombre': serializer.toJson<String>(nombre),
      'estado': serializer.toJson<String>(estado),
      'activa': serializer.toJson<bool>(activa),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
    };
  }

  BilliardTable copyWith({
    int? id,
    int? tarifaId,
    String? nombre,
    String? estado,
    bool? activa,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
  }) => BilliardTable(
    id: id ?? this.id,
    tarifaId: tarifaId ?? this.tarifaId,
    nombre: nombre ?? this.nombre,
    estado: estado ?? this.estado,
    activa: activa ?? this.activa,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
  );
  BilliardTable copyWithCompanion(BilliardTablesCompanion data) {
    return BilliardTable(
      id: data.id.present ? data.id.value : this.id,
      tarifaId: data.tarifaId.present ? data.tarifaId.value : this.tarifaId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      estado: data.estado.present ? data.estado.value : this.estado,
      activa: data.activa.present ? data.activa.value : this.activa,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BilliardTable(')
          ..write('id: $id, ')
          ..write('tarifaId: $tarifaId, ')
          ..write('nombre: $nombre, ')
          ..write('estado: $estado, ')
          ..write('activa: $activa, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tarifaId,
    nombre,
    estado,
    activa,
    creadoEn,
    actualizadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BilliardTable &&
          other.id == this.id &&
          other.tarifaId == this.tarifaId &&
          other.nombre == this.nombre &&
          other.estado == this.estado &&
          other.activa == this.activa &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn);
}

class BilliardTablesCompanion extends UpdateCompanion<BilliardTable> {
  final Value<int> id;
  final Value<int> tarifaId;
  final Value<String> nombre;
  final Value<String> estado;
  final Value<bool> activa;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  const BilliardTablesCompanion({
    this.id = const Value.absent(),
    this.tarifaId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.estado = const Value.absent(),
    this.activa = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  });
  BilliardTablesCompanion.insert({
    this.id = const Value.absent(),
    required int tarifaId,
    required String nombre,
    this.estado = const Value.absent(),
    this.activa = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  }) : tarifaId = Value(tarifaId),
       nombre = Value(nombre);
  static Insertable<BilliardTable> custom({
    Expression<int>? id,
    Expression<int>? tarifaId,
    Expression<String>? nombre,
    Expression<String>? estado,
    Expression<bool>? activa,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tarifaId != null) 'tarifa_id': tarifaId,
      if (nombre != null) 'nombre': nombre,
      if (estado != null) 'estado': estado,
      if (activa != null) 'activa': activa,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
    });
  }

  BilliardTablesCompanion copyWith({
    Value<int>? id,
    Value<int>? tarifaId,
    Value<String>? nombre,
    Value<String>? estado,
    Value<bool>? activa,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
  }) {
    return BilliardTablesCompanion(
      id: id ?? this.id,
      tarifaId: tarifaId ?? this.tarifaId,
      nombre: nombre ?? this.nombre,
      estado: estado ?? this.estado,
      activa: activa ?? this.activa,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tarifaId.present) {
      map['tarifa_id'] = Variable<int>(tarifaId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (activa.present) {
      map['activa'] = Variable<bool>(activa.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BilliardTablesCompanion(')
          ..write('id: $id, ')
          ..write('tarifaId: $tarifaId, ')
          ..write('nombre: $nombre, ')
          ..write('estado: $estado, ')
          ..write('activa: $activa, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }
}

class $GameSessionsTable extends GameSessions
    with TableInfo<$GameSessionsTable, GameSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GameSessionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _mesaIdMeta = const VerificationMeta('mesaId');
  @override
  late final GeneratedColumn<int> mesaId = GeneratedColumn<int>(
    'mesa_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES mesas (id)',
    ),
  );
  static const VerificationMeta _tarifaIdMeta = const VerificationMeta(
    'tarifaId',
  );
  @override
  late final GeneratedColumn<int> tarifaId = GeneratedColumn<int>(
    'tarifa_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tarifas (id)',
    ),
  );
  static const VerificationMeta _precioHoraMeta = const VerificationMeta(
    'precioHora',
  );
  @override
  late final GeneratedColumn<int> precioHora = GeneratedColumn<int>(
    'precio_hora',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _abiertaPorUsuarioIdMeta =
      const VerificationMeta('abiertaPorUsuarioId');
  @override
  late final GeneratedColumn<int> abiertaPorUsuarioId = GeneratedColumn<int>(
    'abierta_por_usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  static const VerificationMeta _modalidadMeta = const VerificationMeta(
    'modalidad',
  );
  @override
  late final GeneratedColumn<String> modalidad = GeneratedColumn<String>(
    'modalidad',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('libre'),
  );
  static const VerificationMeta _minutosContratadosMeta =
      const VerificationMeta('minutosContratados');
  @override
  late final GeneratedColumn<int> minutosContratados = GeneratedColumn<int>(
    'minutos_contratados',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('activa'),
  );
  static const VerificationMeta _iniciadaEnMeta = const VerificationMeta(
    'iniciadaEn',
  );
  @override
  late final GeneratedColumn<DateTime> iniciadaEn = GeneratedColumn<DateTime>(
    'iniciada_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finalizadaEnMeta = const VerificationMeta(
    'finalizadaEn',
  );
  @override
  late final GeneratedColumn<DateTime> finalizadaEn = GeneratedColumn<DateTime>(
    'finalizada_en',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notasMeta = const VerificationMeta('notas');
  @override
  late final GeneratedColumn<String> notas = GeneratedColumn<String>(
    'notas',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        clientDefault: () => DateTime.now().toUtc(),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mesaId,
    tarifaId,
    precioHora,
    abiertaPorUsuarioId,
    modalidad,
    minutosContratados,
    estado,
    iniciadaEn,
    finalizadaEn,
    notas,
    creadoEn,
    actualizadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sesiones_juego';
  @override
  VerificationContext validateIntegrity(
    Insertable<GameSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('mesa_id')) {
      context.handle(
        _mesaIdMeta,
        mesaId.isAcceptableOrUnknown(data['mesa_id']!, _mesaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mesaIdMeta);
    }
    if (data.containsKey('tarifa_id')) {
      context.handle(
        _tarifaIdMeta,
        tarifaId.isAcceptableOrUnknown(data['tarifa_id']!, _tarifaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tarifaIdMeta);
    }
    if (data.containsKey('precio_hora')) {
      context.handle(
        _precioHoraMeta,
        precioHora.isAcceptableOrUnknown(data['precio_hora']!, _precioHoraMeta),
      );
    } else if (isInserting) {
      context.missing(_precioHoraMeta);
    }
    if (data.containsKey('abierta_por_usuario_id')) {
      context.handle(
        _abiertaPorUsuarioIdMeta,
        abiertaPorUsuarioId.isAcceptableOrUnknown(
          data['abierta_por_usuario_id']!,
          _abiertaPorUsuarioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_abiertaPorUsuarioIdMeta);
    }
    if (data.containsKey('modalidad')) {
      context.handle(
        _modalidadMeta,
        modalidad.isAcceptableOrUnknown(data['modalidad']!, _modalidadMeta),
      );
    }
    if (data.containsKey('minutos_contratados')) {
      context.handle(
        _minutosContratadosMeta,
        minutosContratados.isAcceptableOrUnknown(
          data['minutos_contratados']!,
          _minutosContratadosMeta,
        ),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('iniciada_en')) {
      context.handle(
        _iniciadaEnMeta,
        iniciadaEn.isAcceptableOrUnknown(data['iniciada_en']!, _iniciadaEnMeta),
      );
    } else if (isInserting) {
      context.missing(_iniciadaEnMeta);
    }
    if (data.containsKey('finalizada_en')) {
      context.handle(
        _finalizadaEnMeta,
        finalizadaEn.isAcceptableOrUnknown(
          data['finalizada_en']!,
          _finalizadaEnMeta,
        ),
      );
    }
    if (data.containsKey('notas')) {
      context.handle(
        _notasMeta,
        notas.isAcceptableOrUnknown(data['notas']!, _notasMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GameSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GameSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      mesaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mesa_id'],
      )!,
      tarifaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tarifa_id'],
      )!,
      precioHora: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}precio_hora'],
      )!,
      abiertaPorUsuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}abierta_por_usuario_id'],
      )!,
      modalidad: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modalidad'],
      )!,
      minutosContratados: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutos_contratados'],
      ),
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      iniciadaEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}iniciada_en'],
      )!,
      finalizadaEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}finalizada_en'],
      ),
      notas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notas'],
      ),
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
    );
  }

  @override
  $GameSessionsTable createAlias(String alias) {
    return $GameSessionsTable(attachedDatabase, alias);
  }
}

class GameSession extends DataClass implements Insertable<GameSession> {
  final int id;
  final int mesaId;
  final int tarifaId;
  final int precioHora;
  final int abiertaPorUsuarioId;
  final String modalidad;
  final int? minutosContratados;
  final String estado;
  final DateTime iniciadaEn;
  final DateTime? finalizadaEn;
  final String? notas;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  const GameSession({
    required this.id,
    required this.mesaId,
    required this.tarifaId,
    required this.precioHora,
    required this.abiertaPorUsuarioId,
    required this.modalidad,
    this.minutosContratados,
    required this.estado,
    required this.iniciadaEn,
    this.finalizadaEn,
    this.notas,
    required this.creadoEn,
    required this.actualizadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['mesa_id'] = Variable<int>(mesaId);
    map['tarifa_id'] = Variable<int>(tarifaId);
    map['precio_hora'] = Variable<int>(precioHora);
    map['abierta_por_usuario_id'] = Variable<int>(abiertaPorUsuarioId);
    map['modalidad'] = Variable<String>(modalidad);
    if (!nullToAbsent || minutosContratados != null) {
      map['minutos_contratados'] = Variable<int>(minutosContratados);
    }
    map['estado'] = Variable<String>(estado);
    map['iniciada_en'] = Variable<DateTime>(iniciadaEn);
    if (!nullToAbsent || finalizadaEn != null) {
      map['finalizada_en'] = Variable<DateTime>(finalizadaEn);
    }
    if (!nullToAbsent || notas != null) {
      map['notas'] = Variable<String>(notas);
    }
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    return map;
  }

  GameSessionsCompanion toCompanion(bool nullToAbsent) {
    return GameSessionsCompanion(
      id: Value(id),
      mesaId: Value(mesaId),
      tarifaId: Value(tarifaId),
      precioHora: Value(precioHora),
      abiertaPorUsuarioId: Value(abiertaPorUsuarioId),
      modalidad: Value(modalidad),
      minutosContratados: minutosContratados == null && nullToAbsent
          ? const Value.absent()
          : Value(minutosContratados),
      estado: Value(estado),
      iniciadaEn: Value(iniciadaEn),
      finalizadaEn: finalizadaEn == null && nullToAbsent
          ? const Value.absent()
          : Value(finalizadaEn),
      notas: notas == null && nullToAbsent
          ? const Value.absent()
          : Value(notas),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
    );
  }

  factory GameSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GameSession(
      id: serializer.fromJson<int>(json['id']),
      mesaId: serializer.fromJson<int>(json['mesaId']),
      tarifaId: serializer.fromJson<int>(json['tarifaId']),
      precioHora: serializer.fromJson<int>(json['precioHora']),
      abiertaPorUsuarioId: serializer.fromJson<int>(
        json['abiertaPorUsuarioId'],
      ),
      modalidad: serializer.fromJson<String>(json['modalidad']),
      minutosContratados: serializer.fromJson<int?>(json['minutosContratados']),
      estado: serializer.fromJson<String>(json['estado']),
      iniciadaEn: serializer.fromJson<DateTime>(json['iniciadaEn']),
      finalizadaEn: serializer.fromJson<DateTime?>(json['finalizadaEn']),
      notas: serializer.fromJson<String?>(json['notas']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'mesaId': serializer.toJson<int>(mesaId),
      'tarifaId': serializer.toJson<int>(tarifaId),
      'precioHora': serializer.toJson<int>(precioHora),
      'abiertaPorUsuarioId': serializer.toJson<int>(abiertaPorUsuarioId),
      'modalidad': serializer.toJson<String>(modalidad),
      'minutosContratados': serializer.toJson<int?>(minutosContratados),
      'estado': serializer.toJson<String>(estado),
      'iniciadaEn': serializer.toJson<DateTime>(iniciadaEn),
      'finalizadaEn': serializer.toJson<DateTime?>(finalizadaEn),
      'notas': serializer.toJson<String?>(notas),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
    };
  }

  GameSession copyWith({
    int? id,
    int? mesaId,
    int? tarifaId,
    int? precioHora,
    int? abiertaPorUsuarioId,
    String? modalidad,
    Value<int?> minutosContratados = const Value.absent(),
    String? estado,
    DateTime? iniciadaEn,
    Value<DateTime?> finalizadaEn = const Value.absent(),
    Value<String?> notas = const Value.absent(),
    DateTime? creadoEn,
    DateTime? actualizadoEn,
  }) => GameSession(
    id: id ?? this.id,
    mesaId: mesaId ?? this.mesaId,
    tarifaId: tarifaId ?? this.tarifaId,
    precioHora: precioHora ?? this.precioHora,
    abiertaPorUsuarioId: abiertaPorUsuarioId ?? this.abiertaPorUsuarioId,
    modalidad: modalidad ?? this.modalidad,
    minutosContratados: minutosContratados.present
        ? minutosContratados.value
        : this.minutosContratados,
    estado: estado ?? this.estado,
    iniciadaEn: iniciadaEn ?? this.iniciadaEn,
    finalizadaEn: finalizadaEn.present ? finalizadaEn.value : this.finalizadaEn,
    notas: notas.present ? notas.value : this.notas,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
  );
  GameSession copyWithCompanion(GameSessionsCompanion data) {
    return GameSession(
      id: data.id.present ? data.id.value : this.id,
      mesaId: data.mesaId.present ? data.mesaId.value : this.mesaId,
      tarifaId: data.tarifaId.present ? data.tarifaId.value : this.tarifaId,
      precioHora: data.precioHora.present
          ? data.precioHora.value
          : this.precioHora,
      abiertaPorUsuarioId: data.abiertaPorUsuarioId.present
          ? data.abiertaPorUsuarioId.value
          : this.abiertaPorUsuarioId,
      modalidad: data.modalidad.present ? data.modalidad.value : this.modalidad,
      minutosContratados: data.minutosContratados.present
          ? data.minutosContratados.value
          : this.minutosContratados,
      estado: data.estado.present ? data.estado.value : this.estado,
      iniciadaEn: data.iniciadaEn.present
          ? data.iniciadaEn.value
          : this.iniciadaEn,
      finalizadaEn: data.finalizadaEn.present
          ? data.finalizadaEn.value
          : this.finalizadaEn,
      notas: data.notas.present ? data.notas.value : this.notas,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GameSession(')
          ..write('id: $id, ')
          ..write('mesaId: $mesaId, ')
          ..write('tarifaId: $tarifaId, ')
          ..write('precioHora: $precioHora, ')
          ..write('abiertaPorUsuarioId: $abiertaPorUsuarioId, ')
          ..write('modalidad: $modalidad, ')
          ..write('minutosContratados: $minutosContratados, ')
          ..write('estado: $estado, ')
          ..write('iniciadaEn: $iniciadaEn, ')
          ..write('finalizadaEn: $finalizadaEn, ')
          ..write('notas: $notas, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    mesaId,
    tarifaId,
    precioHora,
    abiertaPorUsuarioId,
    modalidad,
    minutosContratados,
    estado,
    iniciadaEn,
    finalizadaEn,
    notas,
    creadoEn,
    actualizadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GameSession &&
          other.id == this.id &&
          other.mesaId == this.mesaId &&
          other.tarifaId == this.tarifaId &&
          other.precioHora == this.precioHora &&
          other.abiertaPorUsuarioId == this.abiertaPorUsuarioId &&
          other.modalidad == this.modalidad &&
          other.minutosContratados == this.minutosContratados &&
          other.estado == this.estado &&
          other.iniciadaEn == this.iniciadaEn &&
          other.finalizadaEn == this.finalizadaEn &&
          other.notas == this.notas &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn);
}

class GameSessionsCompanion extends UpdateCompanion<GameSession> {
  final Value<int> id;
  final Value<int> mesaId;
  final Value<int> tarifaId;
  final Value<int> precioHora;
  final Value<int> abiertaPorUsuarioId;
  final Value<String> modalidad;
  final Value<int?> minutosContratados;
  final Value<String> estado;
  final Value<DateTime> iniciadaEn;
  final Value<DateTime?> finalizadaEn;
  final Value<String?> notas;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  const GameSessionsCompanion({
    this.id = const Value.absent(),
    this.mesaId = const Value.absent(),
    this.tarifaId = const Value.absent(),
    this.precioHora = const Value.absent(),
    this.abiertaPorUsuarioId = const Value.absent(),
    this.modalidad = const Value.absent(),
    this.minutosContratados = const Value.absent(),
    this.estado = const Value.absent(),
    this.iniciadaEn = const Value.absent(),
    this.finalizadaEn = const Value.absent(),
    this.notas = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  });
  GameSessionsCompanion.insert({
    this.id = const Value.absent(),
    required int mesaId,
    required int tarifaId,
    required int precioHora,
    required int abiertaPorUsuarioId,
    this.modalidad = const Value.absent(),
    this.minutosContratados = const Value.absent(),
    this.estado = const Value.absent(),
    required DateTime iniciadaEn,
    this.finalizadaEn = const Value.absent(),
    this.notas = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  }) : mesaId = Value(mesaId),
       tarifaId = Value(tarifaId),
       precioHora = Value(precioHora),
       abiertaPorUsuarioId = Value(abiertaPorUsuarioId),
       iniciadaEn = Value(iniciadaEn);
  static Insertable<GameSession> custom({
    Expression<int>? id,
    Expression<int>? mesaId,
    Expression<int>? tarifaId,
    Expression<int>? precioHora,
    Expression<int>? abiertaPorUsuarioId,
    Expression<String>? modalidad,
    Expression<int>? minutosContratados,
    Expression<String>? estado,
    Expression<DateTime>? iniciadaEn,
    Expression<DateTime>? finalizadaEn,
    Expression<String>? notas,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mesaId != null) 'mesa_id': mesaId,
      if (tarifaId != null) 'tarifa_id': tarifaId,
      if (precioHora != null) 'precio_hora': precioHora,
      if (abiertaPorUsuarioId != null)
        'abierta_por_usuario_id': abiertaPorUsuarioId,
      if (modalidad != null) 'modalidad': modalidad,
      if (minutosContratados != null) 'minutos_contratados': minutosContratados,
      if (estado != null) 'estado': estado,
      if (iniciadaEn != null) 'iniciada_en': iniciadaEn,
      if (finalizadaEn != null) 'finalizada_en': finalizadaEn,
      if (notas != null) 'notas': notas,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
    });
  }

  GameSessionsCompanion copyWith({
    Value<int>? id,
    Value<int>? mesaId,
    Value<int>? tarifaId,
    Value<int>? precioHora,
    Value<int>? abiertaPorUsuarioId,
    Value<String>? modalidad,
    Value<int?>? minutosContratados,
    Value<String>? estado,
    Value<DateTime>? iniciadaEn,
    Value<DateTime?>? finalizadaEn,
    Value<String?>? notas,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
  }) {
    return GameSessionsCompanion(
      id: id ?? this.id,
      mesaId: mesaId ?? this.mesaId,
      tarifaId: tarifaId ?? this.tarifaId,
      precioHora: precioHora ?? this.precioHora,
      abiertaPorUsuarioId: abiertaPorUsuarioId ?? this.abiertaPorUsuarioId,
      modalidad: modalidad ?? this.modalidad,
      minutosContratados: minutosContratados ?? this.minutosContratados,
      estado: estado ?? this.estado,
      iniciadaEn: iniciadaEn ?? this.iniciadaEn,
      finalizadaEn: finalizadaEn ?? this.finalizadaEn,
      notas: notas ?? this.notas,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (mesaId.present) {
      map['mesa_id'] = Variable<int>(mesaId.value);
    }
    if (tarifaId.present) {
      map['tarifa_id'] = Variable<int>(tarifaId.value);
    }
    if (precioHora.present) {
      map['precio_hora'] = Variable<int>(precioHora.value);
    }
    if (abiertaPorUsuarioId.present) {
      map['abierta_por_usuario_id'] = Variable<int>(abiertaPorUsuarioId.value);
    }
    if (modalidad.present) {
      map['modalidad'] = Variable<String>(modalidad.value);
    }
    if (minutosContratados.present) {
      map['minutos_contratados'] = Variable<int>(minutosContratados.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (iniciadaEn.present) {
      map['iniciada_en'] = Variable<DateTime>(iniciadaEn.value);
    }
    if (finalizadaEn.present) {
      map['finalizada_en'] = Variable<DateTime>(finalizadaEn.value);
    }
    if (notas.present) {
      map['notas'] = Variable<String>(notas.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GameSessionsCompanion(')
          ..write('id: $id, ')
          ..write('mesaId: $mesaId, ')
          ..write('tarifaId: $tarifaId, ')
          ..write('precioHora: $precioHora, ')
          ..write('abiertaPorUsuarioId: $abiertaPorUsuarioId, ')
          ..write('modalidad: $modalidad, ')
          ..write('minutosContratados: $minutosContratados, ')
          ..write('estado: $estado, ')
          ..write('iniciadaEn: $iniciadaEn, ')
          ..write('finalizadaEn: $finalizadaEn, ')
          ..write('notas: $notas, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }
}

class $SessionPausesTable extends SessionPauses
    with TableInfo<$SessionPausesTable, SessionPause> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionPausesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sesionJuegoIdMeta = const VerificationMeta(
    'sesionJuegoId',
  );
  @override
  late final GeneratedColumn<int> sesionJuegoId = GeneratedColumn<int>(
    'sesion_juego_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sesiones_juego (id)',
    ),
  );
  static const VerificationMeta _pausadaEnMeta = const VerificationMeta(
    'pausadaEn',
  );
  @override
  late final GeneratedColumn<DateTime> pausadaEn = GeneratedColumn<DateTime>(
    'pausada_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reanudadaEnMeta = const VerificationMeta(
    'reanudadaEn',
  );
  @override
  late final GeneratedColumn<DateTime> reanudadaEn = GeneratedColumn<DateTime>(
    'reanudada_en',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sesionJuegoId,
    pausadaEn,
    reanudadaEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pausas_sesion';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionPause> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sesion_juego_id')) {
      context.handle(
        _sesionJuegoIdMeta,
        sesionJuegoId.isAcceptableOrUnknown(
          data['sesion_juego_id']!,
          _sesionJuegoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sesionJuegoIdMeta);
    }
    if (data.containsKey('pausada_en')) {
      context.handle(
        _pausadaEnMeta,
        pausadaEn.isAcceptableOrUnknown(data['pausada_en']!, _pausadaEnMeta),
      );
    } else if (isInserting) {
      context.missing(_pausadaEnMeta);
    }
    if (data.containsKey('reanudada_en')) {
      context.handle(
        _reanudadaEnMeta,
        reanudadaEn.isAcceptableOrUnknown(
          data['reanudada_en']!,
          _reanudadaEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionPause map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionPause(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sesionJuegoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sesion_juego_id'],
      )!,
      pausadaEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}pausada_en'],
      )!,
      reanudadaEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reanudada_en'],
      ),
    );
  }

  @override
  $SessionPausesTable createAlias(String alias) {
    return $SessionPausesTable(attachedDatabase, alias);
  }
}

class SessionPause extends DataClass implements Insertable<SessionPause> {
  final int id;
  final int sesionJuegoId;
  final DateTime pausadaEn;
  final DateTime? reanudadaEn;
  const SessionPause({
    required this.id,
    required this.sesionJuegoId,
    required this.pausadaEn,
    this.reanudadaEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sesion_juego_id'] = Variable<int>(sesionJuegoId);
    map['pausada_en'] = Variable<DateTime>(pausadaEn);
    if (!nullToAbsent || reanudadaEn != null) {
      map['reanudada_en'] = Variable<DateTime>(reanudadaEn);
    }
    return map;
  }

  SessionPausesCompanion toCompanion(bool nullToAbsent) {
    return SessionPausesCompanion(
      id: Value(id),
      sesionJuegoId: Value(sesionJuegoId),
      pausadaEn: Value(pausadaEn),
      reanudadaEn: reanudadaEn == null && nullToAbsent
          ? const Value.absent()
          : Value(reanudadaEn),
    );
  }

  factory SessionPause.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionPause(
      id: serializer.fromJson<int>(json['id']),
      sesionJuegoId: serializer.fromJson<int>(json['sesionJuegoId']),
      pausadaEn: serializer.fromJson<DateTime>(json['pausadaEn']),
      reanudadaEn: serializer.fromJson<DateTime?>(json['reanudadaEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sesionJuegoId': serializer.toJson<int>(sesionJuegoId),
      'pausadaEn': serializer.toJson<DateTime>(pausadaEn),
      'reanudadaEn': serializer.toJson<DateTime?>(reanudadaEn),
    };
  }

  SessionPause copyWith({
    int? id,
    int? sesionJuegoId,
    DateTime? pausadaEn,
    Value<DateTime?> reanudadaEn = const Value.absent(),
  }) => SessionPause(
    id: id ?? this.id,
    sesionJuegoId: sesionJuegoId ?? this.sesionJuegoId,
    pausadaEn: pausadaEn ?? this.pausadaEn,
    reanudadaEn: reanudadaEn.present ? reanudadaEn.value : this.reanudadaEn,
  );
  SessionPause copyWithCompanion(SessionPausesCompanion data) {
    return SessionPause(
      id: data.id.present ? data.id.value : this.id,
      sesionJuegoId: data.sesionJuegoId.present
          ? data.sesionJuegoId.value
          : this.sesionJuegoId,
      pausadaEn: data.pausadaEn.present ? data.pausadaEn.value : this.pausadaEn,
      reanudadaEn: data.reanudadaEn.present
          ? data.reanudadaEn.value
          : this.reanudadaEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionPause(')
          ..write('id: $id, ')
          ..write('sesionJuegoId: $sesionJuegoId, ')
          ..write('pausadaEn: $pausadaEn, ')
          ..write('reanudadaEn: $reanudadaEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, sesionJuegoId, pausadaEn, reanudadaEn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionPause &&
          other.id == this.id &&
          other.sesionJuegoId == this.sesionJuegoId &&
          other.pausadaEn == this.pausadaEn &&
          other.reanudadaEn == this.reanudadaEn);
}

class SessionPausesCompanion extends UpdateCompanion<SessionPause> {
  final Value<int> id;
  final Value<int> sesionJuegoId;
  final Value<DateTime> pausadaEn;
  final Value<DateTime?> reanudadaEn;
  const SessionPausesCompanion({
    this.id = const Value.absent(),
    this.sesionJuegoId = const Value.absent(),
    this.pausadaEn = const Value.absent(),
    this.reanudadaEn = const Value.absent(),
  });
  SessionPausesCompanion.insert({
    this.id = const Value.absent(),
    required int sesionJuegoId,
    required DateTime pausadaEn,
    this.reanudadaEn = const Value.absent(),
  }) : sesionJuegoId = Value(sesionJuegoId),
       pausadaEn = Value(pausadaEn);
  static Insertable<SessionPause> custom({
    Expression<int>? id,
    Expression<int>? sesionJuegoId,
    Expression<DateTime>? pausadaEn,
    Expression<DateTime>? reanudadaEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sesionJuegoId != null) 'sesion_juego_id': sesionJuegoId,
      if (pausadaEn != null) 'pausada_en': pausadaEn,
      if (reanudadaEn != null) 'reanudada_en': reanudadaEn,
    });
  }

  SessionPausesCompanion copyWith({
    Value<int>? id,
    Value<int>? sesionJuegoId,
    Value<DateTime>? pausadaEn,
    Value<DateTime?>? reanudadaEn,
  }) {
    return SessionPausesCompanion(
      id: id ?? this.id,
      sesionJuegoId: sesionJuegoId ?? this.sesionJuegoId,
      pausadaEn: pausadaEn ?? this.pausadaEn,
      reanudadaEn: reanudadaEn ?? this.reanudadaEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sesionJuegoId.present) {
      map['sesion_juego_id'] = Variable<int>(sesionJuegoId.value);
    }
    if (pausadaEn.present) {
      map['pausada_en'] = Variable<DateTime>(pausadaEn.value);
    }
    if (reanudadaEn.present) {
      map['reanudada_en'] = Variable<DateTime>(reanudadaEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionPausesCompanion(')
          ..write('id: $id, ')
          ..write('sesionJuegoId: $sesionJuegoId, ')
          ..write('pausadaEn: $pausadaEn, ')
          ..write('reanudadaEn: $reanudadaEn')
          ..write(')'))
        .toString();
  }
}

class $TableChangesTable extends TableChanges
    with TableInfo<$TableChangesTable, TableChange> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TableChangesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sesionJuegoIdMeta = const VerificationMeta(
    'sesionJuegoId',
  );
  @override
  late final GeneratedColumn<int> sesionJuegoId = GeneratedColumn<int>(
    'sesion_juego_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sesiones_juego (id)',
    ),
  );
  static const VerificationMeta _mesaOrigenIdMeta = const VerificationMeta(
    'mesaOrigenId',
  );
  @override
  late final GeneratedColumn<int> mesaOrigenId = GeneratedColumn<int>(
    'mesa_origen_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES mesas (id)',
    ),
  );
  static const VerificationMeta _mesaDestinoIdMeta = const VerificationMeta(
    'mesaDestinoId',
  );
  @override
  late final GeneratedColumn<int> mesaDestinoId = GeneratedColumn<int>(
    'mesa_destino_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES mesas (id)',
    ),
  );
  static const VerificationMeta _cambiadaEnMeta = const VerificationMeta(
    'cambiadaEn',
  );
  @override
  late final GeneratedColumn<DateTime> cambiadaEn = GeneratedColumn<DateTime>(
    'cambiada_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minutosJugadosMeta = const VerificationMeta(
    'minutosJugados',
  );
  @override
  late final GeneratedColumn<int> minutosJugados = GeneratedColumn<int>(
    'minutos_jugados',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _precioHoraMeta = const VerificationMeta(
    'precioHora',
  );
  @override
  late final GeneratedColumn<int> precioHora = GeneratedColumn<int>(
    'precio_hora',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoMeta = const VerificationMeta('monto');
  @override
  late final GeneratedColumn<int> monto = GeneratedColumn<int>(
    'monto',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sesionJuegoId,
    mesaOrigenId,
    mesaDestinoId,
    cambiadaEn,
    minutosJugados,
    precioHora,
    monto,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cambios_mesa';
  @override
  VerificationContext validateIntegrity(
    Insertable<TableChange> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sesion_juego_id')) {
      context.handle(
        _sesionJuegoIdMeta,
        sesionJuegoId.isAcceptableOrUnknown(
          data['sesion_juego_id']!,
          _sesionJuegoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sesionJuegoIdMeta);
    }
    if (data.containsKey('mesa_origen_id')) {
      context.handle(
        _mesaOrigenIdMeta,
        mesaOrigenId.isAcceptableOrUnknown(
          data['mesa_origen_id']!,
          _mesaOrigenIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mesaOrigenIdMeta);
    }
    if (data.containsKey('mesa_destino_id')) {
      context.handle(
        _mesaDestinoIdMeta,
        mesaDestinoId.isAcceptableOrUnknown(
          data['mesa_destino_id']!,
          _mesaDestinoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mesaDestinoIdMeta);
    }
    if (data.containsKey('cambiada_en')) {
      context.handle(
        _cambiadaEnMeta,
        cambiadaEn.isAcceptableOrUnknown(data['cambiada_en']!, _cambiadaEnMeta),
      );
    } else if (isInserting) {
      context.missing(_cambiadaEnMeta);
    }
    if (data.containsKey('minutos_jugados')) {
      context.handle(
        _minutosJugadosMeta,
        minutosJugados.isAcceptableOrUnknown(
          data['minutos_jugados']!,
          _minutosJugadosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_minutosJugadosMeta);
    }
    if (data.containsKey('precio_hora')) {
      context.handle(
        _precioHoraMeta,
        precioHora.isAcceptableOrUnknown(data['precio_hora']!, _precioHoraMeta),
      );
    } else if (isInserting) {
      context.missing(_precioHoraMeta);
    }
    if (data.containsKey('monto')) {
      context.handle(
        _montoMeta,
        monto.isAcceptableOrUnknown(data['monto']!, _montoMeta),
      );
    } else if (isInserting) {
      context.missing(_montoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TableChange map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TableChange(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sesionJuegoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sesion_juego_id'],
      )!,
      mesaOrigenId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mesa_origen_id'],
      )!,
      mesaDestinoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mesa_destino_id'],
      )!,
      cambiadaEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cambiada_en'],
      )!,
      minutosJugados: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutos_jugados'],
      )!,
      precioHora: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}precio_hora'],
      )!,
      monto: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto'],
      )!,
    );
  }

  @override
  $TableChangesTable createAlias(String alias) {
    return $TableChangesTable(attachedDatabase, alias);
  }
}

class TableChange extends DataClass implements Insertable<TableChange> {
  final int id;
  final int sesionJuegoId;
  final int mesaOrigenId;
  final int mesaDestinoId;
  final DateTime cambiadaEn;
  final int minutosJugados;
  final int precioHora;
  final int monto;
  const TableChange({
    required this.id,
    required this.sesionJuegoId,
    required this.mesaOrigenId,
    required this.mesaDestinoId,
    required this.cambiadaEn,
    required this.minutosJugados,
    required this.precioHora,
    required this.monto,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sesion_juego_id'] = Variable<int>(sesionJuegoId);
    map['mesa_origen_id'] = Variable<int>(mesaOrigenId);
    map['mesa_destino_id'] = Variable<int>(mesaDestinoId);
    map['cambiada_en'] = Variable<DateTime>(cambiadaEn);
    map['minutos_jugados'] = Variable<int>(minutosJugados);
    map['precio_hora'] = Variable<int>(precioHora);
    map['monto'] = Variable<int>(monto);
    return map;
  }

  TableChangesCompanion toCompanion(bool nullToAbsent) {
    return TableChangesCompanion(
      id: Value(id),
      sesionJuegoId: Value(sesionJuegoId),
      mesaOrigenId: Value(mesaOrigenId),
      mesaDestinoId: Value(mesaDestinoId),
      cambiadaEn: Value(cambiadaEn),
      minutosJugados: Value(minutosJugados),
      precioHora: Value(precioHora),
      monto: Value(monto),
    );
  }

  factory TableChange.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TableChange(
      id: serializer.fromJson<int>(json['id']),
      sesionJuegoId: serializer.fromJson<int>(json['sesionJuegoId']),
      mesaOrigenId: serializer.fromJson<int>(json['mesaOrigenId']),
      mesaDestinoId: serializer.fromJson<int>(json['mesaDestinoId']),
      cambiadaEn: serializer.fromJson<DateTime>(json['cambiadaEn']),
      minutosJugados: serializer.fromJson<int>(json['minutosJugados']),
      precioHora: serializer.fromJson<int>(json['precioHora']),
      monto: serializer.fromJson<int>(json['monto']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sesionJuegoId': serializer.toJson<int>(sesionJuegoId),
      'mesaOrigenId': serializer.toJson<int>(mesaOrigenId),
      'mesaDestinoId': serializer.toJson<int>(mesaDestinoId),
      'cambiadaEn': serializer.toJson<DateTime>(cambiadaEn),
      'minutosJugados': serializer.toJson<int>(minutosJugados),
      'precioHora': serializer.toJson<int>(precioHora),
      'monto': serializer.toJson<int>(monto),
    };
  }

  TableChange copyWith({
    int? id,
    int? sesionJuegoId,
    int? mesaOrigenId,
    int? mesaDestinoId,
    DateTime? cambiadaEn,
    int? minutosJugados,
    int? precioHora,
    int? monto,
  }) => TableChange(
    id: id ?? this.id,
    sesionJuegoId: sesionJuegoId ?? this.sesionJuegoId,
    mesaOrigenId: mesaOrigenId ?? this.mesaOrigenId,
    mesaDestinoId: mesaDestinoId ?? this.mesaDestinoId,
    cambiadaEn: cambiadaEn ?? this.cambiadaEn,
    minutosJugados: minutosJugados ?? this.minutosJugados,
    precioHora: precioHora ?? this.precioHora,
    monto: monto ?? this.monto,
  );
  TableChange copyWithCompanion(TableChangesCompanion data) {
    return TableChange(
      id: data.id.present ? data.id.value : this.id,
      sesionJuegoId: data.sesionJuegoId.present
          ? data.sesionJuegoId.value
          : this.sesionJuegoId,
      mesaOrigenId: data.mesaOrigenId.present
          ? data.mesaOrigenId.value
          : this.mesaOrigenId,
      mesaDestinoId: data.mesaDestinoId.present
          ? data.mesaDestinoId.value
          : this.mesaDestinoId,
      cambiadaEn: data.cambiadaEn.present
          ? data.cambiadaEn.value
          : this.cambiadaEn,
      minutosJugados: data.minutosJugados.present
          ? data.minutosJugados.value
          : this.minutosJugados,
      precioHora: data.precioHora.present
          ? data.precioHora.value
          : this.precioHora,
      monto: data.monto.present ? data.monto.value : this.monto,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TableChange(')
          ..write('id: $id, ')
          ..write('sesionJuegoId: $sesionJuegoId, ')
          ..write('mesaOrigenId: $mesaOrigenId, ')
          ..write('mesaDestinoId: $mesaDestinoId, ')
          ..write('cambiadaEn: $cambiadaEn, ')
          ..write('minutosJugados: $minutosJugados, ')
          ..write('precioHora: $precioHora, ')
          ..write('monto: $monto')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sesionJuegoId,
    mesaOrigenId,
    mesaDestinoId,
    cambiadaEn,
    minutosJugados,
    precioHora,
    monto,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TableChange &&
          other.id == this.id &&
          other.sesionJuegoId == this.sesionJuegoId &&
          other.mesaOrigenId == this.mesaOrigenId &&
          other.mesaDestinoId == this.mesaDestinoId &&
          other.cambiadaEn == this.cambiadaEn &&
          other.minutosJugados == this.minutosJugados &&
          other.precioHora == this.precioHora &&
          other.monto == this.monto);
}

class TableChangesCompanion extends UpdateCompanion<TableChange> {
  final Value<int> id;
  final Value<int> sesionJuegoId;
  final Value<int> mesaOrigenId;
  final Value<int> mesaDestinoId;
  final Value<DateTime> cambiadaEn;
  final Value<int> minutosJugados;
  final Value<int> precioHora;
  final Value<int> monto;
  const TableChangesCompanion({
    this.id = const Value.absent(),
    this.sesionJuegoId = const Value.absent(),
    this.mesaOrigenId = const Value.absent(),
    this.mesaDestinoId = const Value.absent(),
    this.cambiadaEn = const Value.absent(),
    this.minutosJugados = const Value.absent(),
    this.precioHora = const Value.absent(),
    this.monto = const Value.absent(),
  });
  TableChangesCompanion.insert({
    this.id = const Value.absent(),
    required int sesionJuegoId,
    required int mesaOrigenId,
    required int mesaDestinoId,
    required DateTime cambiadaEn,
    required int minutosJugados,
    required int precioHora,
    required int monto,
  }) : sesionJuegoId = Value(sesionJuegoId),
       mesaOrigenId = Value(mesaOrigenId),
       mesaDestinoId = Value(mesaDestinoId),
       cambiadaEn = Value(cambiadaEn),
       minutosJugados = Value(minutosJugados),
       precioHora = Value(precioHora),
       monto = Value(monto);
  static Insertable<TableChange> custom({
    Expression<int>? id,
    Expression<int>? sesionJuegoId,
    Expression<int>? mesaOrigenId,
    Expression<int>? mesaDestinoId,
    Expression<DateTime>? cambiadaEn,
    Expression<int>? minutosJugados,
    Expression<int>? precioHora,
    Expression<int>? monto,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sesionJuegoId != null) 'sesion_juego_id': sesionJuegoId,
      if (mesaOrigenId != null) 'mesa_origen_id': mesaOrigenId,
      if (mesaDestinoId != null) 'mesa_destino_id': mesaDestinoId,
      if (cambiadaEn != null) 'cambiada_en': cambiadaEn,
      if (minutosJugados != null) 'minutos_jugados': minutosJugados,
      if (precioHora != null) 'precio_hora': precioHora,
      if (monto != null) 'monto': monto,
    });
  }

  TableChangesCompanion copyWith({
    Value<int>? id,
    Value<int>? sesionJuegoId,
    Value<int>? mesaOrigenId,
    Value<int>? mesaDestinoId,
    Value<DateTime>? cambiadaEn,
    Value<int>? minutosJugados,
    Value<int>? precioHora,
    Value<int>? monto,
  }) {
    return TableChangesCompanion(
      id: id ?? this.id,
      sesionJuegoId: sesionJuegoId ?? this.sesionJuegoId,
      mesaOrigenId: mesaOrigenId ?? this.mesaOrigenId,
      mesaDestinoId: mesaDestinoId ?? this.mesaDestinoId,
      cambiadaEn: cambiadaEn ?? this.cambiadaEn,
      minutosJugados: minutosJugados ?? this.minutosJugados,
      precioHora: precioHora ?? this.precioHora,
      monto: monto ?? this.monto,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sesionJuegoId.present) {
      map['sesion_juego_id'] = Variable<int>(sesionJuegoId.value);
    }
    if (mesaOrigenId.present) {
      map['mesa_origen_id'] = Variable<int>(mesaOrigenId.value);
    }
    if (mesaDestinoId.present) {
      map['mesa_destino_id'] = Variable<int>(mesaDestinoId.value);
    }
    if (cambiadaEn.present) {
      map['cambiada_en'] = Variable<DateTime>(cambiadaEn.value);
    }
    if (minutosJugados.present) {
      map['minutos_jugados'] = Variable<int>(minutosJugados.value);
    }
    if (precioHora.present) {
      map['precio_hora'] = Variable<int>(precioHora.value);
    }
    if (monto.present) {
      map['monto'] = Variable<int>(monto.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TableChangesCompanion(')
          ..write('id: $id, ')
          ..write('sesionJuegoId: $sesionJuegoId, ')
          ..write('mesaOrigenId: $mesaOrigenId, ')
          ..write('mesaDestinoId: $mesaDestinoId, ')
          ..write('cambiadaEn: $cambiadaEn, ')
          ..write('minutosJugados: $minutosJugados, ')
          ..write('precioHora: $precioHora, ')
          ..write('monto: $monto')
          ..write(')'))
        .toString();
  }
}

class $CashShiftsTable extends CashShifts
    with TableInfo<$CashShiftsTable, CashShift> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CashShiftsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _abiertoPorUsuarioIdMeta =
      const VerificationMeta('abiertoPorUsuarioId');
  @override
  late final GeneratedColumn<int> abiertoPorUsuarioId = GeneratedColumn<int>(
    'abierto_por_usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  static const VerificationMeta _responsableNombreMeta = const VerificationMeta(
    'responsableNombre',
  );
  @override
  late final GeneratedColumn<String> responsableNombre =
      GeneratedColumn<String>(
        'responsable_nombre',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('abierto'),
  );
  static const VerificationMeta _montoAperturaMeta = const VerificationMeta(
    'montoApertura',
  );
  @override
  late final GeneratedColumn<int> montoApertura = GeneratedColumn<int>(
    'monto_apertura',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _montoCierreMeta = const VerificationMeta(
    'montoCierre',
  );
  @override
  late final GeneratedColumn<int> montoCierre = GeneratedColumn<int>(
    'monto_cierre',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _abiertoEnMeta = const VerificationMeta(
    'abiertoEn',
  );
  @override
  late final GeneratedColumn<DateTime> abiertoEn = GeneratedColumn<DateTime>(
    'abierto_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  static const VerificationMeta _cerradoEnMeta = const VerificationMeta(
    'cerradoEn',
  );
  @override
  late final GeneratedColumn<DateTime> cerradoEn = GeneratedColumn<DateTime>(
    'cerrado_en',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    abiertoPorUsuarioId,
    responsableNombre,
    estado,
    montoApertura,
    montoCierre,
    abiertoEn,
    cerradoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'turnos_caja';
  @override
  VerificationContext validateIntegrity(
    Insertable<CashShift> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('abierto_por_usuario_id')) {
      context.handle(
        _abiertoPorUsuarioIdMeta,
        abiertoPorUsuarioId.isAcceptableOrUnknown(
          data['abierto_por_usuario_id']!,
          _abiertoPorUsuarioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_abiertoPorUsuarioIdMeta);
    }
    if (data.containsKey('responsable_nombre')) {
      context.handle(
        _responsableNombreMeta,
        responsableNombre.isAcceptableOrUnknown(
          data['responsable_nombre']!,
          _responsableNombreMeta,
        ),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('monto_apertura')) {
      context.handle(
        _montoAperturaMeta,
        montoApertura.isAcceptableOrUnknown(
          data['monto_apertura']!,
          _montoAperturaMeta,
        ),
      );
    }
    if (data.containsKey('monto_cierre')) {
      context.handle(
        _montoCierreMeta,
        montoCierre.isAcceptableOrUnknown(
          data['monto_cierre']!,
          _montoCierreMeta,
        ),
      );
    }
    if (data.containsKey('abierto_en')) {
      context.handle(
        _abiertoEnMeta,
        abiertoEn.isAcceptableOrUnknown(data['abierto_en']!, _abiertoEnMeta),
      );
    }
    if (data.containsKey('cerrado_en')) {
      context.handle(
        _cerradoEnMeta,
        cerradoEn.isAcceptableOrUnknown(data['cerrado_en']!, _cerradoEnMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CashShift map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CashShift(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      abiertoPorUsuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}abierto_por_usuario_id'],
      )!,
      responsableNombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}responsable_nombre'],
      ),
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      montoApertura: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_apertura'],
      )!,
      montoCierre: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_cierre'],
      ),
      abiertoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}abierto_en'],
      )!,
      cerradoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cerrado_en'],
      ),
    );
  }

  @override
  $CashShiftsTable createAlias(String alias) {
    return $CashShiftsTable(attachedDatabase, alias);
  }
}

class CashShift extends DataClass implements Insertable<CashShift> {
  final int id;
  final int abiertoPorUsuarioId;
  final String? responsableNombre;
  final String estado;
  final int montoApertura;
  final int? montoCierre;
  final DateTime abiertoEn;
  final DateTime? cerradoEn;
  const CashShift({
    required this.id,
    required this.abiertoPorUsuarioId,
    this.responsableNombre,
    required this.estado,
    required this.montoApertura,
    this.montoCierre,
    required this.abiertoEn,
    this.cerradoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['abierto_por_usuario_id'] = Variable<int>(abiertoPorUsuarioId);
    if (!nullToAbsent || responsableNombre != null) {
      map['responsable_nombre'] = Variable<String>(responsableNombre);
    }
    map['estado'] = Variable<String>(estado);
    map['monto_apertura'] = Variable<int>(montoApertura);
    if (!nullToAbsent || montoCierre != null) {
      map['monto_cierre'] = Variable<int>(montoCierre);
    }
    map['abierto_en'] = Variable<DateTime>(abiertoEn);
    if (!nullToAbsent || cerradoEn != null) {
      map['cerrado_en'] = Variable<DateTime>(cerradoEn);
    }
    return map;
  }

  CashShiftsCompanion toCompanion(bool nullToAbsent) {
    return CashShiftsCompanion(
      id: Value(id),
      abiertoPorUsuarioId: Value(abiertoPorUsuarioId),
      responsableNombre: responsableNombre == null && nullToAbsent
          ? const Value.absent()
          : Value(responsableNombre),
      estado: Value(estado),
      montoApertura: Value(montoApertura),
      montoCierre: montoCierre == null && nullToAbsent
          ? const Value.absent()
          : Value(montoCierre),
      abiertoEn: Value(abiertoEn),
      cerradoEn: cerradoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(cerradoEn),
    );
  }

  factory CashShift.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CashShift(
      id: serializer.fromJson<int>(json['id']),
      abiertoPorUsuarioId: serializer.fromJson<int>(
        json['abiertoPorUsuarioId'],
      ),
      responsableNombre: serializer.fromJson<String?>(
        json['responsableNombre'],
      ),
      estado: serializer.fromJson<String>(json['estado']),
      montoApertura: serializer.fromJson<int>(json['montoApertura']),
      montoCierre: serializer.fromJson<int?>(json['montoCierre']),
      abiertoEn: serializer.fromJson<DateTime>(json['abiertoEn']),
      cerradoEn: serializer.fromJson<DateTime?>(json['cerradoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'abiertoPorUsuarioId': serializer.toJson<int>(abiertoPorUsuarioId),
      'responsableNombre': serializer.toJson<String?>(responsableNombre),
      'estado': serializer.toJson<String>(estado),
      'montoApertura': serializer.toJson<int>(montoApertura),
      'montoCierre': serializer.toJson<int?>(montoCierre),
      'abiertoEn': serializer.toJson<DateTime>(abiertoEn),
      'cerradoEn': serializer.toJson<DateTime?>(cerradoEn),
    };
  }

  CashShift copyWith({
    int? id,
    int? abiertoPorUsuarioId,
    Value<String?> responsableNombre = const Value.absent(),
    String? estado,
    int? montoApertura,
    Value<int?> montoCierre = const Value.absent(),
    DateTime? abiertoEn,
    Value<DateTime?> cerradoEn = const Value.absent(),
  }) => CashShift(
    id: id ?? this.id,
    abiertoPorUsuarioId: abiertoPorUsuarioId ?? this.abiertoPorUsuarioId,
    responsableNombre: responsableNombre.present
        ? responsableNombre.value
        : this.responsableNombre,
    estado: estado ?? this.estado,
    montoApertura: montoApertura ?? this.montoApertura,
    montoCierre: montoCierre.present ? montoCierre.value : this.montoCierre,
    abiertoEn: abiertoEn ?? this.abiertoEn,
    cerradoEn: cerradoEn.present ? cerradoEn.value : this.cerradoEn,
  );
  CashShift copyWithCompanion(CashShiftsCompanion data) {
    return CashShift(
      id: data.id.present ? data.id.value : this.id,
      abiertoPorUsuarioId: data.abiertoPorUsuarioId.present
          ? data.abiertoPorUsuarioId.value
          : this.abiertoPorUsuarioId,
      responsableNombre: data.responsableNombre.present
          ? data.responsableNombre.value
          : this.responsableNombre,
      estado: data.estado.present ? data.estado.value : this.estado,
      montoApertura: data.montoApertura.present
          ? data.montoApertura.value
          : this.montoApertura,
      montoCierre: data.montoCierre.present
          ? data.montoCierre.value
          : this.montoCierre,
      abiertoEn: data.abiertoEn.present ? data.abiertoEn.value : this.abiertoEn,
      cerradoEn: data.cerradoEn.present ? data.cerradoEn.value : this.cerradoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CashShift(')
          ..write('id: $id, ')
          ..write('abiertoPorUsuarioId: $abiertoPorUsuarioId, ')
          ..write('responsableNombre: $responsableNombre, ')
          ..write('estado: $estado, ')
          ..write('montoApertura: $montoApertura, ')
          ..write('montoCierre: $montoCierre, ')
          ..write('abiertoEn: $abiertoEn, ')
          ..write('cerradoEn: $cerradoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    abiertoPorUsuarioId,
    responsableNombre,
    estado,
    montoApertura,
    montoCierre,
    abiertoEn,
    cerradoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CashShift &&
          other.id == this.id &&
          other.abiertoPorUsuarioId == this.abiertoPorUsuarioId &&
          other.responsableNombre == this.responsableNombre &&
          other.estado == this.estado &&
          other.montoApertura == this.montoApertura &&
          other.montoCierre == this.montoCierre &&
          other.abiertoEn == this.abiertoEn &&
          other.cerradoEn == this.cerradoEn);
}

class CashShiftsCompanion extends UpdateCompanion<CashShift> {
  final Value<int> id;
  final Value<int> abiertoPorUsuarioId;
  final Value<String?> responsableNombre;
  final Value<String> estado;
  final Value<int> montoApertura;
  final Value<int?> montoCierre;
  final Value<DateTime> abiertoEn;
  final Value<DateTime?> cerradoEn;
  const CashShiftsCompanion({
    this.id = const Value.absent(),
    this.abiertoPorUsuarioId = const Value.absent(),
    this.responsableNombre = const Value.absent(),
    this.estado = const Value.absent(),
    this.montoApertura = const Value.absent(),
    this.montoCierre = const Value.absent(),
    this.abiertoEn = const Value.absent(),
    this.cerradoEn = const Value.absent(),
  });
  CashShiftsCompanion.insert({
    this.id = const Value.absent(),
    required int abiertoPorUsuarioId,
    this.responsableNombre = const Value.absent(),
    this.estado = const Value.absent(),
    this.montoApertura = const Value.absent(),
    this.montoCierre = const Value.absent(),
    this.abiertoEn = const Value.absent(),
    this.cerradoEn = const Value.absent(),
  }) : abiertoPorUsuarioId = Value(abiertoPorUsuarioId);
  static Insertable<CashShift> custom({
    Expression<int>? id,
    Expression<int>? abiertoPorUsuarioId,
    Expression<String>? responsableNombre,
    Expression<String>? estado,
    Expression<int>? montoApertura,
    Expression<int>? montoCierre,
    Expression<DateTime>? abiertoEn,
    Expression<DateTime>? cerradoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (abiertoPorUsuarioId != null)
        'abierto_por_usuario_id': abiertoPorUsuarioId,
      if (responsableNombre != null) 'responsable_nombre': responsableNombre,
      if (estado != null) 'estado': estado,
      if (montoApertura != null) 'monto_apertura': montoApertura,
      if (montoCierre != null) 'monto_cierre': montoCierre,
      if (abiertoEn != null) 'abierto_en': abiertoEn,
      if (cerradoEn != null) 'cerrado_en': cerradoEn,
    });
  }

  CashShiftsCompanion copyWith({
    Value<int>? id,
    Value<int>? abiertoPorUsuarioId,
    Value<String?>? responsableNombre,
    Value<String>? estado,
    Value<int>? montoApertura,
    Value<int?>? montoCierre,
    Value<DateTime>? abiertoEn,
    Value<DateTime?>? cerradoEn,
  }) {
    return CashShiftsCompanion(
      id: id ?? this.id,
      abiertoPorUsuarioId: abiertoPorUsuarioId ?? this.abiertoPorUsuarioId,
      responsableNombre: responsableNombre ?? this.responsableNombre,
      estado: estado ?? this.estado,
      montoApertura: montoApertura ?? this.montoApertura,
      montoCierre: montoCierre ?? this.montoCierre,
      abiertoEn: abiertoEn ?? this.abiertoEn,
      cerradoEn: cerradoEn ?? this.cerradoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (abiertoPorUsuarioId.present) {
      map['abierto_por_usuario_id'] = Variable<int>(abiertoPorUsuarioId.value);
    }
    if (responsableNombre.present) {
      map['responsable_nombre'] = Variable<String>(responsableNombre.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (montoApertura.present) {
      map['monto_apertura'] = Variable<int>(montoApertura.value);
    }
    if (montoCierre.present) {
      map['monto_cierre'] = Variable<int>(montoCierre.value);
    }
    if (abiertoEn.present) {
      map['abierto_en'] = Variable<DateTime>(abiertoEn.value);
    }
    if (cerradoEn.present) {
      map['cerrado_en'] = Variable<DateTime>(cerradoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CashShiftsCompanion(')
          ..write('id: $id, ')
          ..write('abiertoPorUsuarioId: $abiertoPorUsuarioId, ')
          ..write('responsableNombre: $responsableNombre, ')
          ..write('estado: $estado, ')
          ..write('montoApertura: $montoApertura, ')
          ..write('montoCierre: $montoCierre, ')
          ..write('abiertoEn: $abiertoEn, ')
          ..write('cerradoEn: $cerradoEn')
          ..write(')'))
        .toString();
  }
}

class $AccountsTable extends Accounts with TableInfo<$AccountsTable, Account> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sesionJuegoIdMeta = const VerificationMeta(
    'sesionJuegoId',
  );
  @override
  late final GeneratedColumn<int> sesionJuegoId = GeneratedColumn<int>(
    'sesion_juego_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sesiones_juego (id)',
    ),
  );
  static const VerificationMeta _turnoCajaIdMeta = const VerificationMeta(
    'turnoCajaId',
  );
  @override
  late final GeneratedColumn<int> turnoCajaId = GeneratedColumn<int>(
    'turno_caja_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES turnos_caja (id)',
    ),
  );
  static const VerificationMeta _montoTiempoMeta = const VerificationMeta(
    'montoTiempo',
  );
  @override
  late final GeneratedColumn<int> montoTiempo = GeneratedColumn<int>(
    'monto_tiempo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoDescuentoMeta = const VerificationMeta(
    'montoDescuento',
  );
  @override
  late final GeneratedColumn<int> montoDescuento = GeneratedColumn<int>(
    'monto_descuento',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _montoTotalMeta = const VerificationMeta(
    'montoTotal',
  );
  @override
  late final GeneratedColumn<int> montoTotal = GeneratedColumn<int>(
    'monto_total',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendiente'),
  );
  static const VerificationMeta _anuladaPorUsuarioIdMeta =
      const VerificationMeta('anuladaPorUsuarioId');
  @override
  late final GeneratedColumn<int> anuladaPorUsuarioId = GeneratedColumn<int>(
    'anulada_por_usuario_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  static const VerificationMeta _motivoAnulacionMeta = const VerificationMeta(
    'motivoAnulacion',
  );
  @override
  late final GeneratedColumn<String> motivoAnulacion = GeneratedColumn<String>(
    'motivo_anulacion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _anuladaEnMeta = const VerificationMeta(
    'anuladaEn',
  );
  @override
  late final GeneratedColumn<DateTime> anuladaEn = GeneratedColumn<DateTime>(
    'anulada_en',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sesionJuegoId,
    turnoCajaId,
    montoTiempo,
    montoDescuento,
    montoTotal,
    estado,
    anuladaPorUsuarioId,
    motivoAnulacion,
    anuladaEn,
    creadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cuentas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Account> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sesion_juego_id')) {
      context.handle(
        _sesionJuegoIdMeta,
        sesionJuegoId.isAcceptableOrUnknown(
          data['sesion_juego_id']!,
          _sesionJuegoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sesionJuegoIdMeta);
    }
    if (data.containsKey('turno_caja_id')) {
      context.handle(
        _turnoCajaIdMeta,
        turnoCajaId.isAcceptableOrUnknown(
          data['turno_caja_id']!,
          _turnoCajaIdMeta,
        ),
      );
    }
    if (data.containsKey('monto_tiempo')) {
      context.handle(
        _montoTiempoMeta,
        montoTiempo.isAcceptableOrUnknown(
          data['monto_tiempo']!,
          _montoTiempoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoTiempoMeta);
    }
    if (data.containsKey('monto_descuento')) {
      context.handle(
        _montoDescuentoMeta,
        montoDescuento.isAcceptableOrUnknown(
          data['monto_descuento']!,
          _montoDescuentoMeta,
        ),
      );
    }
    if (data.containsKey('monto_total')) {
      context.handle(
        _montoTotalMeta,
        montoTotal.isAcceptableOrUnknown(data['monto_total']!, _montoTotalMeta),
      );
    } else if (isInserting) {
      context.missing(_montoTotalMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('anulada_por_usuario_id')) {
      context.handle(
        _anuladaPorUsuarioIdMeta,
        anuladaPorUsuarioId.isAcceptableOrUnknown(
          data['anulada_por_usuario_id']!,
          _anuladaPorUsuarioIdMeta,
        ),
      );
    }
    if (data.containsKey('motivo_anulacion')) {
      context.handle(
        _motivoAnulacionMeta,
        motivoAnulacion.isAcceptableOrUnknown(
          data['motivo_anulacion']!,
          _motivoAnulacionMeta,
        ),
      );
    }
    if (data.containsKey('anulada_en')) {
      context.handle(
        _anuladaEnMeta,
        anuladaEn.isAcceptableOrUnknown(data['anulada_en']!, _anuladaEnMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Account map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Account(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sesionJuegoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sesion_juego_id'],
      )!,
      turnoCajaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}turno_caja_id'],
      ),
      montoTiempo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_tiempo'],
      )!,
      montoDescuento: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_descuento'],
      )!,
      montoTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_total'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      anuladaPorUsuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}anulada_por_usuario_id'],
      ),
      motivoAnulacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo_anulacion'],
      ),
      anuladaEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}anulada_en'],
      ),
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
    );
  }

  @override
  $AccountsTable createAlias(String alias) {
    return $AccountsTable(attachedDatabase, alias);
  }
}

class Account extends DataClass implements Insertable<Account> {
  final int id;
  final int sesionJuegoId;
  final int? turnoCajaId;
  final int montoTiempo;
  final int montoDescuento;
  final int montoTotal;
  final String estado;
  final int? anuladaPorUsuarioId;
  final String? motivoAnulacion;
  final DateTime? anuladaEn;
  final DateTime creadoEn;
  const Account({
    required this.id,
    required this.sesionJuegoId,
    this.turnoCajaId,
    required this.montoTiempo,
    required this.montoDescuento,
    required this.montoTotal,
    required this.estado,
    this.anuladaPorUsuarioId,
    this.motivoAnulacion,
    this.anuladaEn,
    required this.creadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sesion_juego_id'] = Variable<int>(sesionJuegoId);
    if (!nullToAbsent || turnoCajaId != null) {
      map['turno_caja_id'] = Variable<int>(turnoCajaId);
    }
    map['monto_tiempo'] = Variable<int>(montoTiempo);
    map['monto_descuento'] = Variable<int>(montoDescuento);
    map['monto_total'] = Variable<int>(montoTotal);
    map['estado'] = Variable<String>(estado);
    if (!nullToAbsent || anuladaPorUsuarioId != null) {
      map['anulada_por_usuario_id'] = Variable<int>(anuladaPorUsuarioId);
    }
    if (!nullToAbsent || motivoAnulacion != null) {
      map['motivo_anulacion'] = Variable<String>(motivoAnulacion);
    }
    if (!nullToAbsent || anuladaEn != null) {
      map['anulada_en'] = Variable<DateTime>(anuladaEn);
    }
    map['creado_en'] = Variable<DateTime>(creadoEn);
    return map;
  }

  AccountsCompanion toCompanion(bool nullToAbsent) {
    return AccountsCompanion(
      id: Value(id),
      sesionJuegoId: Value(sesionJuegoId),
      turnoCajaId: turnoCajaId == null && nullToAbsent
          ? const Value.absent()
          : Value(turnoCajaId),
      montoTiempo: Value(montoTiempo),
      montoDescuento: Value(montoDescuento),
      montoTotal: Value(montoTotal),
      estado: Value(estado),
      anuladaPorUsuarioId: anuladaPorUsuarioId == null && nullToAbsent
          ? const Value.absent()
          : Value(anuladaPorUsuarioId),
      motivoAnulacion: motivoAnulacion == null && nullToAbsent
          ? const Value.absent()
          : Value(motivoAnulacion),
      anuladaEn: anuladaEn == null && nullToAbsent
          ? const Value.absent()
          : Value(anuladaEn),
      creadoEn: Value(creadoEn),
    );
  }

  factory Account.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Account(
      id: serializer.fromJson<int>(json['id']),
      sesionJuegoId: serializer.fromJson<int>(json['sesionJuegoId']),
      turnoCajaId: serializer.fromJson<int?>(json['turnoCajaId']),
      montoTiempo: serializer.fromJson<int>(json['montoTiempo']),
      montoDescuento: serializer.fromJson<int>(json['montoDescuento']),
      montoTotal: serializer.fromJson<int>(json['montoTotal']),
      estado: serializer.fromJson<String>(json['estado']),
      anuladaPorUsuarioId: serializer.fromJson<int?>(
        json['anuladaPorUsuarioId'],
      ),
      motivoAnulacion: serializer.fromJson<String?>(json['motivoAnulacion']),
      anuladaEn: serializer.fromJson<DateTime?>(json['anuladaEn']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sesionJuegoId': serializer.toJson<int>(sesionJuegoId),
      'turnoCajaId': serializer.toJson<int?>(turnoCajaId),
      'montoTiempo': serializer.toJson<int>(montoTiempo),
      'montoDescuento': serializer.toJson<int>(montoDescuento),
      'montoTotal': serializer.toJson<int>(montoTotal),
      'estado': serializer.toJson<String>(estado),
      'anuladaPorUsuarioId': serializer.toJson<int?>(anuladaPorUsuarioId),
      'motivoAnulacion': serializer.toJson<String?>(motivoAnulacion),
      'anuladaEn': serializer.toJson<DateTime?>(anuladaEn),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
    };
  }

  Account copyWith({
    int? id,
    int? sesionJuegoId,
    Value<int?> turnoCajaId = const Value.absent(),
    int? montoTiempo,
    int? montoDescuento,
    int? montoTotal,
    String? estado,
    Value<int?> anuladaPorUsuarioId = const Value.absent(),
    Value<String?> motivoAnulacion = const Value.absent(),
    Value<DateTime?> anuladaEn = const Value.absent(),
    DateTime? creadoEn,
  }) => Account(
    id: id ?? this.id,
    sesionJuegoId: sesionJuegoId ?? this.sesionJuegoId,
    turnoCajaId: turnoCajaId.present ? turnoCajaId.value : this.turnoCajaId,
    montoTiempo: montoTiempo ?? this.montoTiempo,
    montoDescuento: montoDescuento ?? this.montoDescuento,
    montoTotal: montoTotal ?? this.montoTotal,
    estado: estado ?? this.estado,
    anuladaPorUsuarioId: anuladaPorUsuarioId.present
        ? anuladaPorUsuarioId.value
        : this.anuladaPorUsuarioId,
    motivoAnulacion: motivoAnulacion.present
        ? motivoAnulacion.value
        : this.motivoAnulacion,
    anuladaEn: anuladaEn.present ? anuladaEn.value : this.anuladaEn,
    creadoEn: creadoEn ?? this.creadoEn,
  );
  Account copyWithCompanion(AccountsCompanion data) {
    return Account(
      id: data.id.present ? data.id.value : this.id,
      sesionJuegoId: data.sesionJuegoId.present
          ? data.sesionJuegoId.value
          : this.sesionJuegoId,
      turnoCajaId: data.turnoCajaId.present
          ? data.turnoCajaId.value
          : this.turnoCajaId,
      montoTiempo: data.montoTiempo.present
          ? data.montoTiempo.value
          : this.montoTiempo,
      montoDescuento: data.montoDescuento.present
          ? data.montoDescuento.value
          : this.montoDescuento,
      montoTotal: data.montoTotal.present
          ? data.montoTotal.value
          : this.montoTotal,
      estado: data.estado.present ? data.estado.value : this.estado,
      anuladaPorUsuarioId: data.anuladaPorUsuarioId.present
          ? data.anuladaPorUsuarioId.value
          : this.anuladaPorUsuarioId,
      motivoAnulacion: data.motivoAnulacion.present
          ? data.motivoAnulacion.value
          : this.motivoAnulacion,
      anuladaEn: data.anuladaEn.present ? data.anuladaEn.value : this.anuladaEn,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Account(')
          ..write('id: $id, ')
          ..write('sesionJuegoId: $sesionJuegoId, ')
          ..write('turnoCajaId: $turnoCajaId, ')
          ..write('montoTiempo: $montoTiempo, ')
          ..write('montoDescuento: $montoDescuento, ')
          ..write('montoTotal: $montoTotal, ')
          ..write('estado: $estado, ')
          ..write('anuladaPorUsuarioId: $anuladaPorUsuarioId, ')
          ..write('motivoAnulacion: $motivoAnulacion, ')
          ..write('anuladaEn: $anuladaEn, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sesionJuegoId,
    turnoCajaId,
    montoTiempo,
    montoDescuento,
    montoTotal,
    estado,
    anuladaPorUsuarioId,
    motivoAnulacion,
    anuladaEn,
    creadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Account &&
          other.id == this.id &&
          other.sesionJuegoId == this.sesionJuegoId &&
          other.turnoCajaId == this.turnoCajaId &&
          other.montoTiempo == this.montoTiempo &&
          other.montoDescuento == this.montoDescuento &&
          other.montoTotal == this.montoTotal &&
          other.estado == this.estado &&
          other.anuladaPorUsuarioId == this.anuladaPorUsuarioId &&
          other.motivoAnulacion == this.motivoAnulacion &&
          other.anuladaEn == this.anuladaEn &&
          other.creadoEn == this.creadoEn);
}

class AccountsCompanion extends UpdateCompanion<Account> {
  final Value<int> id;
  final Value<int> sesionJuegoId;
  final Value<int?> turnoCajaId;
  final Value<int> montoTiempo;
  final Value<int> montoDescuento;
  final Value<int> montoTotal;
  final Value<String> estado;
  final Value<int?> anuladaPorUsuarioId;
  final Value<String?> motivoAnulacion;
  final Value<DateTime?> anuladaEn;
  final Value<DateTime> creadoEn;
  const AccountsCompanion({
    this.id = const Value.absent(),
    this.sesionJuegoId = const Value.absent(),
    this.turnoCajaId = const Value.absent(),
    this.montoTiempo = const Value.absent(),
    this.montoDescuento = const Value.absent(),
    this.montoTotal = const Value.absent(),
    this.estado = const Value.absent(),
    this.anuladaPorUsuarioId = const Value.absent(),
    this.motivoAnulacion = const Value.absent(),
    this.anuladaEn = const Value.absent(),
    this.creadoEn = const Value.absent(),
  });
  AccountsCompanion.insert({
    this.id = const Value.absent(),
    required int sesionJuegoId,
    this.turnoCajaId = const Value.absent(),
    required int montoTiempo,
    this.montoDescuento = const Value.absent(),
    required int montoTotal,
    this.estado = const Value.absent(),
    this.anuladaPorUsuarioId = const Value.absent(),
    this.motivoAnulacion = const Value.absent(),
    this.anuladaEn = const Value.absent(),
    this.creadoEn = const Value.absent(),
  }) : sesionJuegoId = Value(sesionJuegoId),
       montoTiempo = Value(montoTiempo),
       montoTotal = Value(montoTotal);
  static Insertable<Account> custom({
    Expression<int>? id,
    Expression<int>? sesionJuegoId,
    Expression<int>? turnoCajaId,
    Expression<int>? montoTiempo,
    Expression<int>? montoDescuento,
    Expression<int>? montoTotal,
    Expression<String>? estado,
    Expression<int>? anuladaPorUsuarioId,
    Expression<String>? motivoAnulacion,
    Expression<DateTime>? anuladaEn,
    Expression<DateTime>? creadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sesionJuegoId != null) 'sesion_juego_id': sesionJuegoId,
      if (turnoCajaId != null) 'turno_caja_id': turnoCajaId,
      if (montoTiempo != null) 'monto_tiempo': montoTiempo,
      if (montoDescuento != null) 'monto_descuento': montoDescuento,
      if (montoTotal != null) 'monto_total': montoTotal,
      if (estado != null) 'estado': estado,
      if (anuladaPorUsuarioId != null)
        'anulada_por_usuario_id': anuladaPorUsuarioId,
      if (motivoAnulacion != null) 'motivo_anulacion': motivoAnulacion,
      if (anuladaEn != null) 'anulada_en': anuladaEn,
      if (creadoEn != null) 'creado_en': creadoEn,
    });
  }

  AccountsCompanion copyWith({
    Value<int>? id,
    Value<int>? sesionJuegoId,
    Value<int?>? turnoCajaId,
    Value<int>? montoTiempo,
    Value<int>? montoDescuento,
    Value<int>? montoTotal,
    Value<String>? estado,
    Value<int?>? anuladaPorUsuarioId,
    Value<String?>? motivoAnulacion,
    Value<DateTime?>? anuladaEn,
    Value<DateTime>? creadoEn,
  }) {
    return AccountsCompanion(
      id: id ?? this.id,
      sesionJuegoId: sesionJuegoId ?? this.sesionJuegoId,
      turnoCajaId: turnoCajaId ?? this.turnoCajaId,
      montoTiempo: montoTiempo ?? this.montoTiempo,
      montoDescuento: montoDescuento ?? this.montoDescuento,
      montoTotal: montoTotal ?? this.montoTotal,
      estado: estado ?? this.estado,
      anuladaPorUsuarioId: anuladaPorUsuarioId ?? this.anuladaPorUsuarioId,
      motivoAnulacion: motivoAnulacion ?? this.motivoAnulacion,
      anuladaEn: anuladaEn ?? this.anuladaEn,
      creadoEn: creadoEn ?? this.creadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sesionJuegoId.present) {
      map['sesion_juego_id'] = Variable<int>(sesionJuegoId.value);
    }
    if (turnoCajaId.present) {
      map['turno_caja_id'] = Variable<int>(turnoCajaId.value);
    }
    if (montoTiempo.present) {
      map['monto_tiempo'] = Variable<int>(montoTiempo.value);
    }
    if (montoDescuento.present) {
      map['monto_descuento'] = Variable<int>(montoDescuento.value);
    }
    if (montoTotal.present) {
      map['monto_total'] = Variable<int>(montoTotal.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (anuladaPorUsuarioId.present) {
      map['anulada_por_usuario_id'] = Variable<int>(anuladaPorUsuarioId.value);
    }
    if (motivoAnulacion.present) {
      map['motivo_anulacion'] = Variable<String>(motivoAnulacion.value);
    }
    if (anuladaEn.present) {
      map['anulada_en'] = Variable<DateTime>(anuladaEn.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsCompanion(')
          ..write('id: $id, ')
          ..write('sesionJuegoId: $sesionJuegoId, ')
          ..write('turnoCajaId: $turnoCajaId, ')
          ..write('montoTiempo: $montoTiempo, ')
          ..write('montoDescuento: $montoDescuento, ')
          ..write('montoTotal: $montoTotal, ')
          ..write('estado: $estado, ')
          ..write('anuladaPorUsuarioId: $anuladaPorUsuarioId, ')
          ..write('motivoAnulacion: $motivoAnulacion, ')
          ..write('anuladaEn: $anuladaEn, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }
}

class $AccountDiscountsTable extends AccountDiscounts
    with TableInfo<$AccountDiscountsTable, AccountDiscount> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountDiscountsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _cuentaIdMeta = const VerificationMeta(
    'cuentaId',
  );
  @override
  late final GeneratedColumn<int> cuentaId = GeneratedColumn<int>(
    'cuenta_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cuentas (id)',
    ),
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoMeta = const VerificationMeta('monto');
  @override
  late final GeneratedColumn<int> monto = GeneratedColumn<int>(
    'monto',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _horasDescontadasMeta = const VerificationMeta(
    'horasDescontadas',
  );
  @override
  late final GeneratedColumn<int> horasDescontadas = GeneratedColumn<int>(
    'horas_descontadas',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _precioHoraMeta = const VerificationMeta(
    'precioHora',
  );
  @override
  late final GeneratedColumn<int> precioHora = GeneratedColumn<int>(
    'precio_hora',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _motivoMeta = const VerificationMeta('motivo');
  @override
  late final GeneratedColumn<String> motivo = GeneratedColumn<String>(
    'motivo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creadoPorUsuarioIdMeta =
      const VerificationMeta('creadoPorUsuarioId');
  @override
  late final GeneratedColumn<int> creadoPorUsuarioId = GeneratedColumn<int>(
    'creado_por_usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cuentaId,
    tipo,
    monto,
    horasDescontadas,
    precioHora,
    motivo,
    creadoPorUsuarioId,
    creadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'descuentos_cuenta';
  @override
  VerificationContext validateIntegrity(
    Insertable<AccountDiscount> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cuenta_id')) {
      context.handle(
        _cuentaIdMeta,
        cuentaId.isAcceptableOrUnknown(data['cuenta_id']!, _cuentaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cuentaIdMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('monto')) {
      context.handle(
        _montoMeta,
        monto.isAcceptableOrUnknown(data['monto']!, _montoMeta),
      );
    } else if (isInserting) {
      context.missing(_montoMeta);
    }
    if (data.containsKey('horas_descontadas')) {
      context.handle(
        _horasDescontadasMeta,
        horasDescontadas.isAcceptableOrUnknown(
          data['horas_descontadas']!,
          _horasDescontadasMeta,
        ),
      );
    }
    if (data.containsKey('precio_hora')) {
      context.handle(
        _precioHoraMeta,
        precioHora.isAcceptableOrUnknown(data['precio_hora']!, _precioHoraMeta),
      );
    }
    if (data.containsKey('motivo')) {
      context.handle(
        _motivoMeta,
        motivo.isAcceptableOrUnknown(data['motivo']!, _motivoMeta),
      );
    }
    if (data.containsKey('creado_por_usuario_id')) {
      context.handle(
        _creadoPorUsuarioIdMeta,
        creadoPorUsuarioId.isAcceptableOrUnknown(
          data['creado_por_usuario_id']!,
          _creadoPorUsuarioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_creadoPorUsuarioIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AccountDiscount map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AccountDiscount(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cuentaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cuenta_id'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      monto: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto'],
      )!,
      horasDescontadas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}horas_descontadas'],
      ),
      precioHora: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}precio_hora'],
      ),
      motivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo'],
      ),
      creadoPorUsuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}creado_por_usuario_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
    );
  }

  @override
  $AccountDiscountsTable createAlias(String alias) {
    return $AccountDiscountsTable(attachedDatabase, alias);
  }
}

class AccountDiscount extends DataClass implements Insertable<AccountDiscount> {
  final int id;
  final int cuentaId;
  final String tipo;
  final int monto;
  final int? horasDescontadas;
  final int? precioHora;
  final String? motivo;
  final int creadoPorUsuarioId;
  final DateTime creadoEn;
  const AccountDiscount({
    required this.id,
    required this.cuentaId,
    required this.tipo,
    required this.monto,
    this.horasDescontadas,
    this.precioHora,
    this.motivo,
    required this.creadoPorUsuarioId,
    required this.creadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cuenta_id'] = Variable<int>(cuentaId);
    map['tipo'] = Variable<String>(tipo);
    map['monto'] = Variable<int>(monto);
    if (!nullToAbsent || horasDescontadas != null) {
      map['horas_descontadas'] = Variable<int>(horasDescontadas);
    }
    if (!nullToAbsent || precioHora != null) {
      map['precio_hora'] = Variable<int>(precioHora);
    }
    if (!nullToAbsent || motivo != null) {
      map['motivo'] = Variable<String>(motivo);
    }
    map['creado_por_usuario_id'] = Variable<int>(creadoPorUsuarioId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    return map;
  }

  AccountDiscountsCompanion toCompanion(bool nullToAbsent) {
    return AccountDiscountsCompanion(
      id: Value(id),
      cuentaId: Value(cuentaId),
      tipo: Value(tipo),
      monto: Value(monto),
      horasDescontadas: horasDescontadas == null && nullToAbsent
          ? const Value.absent()
          : Value(horasDescontadas),
      precioHora: precioHora == null && nullToAbsent
          ? const Value.absent()
          : Value(precioHora),
      motivo: motivo == null && nullToAbsent
          ? const Value.absent()
          : Value(motivo),
      creadoPorUsuarioId: Value(creadoPorUsuarioId),
      creadoEn: Value(creadoEn),
    );
  }

  factory AccountDiscount.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AccountDiscount(
      id: serializer.fromJson<int>(json['id']),
      cuentaId: serializer.fromJson<int>(json['cuentaId']),
      tipo: serializer.fromJson<String>(json['tipo']),
      monto: serializer.fromJson<int>(json['monto']),
      horasDescontadas: serializer.fromJson<int?>(json['horasDescontadas']),
      precioHora: serializer.fromJson<int?>(json['precioHora']),
      motivo: serializer.fromJson<String?>(json['motivo']),
      creadoPorUsuarioId: serializer.fromJson<int>(json['creadoPorUsuarioId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cuentaId': serializer.toJson<int>(cuentaId),
      'tipo': serializer.toJson<String>(tipo),
      'monto': serializer.toJson<int>(monto),
      'horasDescontadas': serializer.toJson<int?>(horasDescontadas),
      'precioHora': serializer.toJson<int?>(precioHora),
      'motivo': serializer.toJson<String?>(motivo),
      'creadoPorUsuarioId': serializer.toJson<int>(creadoPorUsuarioId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
    };
  }

  AccountDiscount copyWith({
    int? id,
    int? cuentaId,
    String? tipo,
    int? monto,
    Value<int?> horasDescontadas = const Value.absent(),
    Value<int?> precioHora = const Value.absent(),
    Value<String?> motivo = const Value.absent(),
    int? creadoPorUsuarioId,
    DateTime? creadoEn,
  }) => AccountDiscount(
    id: id ?? this.id,
    cuentaId: cuentaId ?? this.cuentaId,
    tipo: tipo ?? this.tipo,
    monto: monto ?? this.monto,
    horasDescontadas: horasDescontadas.present
        ? horasDescontadas.value
        : this.horasDescontadas,
    precioHora: precioHora.present ? precioHora.value : this.precioHora,
    motivo: motivo.present ? motivo.value : this.motivo,
    creadoPorUsuarioId: creadoPorUsuarioId ?? this.creadoPorUsuarioId,
    creadoEn: creadoEn ?? this.creadoEn,
  );
  AccountDiscount copyWithCompanion(AccountDiscountsCompanion data) {
    return AccountDiscount(
      id: data.id.present ? data.id.value : this.id,
      cuentaId: data.cuentaId.present ? data.cuentaId.value : this.cuentaId,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      monto: data.monto.present ? data.monto.value : this.monto,
      horasDescontadas: data.horasDescontadas.present
          ? data.horasDescontadas.value
          : this.horasDescontadas,
      precioHora: data.precioHora.present
          ? data.precioHora.value
          : this.precioHora,
      motivo: data.motivo.present ? data.motivo.value : this.motivo,
      creadoPorUsuarioId: data.creadoPorUsuarioId.present
          ? data.creadoPorUsuarioId.value
          : this.creadoPorUsuarioId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AccountDiscount(')
          ..write('id: $id, ')
          ..write('cuentaId: $cuentaId, ')
          ..write('tipo: $tipo, ')
          ..write('monto: $monto, ')
          ..write('horasDescontadas: $horasDescontadas, ')
          ..write('precioHora: $precioHora, ')
          ..write('motivo: $motivo, ')
          ..write('creadoPorUsuarioId: $creadoPorUsuarioId, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cuentaId,
    tipo,
    monto,
    horasDescontadas,
    precioHora,
    motivo,
    creadoPorUsuarioId,
    creadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccountDiscount &&
          other.id == this.id &&
          other.cuentaId == this.cuentaId &&
          other.tipo == this.tipo &&
          other.monto == this.monto &&
          other.horasDescontadas == this.horasDescontadas &&
          other.precioHora == this.precioHora &&
          other.motivo == this.motivo &&
          other.creadoPorUsuarioId == this.creadoPorUsuarioId &&
          other.creadoEn == this.creadoEn);
}

class AccountDiscountsCompanion extends UpdateCompanion<AccountDiscount> {
  final Value<int> id;
  final Value<int> cuentaId;
  final Value<String> tipo;
  final Value<int> monto;
  final Value<int?> horasDescontadas;
  final Value<int?> precioHora;
  final Value<String?> motivo;
  final Value<int> creadoPorUsuarioId;
  final Value<DateTime> creadoEn;
  const AccountDiscountsCompanion({
    this.id = const Value.absent(),
    this.cuentaId = const Value.absent(),
    this.tipo = const Value.absent(),
    this.monto = const Value.absent(),
    this.horasDescontadas = const Value.absent(),
    this.precioHora = const Value.absent(),
    this.motivo = const Value.absent(),
    this.creadoPorUsuarioId = const Value.absent(),
    this.creadoEn = const Value.absent(),
  });
  AccountDiscountsCompanion.insert({
    this.id = const Value.absent(),
    required int cuentaId,
    required String tipo,
    required int monto,
    this.horasDescontadas = const Value.absent(),
    this.precioHora = const Value.absent(),
    this.motivo = const Value.absent(),
    required int creadoPorUsuarioId,
    this.creadoEn = const Value.absent(),
  }) : cuentaId = Value(cuentaId),
       tipo = Value(tipo),
       monto = Value(monto),
       creadoPorUsuarioId = Value(creadoPorUsuarioId);
  static Insertable<AccountDiscount> custom({
    Expression<int>? id,
    Expression<int>? cuentaId,
    Expression<String>? tipo,
    Expression<int>? monto,
    Expression<int>? horasDescontadas,
    Expression<int>? precioHora,
    Expression<String>? motivo,
    Expression<int>? creadoPorUsuarioId,
    Expression<DateTime>? creadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cuentaId != null) 'cuenta_id': cuentaId,
      if (tipo != null) 'tipo': tipo,
      if (monto != null) 'monto': monto,
      if (horasDescontadas != null) 'horas_descontadas': horasDescontadas,
      if (precioHora != null) 'precio_hora': precioHora,
      if (motivo != null) 'motivo': motivo,
      if (creadoPorUsuarioId != null)
        'creado_por_usuario_id': creadoPorUsuarioId,
      if (creadoEn != null) 'creado_en': creadoEn,
    });
  }

  AccountDiscountsCompanion copyWith({
    Value<int>? id,
    Value<int>? cuentaId,
    Value<String>? tipo,
    Value<int>? monto,
    Value<int?>? horasDescontadas,
    Value<int?>? precioHora,
    Value<String?>? motivo,
    Value<int>? creadoPorUsuarioId,
    Value<DateTime>? creadoEn,
  }) {
    return AccountDiscountsCompanion(
      id: id ?? this.id,
      cuentaId: cuentaId ?? this.cuentaId,
      tipo: tipo ?? this.tipo,
      monto: monto ?? this.monto,
      horasDescontadas: horasDescontadas ?? this.horasDescontadas,
      precioHora: precioHora ?? this.precioHora,
      motivo: motivo ?? this.motivo,
      creadoPorUsuarioId: creadoPorUsuarioId ?? this.creadoPorUsuarioId,
      creadoEn: creadoEn ?? this.creadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cuentaId.present) {
      map['cuenta_id'] = Variable<int>(cuentaId.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (monto.present) {
      map['monto'] = Variable<int>(monto.value);
    }
    if (horasDescontadas.present) {
      map['horas_descontadas'] = Variable<int>(horasDescontadas.value);
    }
    if (precioHora.present) {
      map['precio_hora'] = Variable<int>(precioHora.value);
    }
    if (motivo.present) {
      map['motivo'] = Variable<String>(motivo.value);
    }
    if (creadoPorUsuarioId.present) {
      map['creado_por_usuario_id'] = Variable<int>(creadoPorUsuarioId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountDiscountsCompanion(')
          ..write('id: $id, ')
          ..write('cuentaId: $cuentaId, ')
          ..write('tipo: $tipo, ')
          ..write('monto: $monto, ')
          ..write('horasDescontadas: $horasDescontadas, ')
          ..write('precioHora: $precioHora, ')
          ..write('motivo: $motivo, ')
          ..write('creadoPorUsuarioId: $creadoPorUsuarioId, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }
}

class $SalesTable extends Sales with TableInfo<$SalesTable, Sale> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _turnoCajaIdMeta = const VerificationMeta(
    'turnoCajaId',
  );
  @override
  late final GeneratedColumn<int> turnoCajaId = GeneratedColumn<int>(
    'turno_caja_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES turnos_caja (id)',
    ),
  );
  static const VerificationMeta _montoTotalMeta = const VerificationMeta(
    'montoTotal',
  );
  @override
  late final GeneratedColumn<int> montoTotal = GeneratedColumn<int>(
    'monto_total',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendiente'),
  );
  static const VerificationMeta _notasMeta = const VerificationMeta('notas');
  @override
  late final GeneratedColumn<String> notas = GeneratedColumn<String>(
    'notas',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _anuladaPorUsuarioIdMeta =
      const VerificationMeta('anuladaPorUsuarioId');
  @override
  late final GeneratedColumn<int> anuladaPorUsuarioId = GeneratedColumn<int>(
    'anulada_por_usuario_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  static const VerificationMeta _motivoAnulacionMeta = const VerificationMeta(
    'motivoAnulacion',
  );
  @override
  late final GeneratedColumn<String> motivoAnulacion = GeneratedColumn<String>(
    'motivo_anulacion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _anuladaEnMeta = const VerificationMeta(
    'anuladaEn',
  );
  @override
  late final GeneratedColumn<DateTime> anuladaEn = GeneratedColumn<DateTime>(
    'anulada_en',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creadoPorUsuarioIdMeta =
      const VerificationMeta('creadoPorUsuarioId');
  @override
  late final GeneratedColumn<int> creadoPorUsuarioId = GeneratedColumn<int>(
    'creado_por_usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    turnoCajaId,
    montoTotal,
    estado,
    notas,
    anuladaPorUsuarioId,
    motivoAnulacion,
    anuladaEn,
    creadoPorUsuarioId,
    creadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ventas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Sale> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('turno_caja_id')) {
      context.handle(
        _turnoCajaIdMeta,
        turnoCajaId.isAcceptableOrUnknown(
          data['turno_caja_id']!,
          _turnoCajaIdMeta,
        ),
      );
    }
    if (data.containsKey('monto_total')) {
      context.handle(
        _montoTotalMeta,
        montoTotal.isAcceptableOrUnknown(data['monto_total']!, _montoTotalMeta),
      );
    } else if (isInserting) {
      context.missing(_montoTotalMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('notas')) {
      context.handle(
        _notasMeta,
        notas.isAcceptableOrUnknown(data['notas']!, _notasMeta),
      );
    }
    if (data.containsKey('anulada_por_usuario_id')) {
      context.handle(
        _anuladaPorUsuarioIdMeta,
        anuladaPorUsuarioId.isAcceptableOrUnknown(
          data['anulada_por_usuario_id']!,
          _anuladaPorUsuarioIdMeta,
        ),
      );
    }
    if (data.containsKey('motivo_anulacion')) {
      context.handle(
        _motivoAnulacionMeta,
        motivoAnulacion.isAcceptableOrUnknown(
          data['motivo_anulacion']!,
          _motivoAnulacionMeta,
        ),
      );
    }
    if (data.containsKey('anulada_en')) {
      context.handle(
        _anuladaEnMeta,
        anuladaEn.isAcceptableOrUnknown(data['anulada_en']!, _anuladaEnMeta),
      );
    }
    if (data.containsKey('creado_por_usuario_id')) {
      context.handle(
        _creadoPorUsuarioIdMeta,
        creadoPorUsuarioId.isAcceptableOrUnknown(
          data['creado_por_usuario_id']!,
          _creadoPorUsuarioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_creadoPorUsuarioIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Sale map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Sale(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      turnoCajaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}turno_caja_id'],
      ),
      montoTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto_total'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      notas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notas'],
      ),
      anuladaPorUsuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}anulada_por_usuario_id'],
      ),
      motivoAnulacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo_anulacion'],
      ),
      anuladaEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}anulada_en'],
      ),
      creadoPorUsuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}creado_por_usuario_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
    );
  }

  @override
  $SalesTable createAlias(String alias) {
    return $SalesTable(attachedDatabase, alias);
  }
}

class Sale extends DataClass implements Insertable<Sale> {
  final int id;
  final int? turnoCajaId;
  final int montoTotal;
  final String estado;
  final String? notas;
  final int? anuladaPorUsuarioId;
  final String? motivoAnulacion;
  final DateTime? anuladaEn;
  final int creadoPorUsuarioId;
  final DateTime creadoEn;
  const Sale({
    required this.id,
    this.turnoCajaId,
    required this.montoTotal,
    required this.estado,
    this.notas,
    this.anuladaPorUsuarioId,
    this.motivoAnulacion,
    this.anuladaEn,
    required this.creadoPorUsuarioId,
    required this.creadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || turnoCajaId != null) {
      map['turno_caja_id'] = Variable<int>(turnoCajaId);
    }
    map['monto_total'] = Variable<int>(montoTotal);
    map['estado'] = Variable<String>(estado);
    if (!nullToAbsent || notas != null) {
      map['notas'] = Variable<String>(notas);
    }
    if (!nullToAbsent || anuladaPorUsuarioId != null) {
      map['anulada_por_usuario_id'] = Variable<int>(anuladaPorUsuarioId);
    }
    if (!nullToAbsent || motivoAnulacion != null) {
      map['motivo_anulacion'] = Variable<String>(motivoAnulacion);
    }
    if (!nullToAbsent || anuladaEn != null) {
      map['anulada_en'] = Variable<DateTime>(anuladaEn);
    }
    map['creado_por_usuario_id'] = Variable<int>(creadoPorUsuarioId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    return map;
  }

  SalesCompanion toCompanion(bool nullToAbsent) {
    return SalesCompanion(
      id: Value(id),
      turnoCajaId: turnoCajaId == null && nullToAbsent
          ? const Value.absent()
          : Value(turnoCajaId),
      montoTotal: Value(montoTotal),
      estado: Value(estado),
      notas: notas == null && nullToAbsent
          ? const Value.absent()
          : Value(notas),
      anuladaPorUsuarioId: anuladaPorUsuarioId == null && nullToAbsent
          ? const Value.absent()
          : Value(anuladaPorUsuarioId),
      motivoAnulacion: motivoAnulacion == null && nullToAbsent
          ? const Value.absent()
          : Value(motivoAnulacion),
      anuladaEn: anuladaEn == null && nullToAbsent
          ? const Value.absent()
          : Value(anuladaEn),
      creadoPorUsuarioId: Value(creadoPorUsuarioId),
      creadoEn: Value(creadoEn),
    );
  }

  factory Sale.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Sale(
      id: serializer.fromJson<int>(json['id']),
      turnoCajaId: serializer.fromJson<int?>(json['turnoCajaId']),
      montoTotal: serializer.fromJson<int>(json['montoTotal']),
      estado: serializer.fromJson<String>(json['estado']),
      notas: serializer.fromJson<String?>(json['notas']),
      anuladaPorUsuarioId: serializer.fromJson<int?>(
        json['anuladaPorUsuarioId'],
      ),
      motivoAnulacion: serializer.fromJson<String?>(json['motivoAnulacion']),
      anuladaEn: serializer.fromJson<DateTime?>(json['anuladaEn']),
      creadoPorUsuarioId: serializer.fromJson<int>(json['creadoPorUsuarioId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'turnoCajaId': serializer.toJson<int?>(turnoCajaId),
      'montoTotal': serializer.toJson<int>(montoTotal),
      'estado': serializer.toJson<String>(estado),
      'notas': serializer.toJson<String?>(notas),
      'anuladaPorUsuarioId': serializer.toJson<int?>(anuladaPorUsuarioId),
      'motivoAnulacion': serializer.toJson<String?>(motivoAnulacion),
      'anuladaEn': serializer.toJson<DateTime?>(anuladaEn),
      'creadoPorUsuarioId': serializer.toJson<int>(creadoPorUsuarioId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
    };
  }

  Sale copyWith({
    int? id,
    Value<int?> turnoCajaId = const Value.absent(),
    int? montoTotal,
    String? estado,
    Value<String?> notas = const Value.absent(),
    Value<int?> anuladaPorUsuarioId = const Value.absent(),
    Value<String?> motivoAnulacion = const Value.absent(),
    Value<DateTime?> anuladaEn = const Value.absent(),
    int? creadoPorUsuarioId,
    DateTime? creadoEn,
  }) => Sale(
    id: id ?? this.id,
    turnoCajaId: turnoCajaId.present ? turnoCajaId.value : this.turnoCajaId,
    montoTotal: montoTotal ?? this.montoTotal,
    estado: estado ?? this.estado,
    notas: notas.present ? notas.value : this.notas,
    anuladaPorUsuarioId: anuladaPorUsuarioId.present
        ? anuladaPorUsuarioId.value
        : this.anuladaPorUsuarioId,
    motivoAnulacion: motivoAnulacion.present
        ? motivoAnulacion.value
        : this.motivoAnulacion,
    anuladaEn: anuladaEn.present ? anuladaEn.value : this.anuladaEn,
    creadoPorUsuarioId: creadoPorUsuarioId ?? this.creadoPorUsuarioId,
    creadoEn: creadoEn ?? this.creadoEn,
  );
  Sale copyWithCompanion(SalesCompanion data) {
    return Sale(
      id: data.id.present ? data.id.value : this.id,
      turnoCajaId: data.turnoCajaId.present
          ? data.turnoCajaId.value
          : this.turnoCajaId,
      montoTotal: data.montoTotal.present
          ? data.montoTotal.value
          : this.montoTotal,
      estado: data.estado.present ? data.estado.value : this.estado,
      notas: data.notas.present ? data.notas.value : this.notas,
      anuladaPorUsuarioId: data.anuladaPorUsuarioId.present
          ? data.anuladaPorUsuarioId.value
          : this.anuladaPorUsuarioId,
      motivoAnulacion: data.motivoAnulacion.present
          ? data.motivoAnulacion.value
          : this.motivoAnulacion,
      anuladaEn: data.anuladaEn.present ? data.anuladaEn.value : this.anuladaEn,
      creadoPorUsuarioId: data.creadoPorUsuarioId.present
          ? data.creadoPorUsuarioId.value
          : this.creadoPorUsuarioId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Sale(')
          ..write('id: $id, ')
          ..write('turnoCajaId: $turnoCajaId, ')
          ..write('montoTotal: $montoTotal, ')
          ..write('estado: $estado, ')
          ..write('notas: $notas, ')
          ..write('anuladaPorUsuarioId: $anuladaPorUsuarioId, ')
          ..write('motivoAnulacion: $motivoAnulacion, ')
          ..write('anuladaEn: $anuladaEn, ')
          ..write('creadoPorUsuarioId: $creadoPorUsuarioId, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    turnoCajaId,
    montoTotal,
    estado,
    notas,
    anuladaPorUsuarioId,
    motivoAnulacion,
    anuladaEn,
    creadoPorUsuarioId,
    creadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Sale &&
          other.id == this.id &&
          other.turnoCajaId == this.turnoCajaId &&
          other.montoTotal == this.montoTotal &&
          other.estado == this.estado &&
          other.notas == this.notas &&
          other.anuladaPorUsuarioId == this.anuladaPorUsuarioId &&
          other.motivoAnulacion == this.motivoAnulacion &&
          other.anuladaEn == this.anuladaEn &&
          other.creadoPorUsuarioId == this.creadoPorUsuarioId &&
          other.creadoEn == this.creadoEn);
}

class SalesCompanion extends UpdateCompanion<Sale> {
  final Value<int> id;
  final Value<int?> turnoCajaId;
  final Value<int> montoTotal;
  final Value<String> estado;
  final Value<String?> notas;
  final Value<int?> anuladaPorUsuarioId;
  final Value<String?> motivoAnulacion;
  final Value<DateTime?> anuladaEn;
  final Value<int> creadoPorUsuarioId;
  final Value<DateTime> creadoEn;
  const SalesCompanion({
    this.id = const Value.absent(),
    this.turnoCajaId = const Value.absent(),
    this.montoTotal = const Value.absent(),
    this.estado = const Value.absent(),
    this.notas = const Value.absent(),
    this.anuladaPorUsuarioId = const Value.absent(),
    this.motivoAnulacion = const Value.absent(),
    this.anuladaEn = const Value.absent(),
    this.creadoPorUsuarioId = const Value.absent(),
    this.creadoEn = const Value.absent(),
  });
  SalesCompanion.insert({
    this.id = const Value.absent(),
    this.turnoCajaId = const Value.absent(),
    required int montoTotal,
    this.estado = const Value.absent(),
    this.notas = const Value.absent(),
    this.anuladaPorUsuarioId = const Value.absent(),
    this.motivoAnulacion = const Value.absent(),
    this.anuladaEn = const Value.absent(),
    required int creadoPorUsuarioId,
    this.creadoEn = const Value.absent(),
  }) : montoTotal = Value(montoTotal),
       creadoPorUsuarioId = Value(creadoPorUsuarioId);
  static Insertable<Sale> custom({
    Expression<int>? id,
    Expression<int>? turnoCajaId,
    Expression<int>? montoTotal,
    Expression<String>? estado,
    Expression<String>? notas,
    Expression<int>? anuladaPorUsuarioId,
    Expression<String>? motivoAnulacion,
    Expression<DateTime>? anuladaEn,
    Expression<int>? creadoPorUsuarioId,
    Expression<DateTime>? creadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (turnoCajaId != null) 'turno_caja_id': turnoCajaId,
      if (montoTotal != null) 'monto_total': montoTotal,
      if (estado != null) 'estado': estado,
      if (notas != null) 'notas': notas,
      if (anuladaPorUsuarioId != null)
        'anulada_por_usuario_id': anuladaPorUsuarioId,
      if (motivoAnulacion != null) 'motivo_anulacion': motivoAnulacion,
      if (anuladaEn != null) 'anulada_en': anuladaEn,
      if (creadoPorUsuarioId != null)
        'creado_por_usuario_id': creadoPorUsuarioId,
      if (creadoEn != null) 'creado_en': creadoEn,
    });
  }

  SalesCompanion copyWith({
    Value<int>? id,
    Value<int?>? turnoCajaId,
    Value<int>? montoTotal,
    Value<String>? estado,
    Value<String?>? notas,
    Value<int?>? anuladaPorUsuarioId,
    Value<String?>? motivoAnulacion,
    Value<DateTime?>? anuladaEn,
    Value<int>? creadoPorUsuarioId,
    Value<DateTime>? creadoEn,
  }) {
    return SalesCompanion(
      id: id ?? this.id,
      turnoCajaId: turnoCajaId ?? this.turnoCajaId,
      montoTotal: montoTotal ?? this.montoTotal,
      estado: estado ?? this.estado,
      notas: notas ?? this.notas,
      anuladaPorUsuarioId: anuladaPorUsuarioId ?? this.anuladaPorUsuarioId,
      motivoAnulacion: motivoAnulacion ?? this.motivoAnulacion,
      anuladaEn: anuladaEn ?? this.anuladaEn,
      creadoPorUsuarioId: creadoPorUsuarioId ?? this.creadoPorUsuarioId,
      creadoEn: creadoEn ?? this.creadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (turnoCajaId.present) {
      map['turno_caja_id'] = Variable<int>(turnoCajaId.value);
    }
    if (montoTotal.present) {
      map['monto_total'] = Variable<int>(montoTotal.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (notas.present) {
      map['notas'] = Variable<String>(notas.value);
    }
    if (anuladaPorUsuarioId.present) {
      map['anulada_por_usuario_id'] = Variable<int>(anuladaPorUsuarioId.value);
    }
    if (motivoAnulacion.present) {
      map['motivo_anulacion'] = Variable<String>(motivoAnulacion.value);
    }
    if (anuladaEn.present) {
      map['anulada_en'] = Variable<DateTime>(anuladaEn.value);
    }
    if (creadoPorUsuarioId.present) {
      map['creado_por_usuario_id'] = Variable<int>(creadoPorUsuarioId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalesCompanion(')
          ..write('id: $id, ')
          ..write('turnoCajaId: $turnoCajaId, ')
          ..write('montoTotal: $montoTotal, ')
          ..write('estado: $estado, ')
          ..write('notas: $notas, ')
          ..write('anuladaPorUsuarioId: $anuladaPorUsuarioId, ')
          ..write('motivoAnulacion: $motivoAnulacion, ')
          ..write('anuladaEn: $anuladaEn, ')
          ..write('creadoPorUsuarioId: $creadoPorUsuarioId, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }
}

class $SaleItemsTable extends SaleItems
    with TableInfo<$SaleItemsTable, SaleItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SaleItemsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _ventaIdMeta = const VerificationMeta(
    'ventaId',
  );
  @override
  late final GeneratedColumn<int> ventaId = GeneratedColumn<int>(
    'venta_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ventas (id)',
    ),
  );
  static const VerificationMeta _productoIdMeta = const VerificationMeta(
    'productoId',
  );
  @override
  late final GeneratedColumn<int> productoId = GeneratedColumn<int>(
    'producto_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES productos (id)',
    ),
  );
  static const VerificationMeta _nombreProductoMeta = const VerificationMeta(
    'nombreProducto',
  );
  @override
  late final GeneratedColumn<String> nombreProducto = GeneratedColumn<String>(
    'nombre_producto',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cantidadMeta = const VerificationMeta(
    'cantidad',
  );
  @override
  late final GeneratedColumn<int> cantidad = GeneratedColumn<int>(
    'cantidad',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _precioUnitarioMeta = const VerificationMeta(
    'precioUnitario',
  );
  @override
  late final GeneratedColumn<int> precioUnitario = GeneratedColumn<int>(
    'precio_unitario',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtotalMeta = const VerificationMeta(
    'subtotal',
  );
  @override
  late final GeneratedColumn<int> subtotal = GeneratedColumn<int>(
    'subtotal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ventaId,
    productoId,
    nombreProducto,
    cantidad,
    precioUnitario,
    subtotal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'detalle_ventas';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('venta_id')) {
      context.handle(
        _ventaIdMeta,
        ventaId.isAcceptableOrUnknown(data['venta_id']!, _ventaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ventaIdMeta);
    }
    if (data.containsKey('producto_id')) {
      context.handle(
        _productoIdMeta,
        productoId.isAcceptableOrUnknown(data['producto_id']!, _productoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productoIdMeta);
    }
    if (data.containsKey('nombre_producto')) {
      context.handle(
        _nombreProductoMeta,
        nombreProducto.isAcceptableOrUnknown(
          data['nombre_producto']!,
          _nombreProductoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nombreProductoMeta);
    }
    if (data.containsKey('cantidad')) {
      context.handle(
        _cantidadMeta,
        cantidad.isAcceptableOrUnknown(data['cantidad']!, _cantidadMeta),
      );
    } else if (isInserting) {
      context.missing(_cantidadMeta);
    }
    if (data.containsKey('precio_unitario')) {
      context.handle(
        _precioUnitarioMeta,
        precioUnitario.isAcceptableOrUnknown(
          data['precio_unitario']!,
          _precioUnitarioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_precioUnitarioMeta);
    }
    if (data.containsKey('subtotal')) {
      context.handle(
        _subtotalMeta,
        subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta),
      );
    } else if (isInserting) {
      context.missing(_subtotalMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SaleItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ventaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}venta_id'],
      )!,
      productoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}producto_id'],
      )!,
      nombreProducto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_producto'],
      )!,
      cantidad: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad'],
      )!,
      precioUnitario: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}precio_unitario'],
      )!,
      subtotal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtotal'],
      )!,
    );
  }

  @override
  $SaleItemsTable createAlias(String alias) {
    return $SaleItemsTable(attachedDatabase, alias);
  }
}

class SaleItem extends DataClass implements Insertable<SaleItem> {
  final int id;
  final int ventaId;
  final int productoId;
  final String nombreProducto;
  final int cantidad;
  final int precioUnitario;
  final int subtotal;
  const SaleItem({
    required this.id,
    required this.ventaId,
    required this.productoId,
    required this.nombreProducto,
    required this.cantidad,
    required this.precioUnitario,
    required this.subtotal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['venta_id'] = Variable<int>(ventaId);
    map['producto_id'] = Variable<int>(productoId);
    map['nombre_producto'] = Variable<String>(nombreProducto);
    map['cantidad'] = Variable<int>(cantidad);
    map['precio_unitario'] = Variable<int>(precioUnitario);
    map['subtotal'] = Variable<int>(subtotal);
    return map;
  }

  SaleItemsCompanion toCompanion(bool nullToAbsent) {
    return SaleItemsCompanion(
      id: Value(id),
      ventaId: Value(ventaId),
      productoId: Value(productoId),
      nombreProducto: Value(nombreProducto),
      cantidad: Value(cantidad),
      precioUnitario: Value(precioUnitario),
      subtotal: Value(subtotal),
    );
  }

  factory SaleItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleItem(
      id: serializer.fromJson<int>(json['id']),
      ventaId: serializer.fromJson<int>(json['ventaId']),
      productoId: serializer.fromJson<int>(json['productoId']),
      nombreProducto: serializer.fromJson<String>(json['nombreProducto']),
      cantidad: serializer.fromJson<int>(json['cantidad']),
      precioUnitario: serializer.fromJson<int>(json['precioUnitario']),
      subtotal: serializer.fromJson<int>(json['subtotal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ventaId': serializer.toJson<int>(ventaId),
      'productoId': serializer.toJson<int>(productoId),
      'nombreProducto': serializer.toJson<String>(nombreProducto),
      'cantidad': serializer.toJson<int>(cantidad),
      'precioUnitario': serializer.toJson<int>(precioUnitario),
      'subtotal': serializer.toJson<int>(subtotal),
    };
  }

  SaleItem copyWith({
    int? id,
    int? ventaId,
    int? productoId,
    String? nombreProducto,
    int? cantidad,
    int? precioUnitario,
    int? subtotal,
  }) => SaleItem(
    id: id ?? this.id,
    ventaId: ventaId ?? this.ventaId,
    productoId: productoId ?? this.productoId,
    nombreProducto: nombreProducto ?? this.nombreProducto,
    cantidad: cantidad ?? this.cantidad,
    precioUnitario: precioUnitario ?? this.precioUnitario,
    subtotal: subtotal ?? this.subtotal,
  );
  SaleItem copyWithCompanion(SaleItemsCompanion data) {
    return SaleItem(
      id: data.id.present ? data.id.value : this.id,
      ventaId: data.ventaId.present ? data.ventaId.value : this.ventaId,
      productoId: data.productoId.present
          ? data.productoId.value
          : this.productoId,
      nombreProducto: data.nombreProducto.present
          ? data.nombreProducto.value
          : this.nombreProducto,
      cantidad: data.cantidad.present ? data.cantidad.value : this.cantidad,
      precioUnitario: data.precioUnitario.present
          ? data.precioUnitario.value
          : this.precioUnitario,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleItem(')
          ..write('id: $id, ')
          ..write('ventaId: $ventaId, ')
          ..write('productoId: $productoId, ')
          ..write('nombreProducto: $nombreProducto, ')
          ..write('cantidad: $cantidad, ')
          ..write('precioUnitario: $precioUnitario, ')
          ..write('subtotal: $subtotal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ventaId,
    productoId,
    nombreProducto,
    cantidad,
    precioUnitario,
    subtotal,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleItem &&
          other.id == this.id &&
          other.ventaId == this.ventaId &&
          other.productoId == this.productoId &&
          other.nombreProducto == this.nombreProducto &&
          other.cantidad == this.cantidad &&
          other.precioUnitario == this.precioUnitario &&
          other.subtotal == this.subtotal);
}

class SaleItemsCompanion extends UpdateCompanion<SaleItem> {
  final Value<int> id;
  final Value<int> ventaId;
  final Value<int> productoId;
  final Value<String> nombreProducto;
  final Value<int> cantidad;
  final Value<int> precioUnitario;
  final Value<int> subtotal;
  const SaleItemsCompanion({
    this.id = const Value.absent(),
    this.ventaId = const Value.absent(),
    this.productoId = const Value.absent(),
    this.nombreProducto = const Value.absent(),
    this.cantidad = const Value.absent(),
    this.precioUnitario = const Value.absent(),
    this.subtotal = const Value.absent(),
  });
  SaleItemsCompanion.insert({
    this.id = const Value.absent(),
    required int ventaId,
    required int productoId,
    required String nombreProducto,
    required int cantidad,
    required int precioUnitario,
    required int subtotal,
  }) : ventaId = Value(ventaId),
       productoId = Value(productoId),
       nombreProducto = Value(nombreProducto),
       cantidad = Value(cantidad),
       precioUnitario = Value(precioUnitario),
       subtotal = Value(subtotal);
  static Insertable<SaleItem> custom({
    Expression<int>? id,
    Expression<int>? ventaId,
    Expression<int>? productoId,
    Expression<String>? nombreProducto,
    Expression<int>? cantidad,
    Expression<int>? precioUnitario,
    Expression<int>? subtotal,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ventaId != null) 'venta_id': ventaId,
      if (productoId != null) 'producto_id': productoId,
      if (nombreProducto != null) 'nombre_producto': nombreProducto,
      if (cantidad != null) 'cantidad': cantidad,
      if (precioUnitario != null) 'precio_unitario': precioUnitario,
      if (subtotal != null) 'subtotal': subtotal,
    });
  }

  SaleItemsCompanion copyWith({
    Value<int>? id,
    Value<int>? ventaId,
    Value<int>? productoId,
    Value<String>? nombreProducto,
    Value<int>? cantidad,
    Value<int>? precioUnitario,
    Value<int>? subtotal,
  }) {
    return SaleItemsCompanion(
      id: id ?? this.id,
      ventaId: ventaId ?? this.ventaId,
      productoId: productoId ?? this.productoId,
      nombreProducto: nombreProducto ?? this.nombreProducto,
      cantidad: cantidad ?? this.cantidad,
      precioUnitario: precioUnitario ?? this.precioUnitario,
      subtotal: subtotal ?? this.subtotal,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ventaId.present) {
      map['venta_id'] = Variable<int>(ventaId.value);
    }
    if (productoId.present) {
      map['producto_id'] = Variable<int>(productoId.value);
    }
    if (nombreProducto.present) {
      map['nombre_producto'] = Variable<String>(nombreProducto.value);
    }
    if (cantidad.present) {
      map['cantidad'] = Variable<int>(cantidad.value);
    }
    if (precioUnitario.present) {
      map['precio_unitario'] = Variable<int>(precioUnitario.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<int>(subtotal.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SaleItemsCompanion(')
          ..write('id: $id, ')
          ..write('ventaId: $ventaId, ')
          ..write('productoId: $productoId, ')
          ..write('nombreProducto: $nombreProducto, ')
          ..write('cantidad: $cantidad, ')
          ..write('precioUnitario: $precioUnitario, ')
          ..write('subtotal: $subtotal')
          ..write(')'))
        .toString();
  }
}

class $PaymentsTable extends Payments with TableInfo<$PaymentsTable, Payment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _turnoCajaIdMeta = const VerificationMeta(
    'turnoCajaId',
  );
  @override
  late final GeneratedColumn<int> turnoCajaId = GeneratedColumn<int>(
    'turno_caja_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES turnos_caja (id)',
    ),
  );
  static const VerificationMeta _cuentaIdMeta = const VerificationMeta(
    'cuentaId',
  );
  @override
  late final GeneratedColumn<int> cuentaId = GeneratedColumn<int>(
    'cuenta_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cuentas (id)',
    ),
  );
  static const VerificationMeta _ventaIdMeta = const VerificationMeta(
    'ventaId',
  );
  @override
  late final GeneratedColumn<int> ventaId = GeneratedColumn<int>(
    'venta_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ventas (id)',
    ),
  );
  static const VerificationMeta _metodoMeta = const VerificationMeta('metodo');
  @override
  late final GeneratedColumn<String> metodo = GeneratedColumn<String>(
    'metodo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoMeta = const VerificationMeta('monto');
  @override
  late final GeneratedColumn<int> monto = GeneratedColumn<int>(
    'monto',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenciaMeta = const VerificationMeta(
    'referencia',
  );
  @override
  late final GeneratedColumn<String> referencia = GeneratedColumn<String>(
    'referencia',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pagadoEnMeta = const VerificationMeta(
    'pagadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> pagadoEn = GeneratedColumn<DateTime>(
    'pagado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoPorUsuarioIdMeta =
      const VerificationMeta('creadoPorUsuarioId');
  @override
  late final GeneratedColumn<int> creadoPorUsuarioId = GeneratedColumn<int>(
    'creado_por_usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    turnoCajaId,
    cuentaId,
    ventaId,
    metodo,
    monto,
    referencia,
    pagadoEn,
    creadoPorUsuarioId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pagos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Payment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('turno_caja_id')) {
      context.handle(
        _turnoCajaIdMeta,
        turnoCajaId.isAcceptableOrUnknown(
          data['turno_caja_id']!,
          _turnoCajaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_turnoCajaIdMeta);
    }
    if (data.containsKey('cuenta_id')) {
      context.handle(
        _cuentaIdMeta,
        cuentaId.isAcceptableOrUnknown(data['cuenta_id']!, _cuentaIdMeta),
      );
    }
    if (data.containsKey('venta_id')) {
      context.handle(
        _ventaIdMeta,
        ventaId.isAcceptableOrUnknown(data['venta_id']!, _ventaIdMeta),
      );
    }
    if (data.containsKey('metodo')) {
      context.handle(
        _metodoMeta,
        metodo.isAcceptableOrUnknown(data['metodo']!, _metodoMeta),
      );
    } else if (isInserting) {
      context.missing(_metodoMeta);
    }
    if (data.containsKey('monto')) {
      context.handle(
        _montoMeta,
        monto.isAcceptableOrUnknown(data['monto']!, _montoMeta),
      );
    } else if (isInserting) {
      context.missing(_montoMeta);
    }
    if (data.containsKey('referencia')) {
      context.handle(
        _referenciaMeta,
        referencia.isAcceptableOrUnknown(data['referencia']!, _referenciaMeta),
      );
    }
    if (data.containsKey('pagado_en')) {
      context.handle(
        _pagadoEnMeta,
        pagadoEn.isAcceptableOrUnknown(data['pagado_en']!, _pagadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_pagadoEnMeta);
    }
    if (data.containsKey('creado_por_usuario_id')) {
      context.handle(
        _creadoPorUsuarioIdMeta,
        creadoPorUsuarioId.isAcceptableOrUnknown(
          data['creado_por_usuario_id']!,
          _creadoPorUsuarioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_creadoPorUsuarioIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Payment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Payment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      turnoCajaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}turno_caja_id'],
      )!,
      cuentaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cuenta_id'],
      ),
      ventaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}venta_id'],
      ),
      metodo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metodo'],
      )!,
      monto: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto'],
      )!,
      referencia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}referencia'],
      ),
      pagadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}pagado_en'],
      )!,
      creadoPorUsuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}creado_por_usuario_id'],
      )!,
    );
  }

  @override
  $PaymentsTable createAlias(String alias) {
    return $PaymentsTable(attachedDatabase, alias);
  }
}

class Payment extends DataClass implements Insertable<Payment> {
  final int id;
  final int turnoCajaId;
  final int? cuentaId;
  final int? ventaId;
  final String metodo;
  final int monto;
  final String? referencia;
  final DateTime pagadoEn;
  final int creadoPorUsuarioId;
  const Payment({
    required this.id,
    required this.turnoCajaId,
    this.cuentaId,
    this.ventaId,
    required this.metodo,
    required this.monto,
    this.referencia,
    required this.pagadoEn,
    required this.creadoPorUsuarioId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['turno_caja_id'] = Variable<int>(turnoCajaId);
    if (!nullToAbsent || cuentaId != null) {
      map['cuenta_id'] = Variable<int>(cuentaId);
    }
    if (!nullToAbsent || ventaId != null) {
      map['venta_id'] = Variable<int>(ventaId);
    }
    map['metodo'] = Variable<String>(metodo);
    map['monto'] = Variable<int>(monto);
    if (!nullToAbsent || referencia != null) {
      map['referencia'] = Variable<String>(referencia);
    }
    map['pagado_en'] = Variable<DateTime>(pagadoEn);
    map['creado_por_usuario_id'] = Variable<int>(creadoPorUsuarioId);
    return map;
  }

  PaymentsCompanion toCompanion(bool nullToAbsent) {
    return PaymentsCompanion(
      id: Value(id),
      turnoCajaId: Value(turnoCajaId),
      cuentaId: cuentaId == null && nullToAbsent
          ? const Value.absent()
          : Value(cuentaId),
      ventaId: ventaId == null && nullToAbsent
          ? const Value.absent()
          : Value(ventaId),
      metodo: Value(metodo),
      monto: Value(monto),
      referencia: referencia == null && nullToAbsent
          ? const Value.absent()
          : Value(referencia),
      pagadoEn: Value(pagadoEn),
      creadoPorUsuarioId: Value(creadoPorUsuarioId),
    );
  }

  factory Payment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Payment(
      id: serializer.fromJson<int>(json['id']),
      turnoCajaId: serializer.fromJson<int>(json['turnoCajaId']),
      cuentaId: serializer.fromJson<int?>(json['cuentaId']),
      ventaId: serializer.fromJson<int?>(json['ventaId']),
      metodo: serializer.fromJson<String>(json['metodo']),
      monto: serializer.fromJson<int>(json['monto']),
      referencia: serializer.fromJson<String?>(json['referencia']),
      pagadoEn: serializer.fromJson<DateTime>(json['pagadoEn']),
      creadoPorUsuarioId: serializer.fromJson<int>(json['creadoPorUsuarioId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'turnoCajaId': serializer.toJson<int>(turnoCajaId),
      'cuentaId': serializer.toJson<int?>(cuentaId),
      'ventaId': serializer.toJson<int?>(ventaId),
      'metodo': serializer.toJson<String>(metodo),
      'monto': serializer.toJson<int>(monto),
      'referencia': serializer.toJson<String?>(referencia),
      'pagadoEn': serializer.toJson<DateTime>(pagadoEn),
      'creadoPorUsuarioId': serializer.toJson<int>(creadoPorUsuarioId),
    };
  }

  Payment copyWith({
    int? id,
    int? turnoCajaId,
    Value<int?> cuentaId = const Value.absent(),
    Value<int?> ventaId = const Value.absent(),
    String? metodo,
    int? monto,
    Value<String?> referencia = const Value.absent(),
    DateTime? pagadoEn,
    int? creadoPorUsuarioId,
  }) => Payment(
    id: id ?? this.id,
    turnoCajaId: turnoCajaId ?? this.turnoCajaId,
    cuentaId: cuentaId.present ? cuentaId.value : this.cuentaId,
    ventaId: ventaId.present ? ventaId.value : this.ventaId,
    metodo: metodo ?? this.metodo,
    monto: monto ?? this.monto,
    referencia: referencia.present ? referencia.value : this.referencia,
    pagadoEn: pagadoEn ?? this.pagadoEn,
    creadoPorUsuarioId: creadoPorUsuarioId ?? this.creadoPorUsuarioId,
  );
  Payment copyWithCompanion(PaymentsCompanion data) {
    return Payment(
      id: data.id.present ? data.id.value : this.id,
      turnoCajaId: data.turnoCajaId.present
          ? data.turnoCajaId.value
          : this.turnoCajaId,
      cuentaId: data.cuentaId.present ? data.cuentaId.value : this.cuentaId,
      ventaId: data.ventaId.present ? data.ventaId.value : this.ventaId,
      metodo: data.metodo.present ? data.metodo.value : this.metodo,
      monto: data.monto.present ? data.monto.value : this.monto,
      referencia: data.referencia.present
          ? data.referencia.value
          : this.referencia,
      pagadoEn: data.pagadoEn.present ? data.pagadoEn.value : this.pagadoEn,
      creadoPorUsuarioId: data.creadoPorUsuarioId.present
          ? data.creadoPorUsuarioId.value
          : this.creadoPorUsuarioId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Payment(')
          ..write('id: $id, ')
          ..write('turnoCajaId: $turnoCajaId, ')
          ..write('cuentaId: $cuentaId, ')
          ..write('ventaId: $ventaId, ')
          ..write('metodo: $metodo, ')
          ..write('monto: $monto, ')
          ..write('referencia: $referencia, ')
          ..write('pagadoEn: $pagadoEn, ')
          ..write('creadoPorUsuarioId: $creadoPorUsuarioId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    turnoCajaId,
    cuentaId,
    ventaId,
    metodo,
    monto,
    referencia,
    pagadoEn,
    creadoPorUsuarioId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Payment &&
          other.id == this.id &&
          other.turnoCajaId == this.turnoCajaId &&
          other.cuentaId == this.cuentaId &&
          other.ventaId == this.ventaId &&
          other.metodo == this.metodo &&
          other.monto == this.monto &&
          other.referencia == this.referencia &&
          other.pagadoEn == this.pagadoEn &&
          other.creadoPorUsuarioId == this.creadoPorUsuarioId);
}

class PaymentsCompanion extends UpdateCompanion<Payment> {
  final Value<int> id;
  final Value<int> turnoCajaId;
  final Value<int?> cuentaId;
  final Value<int?> ventaId;
  final Value<String> metodo;
  final Value<int> monto;
  final Value<String?> referencia;
  final Value<DateTime> pagadoEn;
  final Value<int> creadoPorUsuarioId;
  const PaymentsCompanion({
    this.id = const Value.absent(),
    this.turnoCajaId = const Value.absent(),
    this.cuentaId = const Value.absent(),
    this.ventaId = const Value.absent(),
    this.metodo = const Value.absent(),
    this.monto = const Value.absent(),
    this.referencia = const Value.absent(),
    this.pagadoEn = const Value.absent(),
    this.creadoPorUsuarioId = const Value.absent(),
  });
  PaymentsCompanion.insert({
    this.id = const Value.absent(),
    required int turnoCajaId,
    this.cuentaId = const Value.absent(),
    this.ventaId = const Value.absent(),
    required String metodo,
    required int monto,
    this.referencia = const Value.absent(),
    required DateTime pagadoEn,
    required int creadoPorUsuarioId,
  }) : turnoCajaId = Value(turnoCajaId),
       metodo = Value(metodo),
       monto = Value(monto),
       pagadoEn = Value(pagadoEn),
       creadoPorUsuarioId = Value(creadoPorUsuarioId);
  static Insertable<Payment> custom({
    Expression<int>? id,
    Expression<int>? turnoCajaId,
    Expression<int>? cuentaId,
    Expression<int>? ventaId,
    Expression<String>? metodo,
    Expression<int>? monto,
    Expression<String>? referencia,
    Expression<DateTime>? pagadoEn,
    Expression<int>? creadoPorUsuarioId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (turnoCajaId != null) 'turno_caja_id': turnoCajaId,
      if (cuentaId != null) 'cuenta_id': cuentaId,
      if (ventaId != null) 'venta_id': ventaId,
      if (metodo != null) 'metodo': metodo,
      if (monto != null) 'monto': monto,
      if (referencia != null) 'referencia': referencia,
      if (pagadoEn != null) 'pagado_en': pagadoEn,
      if (creadoPorUsuarioId != null)
        'creado_por_usuario_id': creadoPorUsuarioId,
    });
  }

  PaymentsCompanion copyWith({
    Value<int>? id,
    Value<int>? turnoCajaId,
    Value<int?>? cuentaId,
    Value<int?>? ventaId,
    Value<String>? metodo,
    Value<int>? monto,
    Value<String?>? referencia,
    Value<DateTime>? pagadoEn,
    Value<int>? creadoPorUsuarioId,
  }) {
    return PaymentsCompanion(
      id: id ?? this.id,
      turnoCajaId: turnoCajaId ?? this.turnoCajaId,
      cuentaId: cuentaId ?? this.cuentaId,
      ventaId: ventaId ?? this.ventaId,
      metodo: metodo ?? this.metodo,
      monto: monto ?? this.monto,
      referencia: referencia ?? this.referencia,
      pagadoEn: pagadoEn ?? this.pagadoEn,
      creadoPorUsuarioId: creadoPorUsuarioId ?? this.creadoPorUsuarioId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (turnoCajaId.present) {
      map['turno_caja_id'] = Variable<int>(turnoCajaId.value);
    }
    if (cuentaId.present) {
      map['cuenta_id'] = Variable<int>(cuentaId.value);
    }
    if (ventaId.present) {
      map['venta_id'] = Variable<int>(ventaId.value);
    }
    if (metodo.present) {
      map['metodo'] = Variable<String>(metodo.value);
    }
    if (monto.present) {
      map['monto'] = Variable<int>(monto.value);
    }
    if (referencia.present) {
      map['referencia'] = Variable<String>(referencia.value);
    }
    if (pagadoEn.present) {
      map['pagado_en'] = Variable<DateTime>(pagadoEn.value);
    }
    if (creadoPorUsuarioId.present) {
      map['creado_por_usuario_id'] = Variable<int>(creadoPorUsuarioId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentsCompanion(')
          ..write('id: $id, ')
          ..write('turnoCajaId: $turnoCajaId, ')
          ..write('cuentaId: $cuentaId, ')
          ..write('ventaId: $ventaId, ')
          ..write('metodo: $metodo, ')
          ..write('monto: $monto, ')
          ..write('referencia: $referencia, ')
          ..write('pagadoEn: $pagadoEn, ')
          ..write('creadoPorUsuarioId: $creadoPorUsuarioId')
          ..write(')'))
        .toString();
  }
}

class $CashMovementsTable extends CashMovements
    with TableInfo<$CashMovementsTable, CashMovement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CashMovementsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _turnoCajaIdMeta = const VerificationMeta(
    'turnoCajaId',
  );
  @override
  late final GeneratedColumn<int> turnoCajaId = GeneratedColumn<int>(
    'turno_caja_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES turnos_caja (id)',
    ),
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoMeta = const VerificationMeta('monto');
  @override
  late final GeneratedColumn<int> monto = GeneratedColumn<int>(
    'monto',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _motivoMeta = const VerificationMeta('motivo');
  @override
  late final GeneratedColumn<String> motivo = GeneratedColumn<String>(
    'motivo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cuentaIdMeta = const VerificationMeta(
    'cuentaId',
  );
  @override
  late final GeneratedColumn<int> cuentaId = GeneratedColumn<int>(
    'cuenta_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cuentas (id)',
    ),
  );
  static const VerificationMeta _ventaIdMeta = const VerificationMeta(
    'ventaId',
  );
  @override
  late final GeneratedColumn<int> ventaId = GeneratedColumn<int>(
    'venta_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ventas (id)',
    ),
  );
  static const VerificationMeta _usuarioIdMeta = const VerificationMeta(
    'usuarioId',
  );
  @override
  late final GeneratedColumn<int> usuarioId = GeneratedColumn<int>(
    'usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    turnoCajaId,
    tipo,
    monto,
    motivo,
    cuentaId,
    ventaId,
    usuarioId,
    creadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movimientos_caja';
  @override
  VerificationContext validateIntegrity(
    Insertable<CashMovement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('turno_caja_id')) {
      context.handle(
        _turnoCajaIdMeta,
        turnoCajaId.isAcceptableOrUnknown(
          data['turno_caja_id']!,
          _turnoCajaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_turnoCajaIdMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('monto')) {
      context.handle(
        _montoMeta,
        monto.isAcceptableOrUnknown(data['monto']!, _montoMeta),
      );
    } else if (isInserting) {
      context.missing(_montoMeta);
    }
    if (data.containsKey('motivo')) {
      context.handle(
        _motivoMeta,
        motivo.isAcceptableOrUnknown(data['motivo']!, _motivoMeta),
      );
    } else if (isInserting) {
      context.missing(_motivoMeta);
    }
    if (data.containsKey('cuenta_id')) {
      context.handle(
        _cuentaIdMeta,
        cuentaId.isAcceptableOrUnknown(data['cuenta_id']!, _cuentaIdMeta),
      );
    }
    if (data.containsKey('venta_id')) {
      context.handle(
        _ventaIdMeta,
        ventaId.isAcceptableOrUnknown(data['venta_id']!, _ventaIdMeta),
      );
    }
    if (data.containsKey('usuario_id')) {
      context.handle(
        _usuarioIdMeta,
        usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_usuarioIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CashMovement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CashMovement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      turnoCajaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}turno_caja_id'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      monto: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monto'],
      )!,
      motivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo'],
      )!,
      cuentaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cuenta_id'],
      ),
      ventaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}venta_id'],
      ),
      usuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}usuario_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
    );
  }

  @override
  $CashMovementsTable createAlias(String alias) {
    return $CashMovementsTable(attachedDatabase, alias);
  }
}

class CashMovement extends DataClass implements Insertable<CashMovement> {
  final int id;
  final int turnoCajaId;
  final String tipo;
  final int monto;
  final String motivo;
  final int? cuentaId;
  final int? ventaId;
  final int usuarioId;
  final DateTime creadoEn;
  const CashMovement({
    required this.id,
    required this.turnoCajaId,
    required this.tipo,
    required this.monto,
    required this.motivo,
    this.cuentaId,
    this.ventaId,
    required this.usuarioId,
    required this.creadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['turno_caja_id'] = Variable<int>(turnoCajaId);
    map['tipo'] = Variable<String>(tipo);
    map['monto'] = Variable<int>(monto);
    map['motivo'] = Variable<String>(motivo);
    if (!nullToAbsent || cuentaId != null) {
      map['cuenta_id'] = Variable<int>(cuentaId);
    }
    if (!nullToAbsent || ventaId != null) {
      map['venta_id'] = Variable<int>(ventaId);
    }
    map['usuario_id'] = Variable<int>(usuarioId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    return map;
  }

  CashMovementsCompanion toCompanion(bool nullToAbsent) {
    return CashMovementsCompanion(
      id: Value(id),
      turnoCajaId: Value(turnoCajaId),
      tipo: Value(tipo),
      monto: Value(monto),
      motivo: Value(motivo),
      cuentaId: cuentaId == null && nullToAbsent
          ? const Value.absent()
          : Value(cuentaId),
      ventaId: ventaId == null && nullToAbsent
          ? const Value.absent()
          : Value(ventaId),
      usuarioId: Value(usuarioId),
      creadoEn: Value(creadoEn),
    );
  }

  factory CashMovement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CashMovement(
      id: serializer.fromJson<int>(json['id']),
      turnoCajaId: serializer.fromJson<int>(json['turnoCajaId']),
      tipo: serializer.fromJson<String>(json['tipo']),
      monto: serializer.fromJson<int>(json['monto']),
      motivo: serializer.fromJson<String>(json['motivo']),
      cuentaId: serializer.fromJson<int?>(json['cuentaId']),
      ventaId: serializer.fromJson<int?>(json['ventaId']),
      usuarioId: serializer.fromJson<int>(json['usuarioId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'turnoCajaId': serializer.toJson<int>(turnoCajaId),
      'tipo': serializer.toJson<String>(tipo),
      'monto': serializer.toJson<int>(monto),
      'motivo': serializer.toJson<String>(motivo),
      'cuentaId': serializer.toJson<int?>(cuentaId),
      'ventaId': serializer.toJson<int?>(ventaId),
      'usuarioId': serializer.toJson<int>(usuarioId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
    };
  }

  CashMovement copyWith({
    int? id,
    int? turnoCajaId,
    String? tipo,
    int? monto,
    String? motivo,
    Value<int?> cuentaId = const Value.absent(),
    Value<int?> ventaId = const Value.absent(),
    int? usuarioId,
    DateTime? creadoEn,
  }) => CashMovement(
    id: id ?? this.id,
    turnoCajaId: turnoCajaId ?? this.turnoCajaId,
    tipo: tipo ?? this.tipo,
    monto: monto ?? this.monto,
    motivo: motivo ?? this.motivo,
    cuentaId: cuentaId.present ? cuentaId.value : this.cuentaId,
    ventaId: ventaId.present ? ventaId.value : this.ventaId,
    usuarioId: usuarioId ?? this.usuarioId,
    creadoEn: creadoEn ?? this.creadoEn,
  );
  CashMovement copyWithCompanion(CashMovementsCompanion data) {
    return CashMovement(
      id: data.id.present ? data.id.value : this.id,
      turnoCajaId: data.turnoCajaId.present
          ? data.turnoCajaId.value
          : this.turnoCajaId,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      monto: data.monto.present ? data.monto.value : this.monto,
      motivo: data.motivo.present ? data.motivo.value : this.motivo,
      cuentaId: data.cuentaId.present ? data.cuentaId.value : this.cuentaId,
      ventaId: data.ventaId.present ? data.ventaId.value : this.ventaId,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CashMovement(')
          ..write('id: $id, ')
          ..write('turnoCajaId: $turnoCajaId, ')
          ..write('tipo: $tipo, ')
          ..write('monto: $monto, ')
          ..write('motivo: $motivo, ')
          ..write('cuentaId: $cuentaId, ')
          ..write('ventaId: $ventaId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    turnoCajaId,
    tipo,
    monto,
    motivo,
    cuentaId,
    ventaId,
    usuarioId,
    creadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CashMovement &&
          other.id == this.id &&
          other.turnoCajaId == this.turnoCajaId &&
          other.tipo == this.tipo &&
          other.monto == this.monto &&
          other.motivo == this.motivo &&
          other.cuentaId == this.cuentaId &&
          other.ventaId == this.ventaId &&
          other.usuarioId == this.usuarioId &&
          other.creadoEn == this.creadoEn);
}

class CashMovementsCompanion extends UpdateCompanion<CashMovement> {
  final Value<int> id;
  final Value<int> turnoCajaId;
  final Value<String> tipo;
  final Value<int> monto;
  final Value<String> motivo;
  final Value<int?> cuentaId;
  final Value<int?> ventaId;
  final Value<int> usuarioId;
  final Value<DateTime> creadoEn;
  const CashMovementsCompanion({
    this.id = const Value.absent(),
    this.turnoCajaId = const Value.absent(),
    this.tipo = const Value.absent(),
    this.monto = const Value.absent(),
    this.motivo = const Value.absent(),
    this.cuentaId = const Value.absent(),
    this.ventaId = const Value.absent(),
    this.usuarioId = const Value.absent(),
    this.creadoEn = const Value.absent(),
  });
  CashMovementsCompanion.insert({
    this.id = const Value.absent(),
    required int turnoCajaId,
    required String tipo,
    required int monto,
    required String motivo,
    this.cuentaId = const Value.absent(),
    this.ventaId = const Value.absent(),
    required int usuarioId,
    this.creadoEn = const Value.absent(),
  }) : turnoCajaId = Value(turnoCajaId),
       tipo = Value(tipo),
       monto = Value(monto),
       motivo = Value(motivo),
       usuarioId = Value(usuarioId);
  static Insertable<CashMovement> custom({
    Expression<int>? id,
    Expression<int>? turnoCajaId,
    Expression<String>? tipo,
    Expression<int>? monto,
    Expression<String>? motivo,
    Expression<int>? cuentaId,
    Expression<int>? ventaId,
    Expression<int>? usuarioId,
    Expression<DateTime>? creadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (turnoCajaId != null) 'turno_caja_id': turnoCajaId,
      if (tipo != null) 'tipo': tipo,
      if (monto != null) 'monto': monto,
      if (motivo != null) 'motivo': motivo,
      if (cuentaId != null) 'cuenta_id': cuentaId,
      if (ventaId != null) 'venta_id': ventaId,
      if (usuarioId != null) 'usuario_id': usuarioId,
      if (creadoEn != null) 'creado_en': creadoEn,
    });
  }

  CashMovementsCompanion copyWith({
    Value<int>? id,
    Value<int>? turnoCajaId,
    Value<String>? tipo,
    Value<int>? monto,
    Value<String>? motivo,
    Value<int?>? cuentaId,
    Value<int?>? ventaId,
    Value<int>? usuarioId,
    Value<DateTime>? creadoEn,
  }) {
    return CashMovementsCompanion(
      id: id ?? this.id,
      turnoCajaId: turnoCajaId ?? this.turnoCajaId,
      tipo: tipo ?? this.tipo,
      monto: monto ?? this.monto,
      motivo: motivo ?? this.motivo,
      cuentaId: cuentaId ?? this.cuentaId,
      ventaId: ventaId ?? this.ventaId,
      usuarioId: usuarioId ?? this.usuarioId,
      creadoEn: creadoEn ?? this.creadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (turnoCajaId.present) {
      map['turno_caja_id'] = Variable<int>(turnoCajaId.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (monto.present) {
      map['monto'] = Variable<int>(monto.value);
    }
    if (motivo.present) {
      map['motivo'] = Variable<String>(motivo.value);
    }
    if (cuentaId.present) {
      map['cuenta_id'] = Variable<int>(cuentaId.value);
    }
    if (ventaId.present) {
      map['venta_id'] = Variable<int>(ventaId.value);
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<int>(usuarioId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CashMovementsCompanion(')
          ..write('id: $id, ')
          ..write('turnoCajaId: $turnoCajaId, ')
          ..write('tipo: $tipo, ')
          ..write('monto: $monto, ')
          ..write('motivo: $motivo, ')
          ..write('cuentaId: $cuentaId, ')
          ..write('ventaId: $ventaId, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }
}

class $InventoryMovementsTable extends InventoryMovements
    with TableInfo<$InventoryMovementsTable, InventoryMovement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryMovementsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _productoIdMeta = const VerificationMeta(
    'productoId',
  );
  @override
  late final GeneratedColumn<int> productoId = GeneratedColumn<int>(
    'producto_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES productos (id)',
    ),
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cantidadMeta = const VerificationMeta(
    'cantidad',
  );
  @override
  late final GeneratedColumn<int> cantidad = GeneratedColumn<int>(
    'cantidad',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detalleVentaIdMeta = const VerificationMeta(
    'detalleVentaId',
  );
  @override
  late final GeneratedColumn<int> detalleVentaId = GeneratedColumn<int>(
    'detalle_venta_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES detalle_ventas (id)',
    ),
  );
  static const VerificationMeta _motivoMeta = const VerificationMeta('motivo');
  @override
  late final GeneratedColumn<String> motivo = GeneratedColumn<String>(
    'motivo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _usuarioIdMeta = const VerificationMeta(
    'usuarioId',
  );
  @override
  late final GeneratedColumn<int> usuarioId = GeneratedColumn<int>(
    'usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id)',
    ),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    productoId,
    tipo,
    cantidad,
    detalleVentaId,
    motivo,
    usuarioId,
    creadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movimientos_inventario';
  @override
  VerificationContext validateIntegrity(
    Insertable<InventoryMovement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('producto_id')) {
      context.handle(
        _productoIdMeta,
        productoId.isAcceptableOrUnknown(data['producto_id']!, _productoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productoIdMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('cantidad')) {
      context.handle(
        _cantidadMeta,
        cantidad.isAcceptableOrUnknown(data['cantidad']!, _cantidadMeta),
      );
    } else if (isInserting) {
      context.missing(_cantidadMeta);
    }
    if (data.containsKey('detalle_venta_id')) {
      context.handle(
        _detalleVentaIdMeta,
        detalleVentaId.isAcceptableOrUnknown(
          data['detalle_venta_id']!,
          _detalleVentaIdMeta,
        ),
      );
    }
    if (data.containsKey('motivo')) {
      context.handle(
        _motivoMeta,
        motivo.isAcceptableOrUnknown(data['motivo']!, _motivoMeta),
      );
    }
    if (data.containsKey('usuario_id')) {
      context.handle(
        _usuarioIdMeta,
        usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_usuarioIdMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryMovement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryMovement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      productoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}producto_id'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      cantidad: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad'],
      )!,
      detalleVentaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}detalle_venta_id'],
      ),
      motivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo'],
      ),
      usuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}usuario_id'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
    );
  }

  @override
  $InventoryMovementsTable createAlias(String alias) {
    return $InventoryMovementsTable(attachedDatabase, alias);
  }
}

class InventoryMovement extends DataClass
    implements Insertable<InventoryMovement> {
  final int id;
  final int productoId;
  final String tipo;
  final int cantidad;
  final int? detalleVentaId;
  final String? motivo;
  final int usuarioId;
  final DateTime creadoEn;
  const InventoryMovement({
    required this.id,
    required this.productoId,
    required this.tipo,
    required this.cantidad,
    this.detalleVentaId,
    this.motivo,
    required this.usuarioId,
    required this.creadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['producto_id'] = Variable<int>(productoId);
    map['tipo'] = Variable<String>(tipo);
    map['cantidad'] = Variable<int>(cantidad);
    if (!nullToAbsent || detalleVentaId != null) {
      map['detalle_venta_id'] = Variable<int>(detalleVentaId);
    }
    if (!nullToAbsent || motivo != null) {
      map['motivo'] = Variable<String>(motivo);
    }
    map['usuario_id'] = Variable<int>(usuarioId);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    return map;
  }

  InventoryMovementsCompanion toCompanion(bool nullToAbsent) {
    return InventoryMovementsCompanion(
      id: Value(id),
      productoId: Value(productoId),
      tipo: Value(tipo),
      cantidad: Value(cantidad),
      detalleVentaId: detalleVentaId == null && nullToAbsent
          ? const Value.absent()
          : Value(detalleVentaId),
      motivo: motivo == null && nullToAbsent
          ? const Value.absent()
          : Value(motivo),
      usuarioId: Value(usuarioId),
      creadoEn: Value(creadoEn),
    );
  }

  factory InventoryMovement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryMovement(
      id: serializer.fromJson<int>(json['id']),
      productoId: serializer.fromJson<int>(json['productoId']),
      tipo: serializer.fromJson<String>(json['tipo']),
      cantidad: serializer.fromJson<int>(json['cantidad']),
      detalleVentaId: serializer.fromJson<int?>(json['detalleVentaId']),
      motivo: serializer.fromJson<String?>(json['motivo']),
      usuarioId: serializer.fromJson<int>(json['usuarioId']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'productoId': serializer.toJson<int>(productoId),
      'tipo': serializer.toJson<String>(tipo),
      'cantidad': serializer.toJson<int>(cantidad),
      'detalleVentaId': serializer.toJson<int?>(detalleVentaId),
      'motivo': serializer.toJson<String?>(motivo),
      'usuarioId': serializer.toJson<int>(usuarioId),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
    };
  }

  InventoryMovement copyWith({
    int? id,
    int? productoId,
    String? tipo,
    int? cantidad,
    Value<int?> detalleVentaId = const Value.absent(),
    Value<String?> motivo = const Value.absent(),
    int? usuarioId,
    DateTime? creadoEn,
  }) => InventoryMovement(
    id: id ?? this.id,
    productoId: productoId ?? this.productoId,
    tipo: tipo ?? this.tipo,
    cantidad: cantidad ?? this.cantidad,
    detalleVentaId: detalleVentaId.present
        ? detalleVentaId.value
        : this.detalleVentaId,
    motivo: motivo.present ? motivo.value : this.motivo,
    usuarioId: usuarioId ?? this.usuarioId,
    creadoEn: creadoEn ?? this.creadoEn,
  );
  InventoryMovement copyWithCompanion(InventoryMovementsCompanion data) {
    return InventoryMovement(
      id: data.id.present ? data.id.value : this.id,
      productoId: data.productoId.present
          ? data.productoId.value
          : this.productoId,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      cantidad: data.cantidad.present ? data.cantidad.value : this.cantidad,
      detalleVentaId: data.detalleVentaId.present
          ? data.detalleVentaId.value
          : this.detalleVentaId,
      motivo: data.motivo.present ? data.motivo.value : this.motivo,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryMovement(')
          ..write('id: $id, ')
          ..write('productoId: $productoId, ')
          ..write('tipo: $tipo, ')
          ..write('cantidad: $cantidad, ')
          ..write('detalleVentaId: $detalleVentaId, ')
          ..write('motivo: $motivo, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    productoId,
    tipo,
    cantidad,
    detalleVentaId,
    motivo,
    usuarioId,
    creadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryMovement &&
          other.id == this.id &&
          other.productoId == this.productoId &&
          other.tipo == this.tipo &&
          other.cantidad == this.cantidad &&
          other.detalleVentaId == this.detalleVentaId &&
          other.motivo == this.motivo &&
          other.usuarioId == this.usuarioId &&
          other.creadoEn == this.creadoEn);
}

class InventoryMovementsCompanion extends UpdateCompanion<InventoryMovement> {
  final Value<int> id;
  final Value<int> productoId;
  final Value<String> tipo;
  final Value<int> cantidad;
  final Value<int?> detalleVentaId;
  final Value<String?> motivo;
  final Value<int> usuarioId;
  final Value<DateTime> creadoEn;
  const InventoryMovementsCompanion({
    this.id = const Value.absent(),
    this.productoId = const Value.absent(),
    this.tipo = const Value.absent(),
    this.cantidad = const Value.absent(),
    this.detalleVentaId = const Value.absent(),
    this.motivo = const Value.absent(),
    this.usuarioId = const Value.absent(),
    this.creadoEn = const Value.absent(),
  });
  InventoryMovementsCompanion.insert({
    this.id = const Value.absent(),
    required int productoId,
    required String tipo,
    required int cantidad,
    this.detalleVentaId = const Value.absent(),
    this.motivo = const Value.absent(),
    required int usuarioId,
    this.creadoEn = const Value.absent(),
  }) : productoId = Value(productoId),
       tipo = Value(tipo),
       cantidad = Value(cantidad),
       usuarioId = Value(usuarioId);
  static Insertable<InventoryMovement> custom({
    Expression<int>? id,
    Expression<int>? productoId,
    Expression<String>? tipo,
    Expression<int>? cantidad,
    Expression<int>? detalleVentaId,
    Expression<String>? motivo,
    Expression<int>? usuarioId,
    Expression<DateTime>? creadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (productoId != null) 'producto_id': productoId,
      if (tipo != null) 'tipo': tipo,
      if (cantidad != null) 'cantidad': cantidad,
      if (detalleVentaId != null) 'detalle_venta_id': detalleVentaId,
      if (motivo != null) 'motivo': motivo,
      if (usuarioId != null) 'usuario_id': usuarioId,
      if (creadoEn != null) 'creado_en': creadoEn,
    });
  }

  InventoryMovementsCompanion copyWith({
    Value<int>? id,
    Value<int>? productoId,
    Value<String>? tipo,
    Value<int>? cantidad,
    Value<int?>? detalleVentaId,
    Value<String?>? motivo,
    Value<int>? usuarioId,
    Value<DateTime>? creadoEn,
  }) {
    return InventoryMovementsCompanion(
      id: id ?? this.id,
      productoId: productoId ?? this.productoId,
      tipo: tipo ?? this.tipo,
      cantidad: cantidad ?? this.cantidad,
      detalleVentaId: detalleVentaId ?? this.detalleVentaId,
      motivo: motivo ?? this.motivo,
      usuarioId: usuarioId ?? this.usuarioId,
      creadoEn: creadoEn ?? this.creadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (productoId.present) {
      map['producto_id'] = Variable<int>(productoId.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (cantidad.present) {
      map['cantidad'] = Variable<int>(cantidad.value);
    }
    if (detalleVentaId.present) {
      map['detalle_venta_id'] = Variable<int>(detalleVentaId.value);
    }
    if (motivo.present) {
      map['motivo'] = Variable<String>(motivo.value);
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<int>(usuarioId.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryMovementsCompanion(')
          ..write('id: $id, ')
          ..write('productoId: $productoId, ')
          ..write('tipo: $tipo, ')
          ..write('cantidad: $cantidad, ')
          ..write('detalleVentaId: $detalleVentaId, ')
          ..write('motivo: $motivo, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTable users = $UsersTable(this);
  late final $ProductCategoriesTable productCategories =
      $ProductCategoriesTable(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $RatesTable rates = $RatesTable(this);
  late final $BilliardTablesTable billiardTables = $BilliardTablesTable(this);
  late final $GameSessionsTable gameSessions = $GameSessionsTable(this);
  late final $SessionPausesTable sessionPauses = $SessionPausesTable(this);
  late final $TableChangesTable tableChanges = $TableChangesTable(this);
  late final $CashShiftsTable cashShifts = $CashShiftsTable(this);
  late final $AccountsTable accounts = $AccountsTable(this);
  late final $AccountDiscountsTable accountDiscounts = $AccountDiscountsTable(
    this,
  );
  late final $SalesTable sales = $SalesTable(this);
  late final $SaleItemsTable saleItems = $SaleItemsTable(this);
  late final $PaymentsTable payments = $PaymentsTable(this);
  late final $CashMovementsTable cashMovements = $CashMovementsTable(this);
  late final $InventoryMovementsTable inventoryMovements =
      $InventoryMovementsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    users,
    productCategories,
    products,
    rates,
    billiardTables,
    gameSessions,
    sessionPauses,
    tableChanges,
    cashShifts,
    accounts,
    accountDiscounts,
    sales,
    saleItems,
    payments,
    cashMovements,
    inventoryMovements,
  ];
}

typedef $$UsersTableCreateCompanionBuilder =
    UsersCompanion Function({
      Value<int> id,
      required String nombre,
      required String usuario,
      required String hashAcceso,
      Value<String> rol,
      Value<bool> activo,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
    });
typedef $$UsersTableUpdateCompanionBuilder =
    UsersCompanion Function({
      Value<int> id,
      Value<String> nombre,
      Value<String> usuario,
      Value<String> hashAcceso,
      Value<String> rol,
      Value<bool> activo,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
    });

final class $$UsersTableReferences
    extends BaseReferences<_$AppDatabase, $UsersTable, User> {
  $$UsersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$GameSessionsTable, List<GameSession>>
  _gameSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.gameSessions,
    aliasName: $_aliasNameGenerator(
      db.users.id,
      db.gameSessions.abiertaPorUsuarioId,
    ),
  );

  $$GameSessionsTableProcessedTableManager get gameSessionsRefs {
    final manager = $$GameSessionsTableTableManager($_db, $_db.gameSessions)
        .filter(
          (f) => f.abiertaPorUsuarioId.id.sqlEquals($_itemColumn<int>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_gameSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CashShiftsTable, List<CashShift>>
  _cashShiftsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.cashShifts,
    aliasName: $_aliasNameGenerator(
      db.users.id,
      db.cashShifts.abiertoPorUsuarioId,
    ),
  );

  $$CashShiftsTableProcessedTableManager get cashShiftsRefs {
    final manager = $$CashShiftsTableTableManager($_db, $_db.cashShifts).filter(
      (f) => f.abiertoPorUsuarioId.id.sqlEquals($_itemColumn<int>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_cashShiftsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AccountsTable, List<Account>> _accountsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.accounts,
    aliasName: $_aliasNameGenerator(
      db.users.id,
      db.accounts.anuladaPorUsuarioId,
    ),
  );

  $$AccountsTableProcessedTableManager get accountsRefs {
    final manager = $$AccountsTableTableManager($_db, $_db.accounts).filter(
      (f) => f.anuladaPorUsuarioId.id.sqlEquals($_itemColumn<int>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_accountsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AccountDiscountsTable, List<AccountDiscount>>
  _accountDiscountsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.accountDiscounts,
    aliasName: $_aliasNameGenerator(
      db.users.id,
      db.accountDiscounts.creadoPorUsuarioId,
    ),
  );

  $$AccountDiscountsTableProcessedTableManager get accountDiscountsRefs {
    final manager =
        $$AccountDiscountsTableTableManager($_db, $_db.accountDiscounts).filter(
          (f) => f.creadoPorUsuarioId.id.sqlEquals($_itemColumn<int>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _accountDiscountsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SalesTable, List<Sale>> _voidedSalesTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sales,
    aliasName: $_aliasNameGenerator(db.users.id, db.sales.anuladaPorUsuarioId),
  );

  $$SalesTableProcessedTableManager get voidedSales {
    final manager = $$SalesTableTableManager($_db, $_db.sales).filter(
      (f) => f.anuladaPorUsuarioId.id.sqlEquals($_itemColumn<int>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_voidedSalesTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CashMovementsTable, List<CashMovement>>
  _cashMovementsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.cashMovements,
    aliasName: $_aliasNameGenerator(db.users.id, db.cashMovements.usuarioId),
  );

  $$CashMovementsTableProcessedTableManager get cashMovementsRefs {
    final manager = $$CashMovementsTableTableManager(
      $_db,
      $_db.cashMovements,
    ).filter((f) => f.usuarioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_cashMovementsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InventoryMovementsTable, List<InventoryMovement>>
  _inventoryMovementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inventoryMovements,
        aliasName: $_aliasNameGenerator(
          db.users.id,
          db.inventoryMovements.usuarioId,
        ),
      );

  $$InventoryMovementsTableProcessedTableManager get inventoryMovementsRefs {
    final manager = $$InventoryMovementsTableTableManager(
      $_db,
      $_db.inventoryMovements,
    ).filter((f) => f.usuarioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inventoryMovementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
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

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get usuario => $composableBuilder(
    column: $table.usuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hashAcceso => $composableBuilder(
    column: $table.hashAcceso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rol => $composableBuilder(
    column: $table.rol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> gameSessionsRefs(
    Expression<bool> Function($$GameSessionsTableFilterComposer f) f,
  ) {
    final $$GameSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.abiertaPorUsuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableFilterComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> cashShiftsRefs(
    Expression<bool> Function($$CashShiftsTableFilterComposer f) f,
  ) {
    final $$CashShiftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.abiertoPorUsuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableFilterComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> accountsRefs(
    Expression<bool> Function($$AccountsTableFilterComposer f) f,
  ) {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.anuladaPorUsuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> accountDiscountsRefs(
    Expression<bool> Function($$AccountDiscountsTableFilterComposer f) f,
  ) {
    final $$AccountDiscountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accountDiscounts,
      getReferencedColumn: (t) => t.creadoPorUsuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountDiscountsTableFilterComposer(
            $db: $db,
            $table: $db.accountDiscounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> voidedSales(
    Expression<bool> Function($$SalesTableFilterComposer f) f,
  ) {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.anuladaPorUsuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> cashMovementsRefs(
    Expression<bool> Function($$CashMovementsTableFilterComposer f) f,
  ) {
    final $$CashMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashMovements,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashMovementsTableFilterComposer(
            $db: $db,
            $table: $db.cashMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> inventoryMovementsRefs(
    Expression<bool> Function($$InventoryMovementsTableFilterComposer f) f,
  ) {
    final $$InventoryMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inventoryMovements,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryMovementsTableFilterComposer(
            $db: $db,
            $table: $db.inventoryMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UsersTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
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

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get usuario => $composableBuilder(
    column: $table.usuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hashAcceso => $composableBuilder(
    column: $table.hashAcceso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rol => $composableBuilder(
    column: $table.rol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get usuario =>
      $composableBuilder(column: $table.usuario, builder: (column) => column);

  GeneratedColumn<String> get hashAcceso => $composableBuilder(
    column: $table.hashAcceso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rol =>
      $composableBuilder(column: $table.rol, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  Expression<T> gameSessionsRefs<T extends Object>(
    Expression<T> Function($$GameSessionsTableAnnotationComposer a) f,
  ) {
    final $$GameSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.abiertaPorUsuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> cashShiftsRefs<T extends Object>(
    Expression<T> Function($$CashShiftsTableAnnotationComposer a) f,
  ) {
    final $$CashShiftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.abiertoPorUsuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableAnnotationComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> accountsRefs<T extends Object>(
    Expression<T> Function($$AccountsTableAnnotationComposer a) f,
  ) {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.anuladaPorUsuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> accountDiscountsRefs<T extends Object>(
    Expression<T> Function($$AccountDiscountsTableAnnotationComposer a) f,
  ) {
    final $$AccountDiscountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accountDiscounts,
      getReferencedColumn: (t) => t.creadoPorUsuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountDiscountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accountDiscounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> voidedSales<T extends Object>(
    Expression<T> Function($$SalesTableAnnotationComposer a) f,
  ) {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.anuladaPorUsuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> cashMovementsRefs<T extends Object>(
    Expression<T> Function($$CashMovementsTableAnnotationComposer a) f,
  ) {
    final $$CashMovementsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashMovements,
      getReferencedColumn: (t) => t.usuarioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashMovementsTableAnnotationComposer(
            $db: $db,
            $table: $db.cashMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> inventoryMovementsRefs<T extends Object>(
    Expression<T> Function($$InventoryMovementsTableAnnotationComposer a) f,
  ) {
    final $$InventoryMovementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inventoryMovements,
          getReferencedColumn: (t) => t.usuarioId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InventoryMovementsTableAnnotationComposer(
                $db: $db,
                $table: $db.inventoryMovements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$UsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTable,
          User,
          $$UsersTableFilterComposer,
          $$UsersTableOrderingComposer,
          $$UsersTableAnnotationComposer,
          $$UsersTableCreateCompanionBuilder,
          $$UsersTableUpdateCompanionBuilder,
          (User, $$UsersTableReferences),
          User,
          PrefetchHooks Function({
            bool gameSessionsRefs,
            bool cashShiftsRefs,
            bool accountsRefs,
            bool accountDiscountsRefs,
            bool voidedSales,
            bool cashMovementsRefs,
            bool inventoryMovementsRefs,
          })
        > {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> usuario = const Value.absent(),
                Value<String> hashAcceso = const Value.absent(),
                Value<String> rol = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                nombre: nombre,
                usuario: usuario,
                hashAcceso: hashAcceso,
                rol: rol,
                activo: activo,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                required String usuario,
                required String hashAcceso,
                Value<String> rol = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                nombre: nombre,
                usuario: usuario,
                hashAcceso: hashAcceso,
                rol: rol,
                activo: activo,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$UsersTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                gameSessionsRefs = false,
                cashShiftsRefs = false,
                accountsRefs = false,
                accountDiscountsRefs = false,
                voidedSales = false,
                cashMovementsRefs = false,
                inventoryMovementsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (gameSessionsRefs) db.gameSessions,
                    if (cashShiftsRefs) db.cashShifts,
                    if (accountsRefs) db.accounts,
                    if (accountDiscountsRefs) db.accountDiscounts,
                    if (voidedSales) db.sales,
                    if (cashMovementsRefs) db.cashMovements,
                    if (inventoryMovementsRefs) db.inventoryMovements,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (gameSessionsRefs)
                        await $_getPrefetchedData<
                          User,
                          $UsersTable,
                          GameSession
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._gameSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).gameSessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.abiertaPorUsuarioId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (cashShiftsRefs)
                        await $_getPrefetchedData<User, $UsersTable, CashShift>(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._cashShiftsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).cashShiftsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.abiertoPorUsuarioId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (accountsRefs)
                        await $_getPrefetchedData<User, $UsersTable, Account>(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._accountsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).accountsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.anuladaPorUsuarioId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (accountDiscountsRefs)
                        await $_getPrefetchedData<
                          User,
                          $UsersTable,
                          AccountDiscount
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._accountDiscountsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).accountDiscountsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.creadoPorUsuarioId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (voidedSales)
                        await $_getPrefetchedData<User, $UsersTable, Sale>(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._voidedSalesTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(db, table, p0).voidedSales,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.anuladaPorUsuarioId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (cashMovementsRefs)
                        await $_getPrefetchedData<
                          User,
                          $UsersTable,
                          CashMovement
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._cashMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).cashMovementsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.usuarioId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (inventoryMovementsRefs)
                        await $_getPrefetchedData<
                          User,
                          $UsersTable,
                          InventoryMovement
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._inventoryMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).inventoryMovementsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.usuarioId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$UsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTable,
      User,
      $$UsersTableFilterComposer,
      $$UsersTableOrderingComposer,
      $$UsersTableAnnotationComposer,
      $$UsersTableCreateCompanionBuilder,
      $$UsersTableUpdateCompanionBuilder,
      (User, $$UsersTableReferences),
      User,
      PrefetchHooks Function({
        bool gameSessionsRefs,
        bool cashShiftsRefs,
        bool accountsRefs,
        bool accountDiscountsRefs,
        bool voidedSales,
        bool cashMovementsRefs,
        bool inventoryMovementsRefs,
      })
    >;
typedef $$ProductCategoriesTableCreateCompanionBuilder =
    ProductCategoriesCompanion Function({
      Value<int> id,
      required String nombre,
    });
typedef $$ProductCategoriesTableUpdateCompanionBuilder =
    ProductCategoriesCompanion Function({Value<int> id, Value<String> nombre});

final class $$ProductCategoriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProductCategoriesTable,
          ProductCategory
        > {
  $$ProductCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ProductsTable, List<Product>> _productsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.products,
    aliasName: $_aliasNameGenerator(
      db.productCategories.id,
      db.products.categoriaId,
    ),
  );

  $$ProductsTableProcessedTableManager get productsRefs {
    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.categoriaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_productsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProductCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $ProductCategoriesTable> {
  $$ProductCategoriesTableFilterComposer({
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

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> productsRefs(
    Expression<bool> Function($$ProductsTableFilterComposer f) f,
  ) {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductCategoriesTable> {
  $$ProductCategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductCategoriesTable> {
  $$ProductCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  Expression<T> productsRefs<T extends Object>(
    Expression<T> Function($$ProductsTableAnnotationComposer a) f,
  ) {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductCategoriesTable,
          ProductCategory,
          $$ProductCategoriesTableFilterComposer,
          $$ProductCategoriesTableOrderingComposer,
          $$ProductCategoriesTableAnnotationComposer,
          $$ProductCategoriesTableCreateCompanionBuilder,
          $$ProductCategoriesTableUpdateCompanionBuilder,
          (ProductCategory, $$ProductCategoriesTableReferences),
          ProductCategory,
          PrefetchHooks Function({bool productsRefs})
        > {
  $$ProductCategoriesTableTableManager(
    _$AppDatabase db,
    $ProductCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductCategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
              }) => ProductCategoriesCompanion(id: id, nombre: nombre),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
              }) => ProductCategoriesCompanion.insert(id: id, nombre: nombre),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProductCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (productsRefs) db.products],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (productsRefs)
                    await $_getPrefetchedData<
                      ProductCategory,
                      $ProductCategoriesTable,
                      Product
                    >(
                      currentTable: table,
                      referencedTable: $$ProductCategoriesTableReferences
                          ._productsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ProductCategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).productsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.categoriaId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ProductCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductCategoriesTable,
      ProductCategory,
      $$ProductCategoriesTableFilterComposer,
      $$ProductCategoriesTableOrderingComposer,
      $$ProductCategoriesTableAnnotationComposer,
      $$ProductCategoriesTableCreateCompanionBuilder,
      $$ProductCategoriesTableUpdateCompanionBuilder,
      (ProductCategory, $$ProductCategoriesTableReferences),
      ProductCategory,
      PrefetchHooks Function({bool productsRefs})
    >;
typedef $$ProductsTableCreateCompanionBuilder =
    ProductsCompanion Function({
      Value<int> id,
      required int categoriaId,
      required String nombre,
      required int precio,
      Value<int> stock,
      Value<bool> esServicio,
      Value<bool> activo,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
    });
typedef $$ProductsTableUpdateCompanionBuilder =
    ProductsCompanion Function({
      Value<int> id,
      Value<int> categoriaId,
      Value<String> nombre,
      Value<int> precio,
      Value<int> stock,
      Value<bool> esServicio,
      Value<bool> activo,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
    });

final class $$ProductsTableReferences
    extends BaseReferences<_$AppDatabase, $ProductsTable, Product> {
  $$ProductsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProductCategoriesTable _categoriaIdTable(_$AppDatabase db) =>
      db.productCategories.createAlias(
        $_aliasNameGenerator(db.products.categoriaId, db.productCategories.id),
      );

  $$ProductCategoriesTableProcessedTableManager get categoriaId {
    final $_column = $_itemColumn<int>('categoria_id')!;

    final manager = $$ProductCategoriesTableTableManager(
      $_db,
      $_db.productCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoriaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SaleItemsTable, List<SaleItem>>
  _saleItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleItems,
    aliasName: $_aliasNameGenerator(db.products.id, db.saleItems.productoId),
  );

  $$SaleItemsTableProcessedTableManager get saleItemsRefs {
    final manager = $$SaleItemsTableTableManager(
      $_db,
      $_db.saleItems,
    ).filter((f) => f.productoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_saleItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InventoryMovementsTable, List<InventoryMovement>>
  _inventoryMovementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inventoryMovements,
        aliasName: $_aliasNameGenerator(
          db.products.id,
          db.inventoryMovements.productoId,
        ),
      );

  $$InventoryMovementsTableProcessedTableManager get inventoryMovementsRefs {
    final manager = $$InventoryMovementsTableTableManager(
      $_db,
      $_db.inventoryMovements,
    ).filter((f) => f.productoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inventoryMovementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProductsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableFilterComposer({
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

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get precio => $composableBuilder(
    column: $table.precio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stock => $composableBuilder(
    column: $table.stock,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get esServicio => $composableBuilder(
    column: $table.esServicio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductCategoriesTableFilterComposer get categoriaId {
    final $$ProductCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.productCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.productCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> saleItemsRefs(
    Expression<bool> Function($$SaleItemsTableFilterComposer f) f,
  ) {
    final $$SaleItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.productoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableFilterComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> inventoryMovementsRefs(
    Expression<bool> Function($$InventoryMovementsTableFilterComposer f) f,
  ) {
    final $$InventoryMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inventoryMovements,
      getReferencedColumn: (t) => t.productoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryMovementsTableFilterComposer(
            $db: $db,
            $table: $db.inventoryMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableOrderingComposer({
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

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get precio => $composableBuilder(
    column: $table.precio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stock => $composableBuilder(
    column: $table.stock,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get esServicio => $composableBuilder(
    column: $table.esServicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductCategoriesTableOrderingComposer get categoriaId {
    final $$ProductCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.productCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.productCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get precio =>
      $composableBuilder(column: $table.precio, builder: (column) => column);

  GeneratedColumn<int> get stock =>
      $composableBuilder(column: $table.stock, builder: (column) => column);

  GeneratedColumn<bool> get esServicio => $composableBuilder(
    column: $table.esServicio,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  $$ProductCategoriesTableAnnotationComposer get categoriaId {
    final $$ProductCategoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoriaId,
          referencedTable: $db.productCategories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProductCategoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.productCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> saleItemsRefs<T extends Object>(
    Expression<T> Function($$SaleItemsTableAnnotationComposer a) f,
  ) {
    final $$SaleItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.productoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> inventoryMovementsRefs<T extends Object>(
    Expression<T> Function($$InventoryMovementsTableAnnotationComposer a) f,
  ) {
    final $$InventoryMovementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inventoryMovements,
          getReferencedColumn: (t) => t.productoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InventoryMovementsTableAnnotationComposer(
                $db: $db,
                $table: $db.inventoryMovements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProductsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductsTable,
          Product,
          $$ProductsTableFilterComposer,
          $$ProductsTableOrderingComposer,
          $$ProductsTableAnnotationComposer,
          $$ProductsTableCreateCompanionBuilder,
          $$ProductsTableUpdateCompanionBuilder,
          (Product, $$ProductsTableReferences),
          Product,
          PrefetchHooks Function({
            bool categoriaId,
            bool saleItemsRefs,
            bool inventoryMovementsRefs,
          })
        > {
  $$ProductsTableTableManager(_$AppDatabase db, $ProductsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> categoriaId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> precio = const Value.absent(),
                Value<int> stock = const Value.absent(),
                Value<bool> esServicio = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => ProductsCompanion(
                id: id,
                categoriaId: categoriaId,
                nombre: nombre,
                precio: precio,
                stock: stock,
                esServicio: esServicio,
                activo: activo,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int categoriaId,
                required String nombre,
                required int precio,
                Value<int> stock = const Value.absent(),
                Value<bool> esServicio = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => ProductsCompanion.insert(
                id: id,
                categoriaId: categoriaId,
                nombre: nombre,
                precio: precio,
                stock: stock,
                esServicio: esServicio,
                activo: activo,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProductsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                categoriaId = false,
                saleItemsRefs = false,
                inventoryMovementsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (saleItemsRefs) db.saleItems,
                    if (inventoryMovementsRefs) db.inventoryMovements,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (categoriaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.categoriaId,
                                    referencedTable: $$ProductsTableReferences
                                        ._categoriaIdTable(db),
                                    referencedColumn: $$ProductsTableReferences
                                        ._categoriaIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (saleItemsRefs)
                        await $_getPrefetchedData<
                          Product,
                          $ProductsTable,
                          SaleItem
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._saleItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).saleItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.productoId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (inventoryMovementsRefs)
                        await $_getPrefetchedData<
                          Product,
                          $ProductsTable,
                          InventoryMovement
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._inventoryMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).inventoryMovementsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.productoId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductsTable,
      Product,
      $$ProductsTableFilterComposer,
      $$ProductsTableOrderingComposer,
      $$ProductsTableAnnotationComposer,
      $$ProductsTableCreateCompanionBuilder,
      $$ProductsTableUpdateCompanionBuilder,
      (Product, $$ProductsTableReferences),
      Product,
      PrefetchHooks Function({
        bool categoriaId,
        bool saleItemsRefs,
        bool inventoryMovementsRefs,
      })
    >;
typedef $$RatesTableCreateCompanionBuilder =
    RatesCompanion Function({
      Value<int> id,
      required String nombre,
      required int precioHora,
      Value<bool> activa,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
    });
typedef $$RatesTableUpdateCompanionBuilder =
    RatesCompanion Function({
      Value<int> id,
      Value<String> nombre,
      Value<int> precioHora,
      Value<bool> activa,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
    });

final class $$RatesTableReferences
    extends BaseReferences<_$AppDatabase, $RatesTable, Rate> {
  $$RatesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BilliardTablesTable, List<BilliardTable>>
  _billiardTablesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.billiardTables,
    aliasName: $_aliasNameGenerator(db.rates.id, db.billiardTables.tarifaId),
  );

  $$BilliardTablesTableProcessedTableManager get billiardTablesRefs {
    final manager = $$BilliardTablesTableTableManager(
      $_db,
      $_db.billiardTables,
    ).filter((f) => f.tarifaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_billiardTablesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GameSessionsTable, List<GameSession>>
  _gameSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.gameSessions,
    aliasName: $_aliasNameGenerator(db.rates.id, db.gameSessions.tarifaId),
  );

  $$GameSessionsTableProcessedTableManager get gameSessionsRefs {
    final manager = $$GameSessionsTableTableManager(
      $_db,
      $_db.gameSessions,
    ).filter((f) => f.tarifaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_gameSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RatesTableFilterComposer extends Composer<_$AppDatabase, $RatesTable> {
  $$RatesTableFilterComposer({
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

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get precioHora => $composableBuilder(
    column: $table.precioHora,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activa => $composableBuilder(
    column: $table.activa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> billiardTablesRefs(
    Expression<bool> Function($$BilliardTablesTableFilterComposer f) f,
  ) {
    final $$BilliardTablesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.billiardTables,
      getReferencedColumn: (t) => t.tarifaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BilliardTablesTableFilterComposer(
            $db: $db,
            $table: $db.billiardTables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> gameSessionsRefs(
    Expression<bool> Function($$GameSessionsTableFilterComposer f) f,
  ) {
    final $$GameSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.tarifaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableFilterComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RatesTableOrderingComposer
    extends Composer<_$AppDatabase, $RatesTable> {
  $$RatesTableOrderingComposer({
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

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get precioHora => $composableBuilder(
    column: $table.precioHora,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activa => $composableBuilder(
    column: $table.activa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RatesTable> {
  $$RatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get precioHora => $composableBuilder(
    column: $table.precioHora,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get activa =>
      $composableBuilder(column: $table.activa, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  Expression<T> billiardTablesRefs<T extends Object>(
    Expression<T> Function($$BilliardTablesTableAnnotationComposer a) f,
  ) {
    final $$BilliardTablesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.billiardTables,
      getReferencedColumn: (t) => t.tarifaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BilliardTablesTableAnnotationComposer(
            $db: $db,
            $table: $db.billiardTables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> gameSessionsRefs<T extends Object>(
    Expression<T> Function($$GameSessionsTableAnnotationComposer a) f,
  ) {
    final $$GameSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.tarifaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RatesTable,
          Rate,
          $$RatesTableFilterComposer,
          $$RatesTableOrderingComposer,
          $$RatesTableAnnotationComposer,
          $$RatesTableCreateCompanionBuilder,
          $$RatesTableUpdateCompanionBuilder,
          (Rate, $$RatesTableReferences),
          Rate,
          PrefetchHooks Function({
            bool billiardTablesRefs,
            bool gameSessionsRefs,
          })
        > {
  $$RatesTableTableManager(_$AppDatabase db, $RatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> precioHora = const Value.absent(),
                Value<bool> activa = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => RatesCompanion(
                id: id,
                nombre: nombre,
                precioHora: precioHora,
                activa: activa,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                required int precioHora,
                Value<bool> activa = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => RatesCompanion.insert(
                id: id,
                nombre: nombre,
                precioHora: precioHora,
                activa: activa,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$RatesTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({billiardTablesRefs = false, gameSessionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (billiardTablesRefs) db.billiardTables,
                    if (gameSessionsRefs) db.gameSessions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (billiardTablesRefs)
                        await $_getPrefetchedData<
                          Rate,
                          $RatesTable,
                          BilliardTable
                        >(
                          currentTable: table,
                          referencedTable: $$RatesTableReferences
                              ._billiardTablesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RatesTableReferences(
                                db,
                                table,
                                p0,
                              ).billiardTablesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.tarifaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (gameSessionsRefs)
                        await $_getPrefetchedData<
                          Rate,
                          $RatesTable,
                          GameSession
                        >(
                          currentTable: table,
                          referencedTable: $$RatesTableReferences
                              ._gameSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RatesTableReferences(
                                db,
                                table,
                                p0,
                              ).gameSessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.tarifaId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RatesTable,
      Rate,
      $$RatesTableFilterComposer,
      $$RatesTableOrderingComposer,
      $$RatesTableAnnotationComposer,
      $$RatesTableCreateCompanionBuilder,
      $$RatesTableUpdateCompanionBuilder,
      (Rate, $$RatesTableReferences),
      Rate,
      PrefetchHooks Function({bool billiardTablesRefs, bool gameSessionsRefs})
    >;
typedef $$BilliardTablesTableCreateCompanionBuilder =
    BilliardTablesCompanion Function({
      Value<int> id,
      required int tarifaId,
      required String nombre,
      Value<String> estado,
      Value<bool> activa,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
    });
typedef $$BilliardTablesTableUpdateCompanionBuilder =
    BilliardTablesCompanion Function({
      Value<int> id,
      Value<int> tarifaId,
      Value<String> nombre,
      Value<String> estado,
      Value<bool> activa,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
    });

final class $$BilliardTablesTableReferences
    extends BaseReferences<_$AppDatabase, $BilliardTablesTable, BilliardTable> {
  $$BilliardTablesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RatesTable _tarifaIdTable(_$AppDatabase db) => db.rates.createAlias(
    $_aliasNameGenerator(db.billiardTables.tarifaId, db.rates.id),
  );

  $$RatesTableProcessedTableManager get tarifaId {
    final $_column = $_itemColumn<int>('tarifa_id')!;

    final manager = $$RatesTableTableManager(
      $_db,
      $_db.rates,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tarifaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$GameSessionsTable, List<GameSession>>
  _gameSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.gameSessions,
    aliasName: $_aliasNameGenerator(
      db.billiardTables.id,
      db.gameSessions.mesaId,
    ),
  );

  $$GameSessionsTableProcessedTableManager get gameSessionsRefs {
    final manager = $$GameSessionsTableTableManager(
      $_db,
      $_db.gameSessions,
    ).filter((f) => f.mesaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_gameSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TableChangesTable, List<TableChange>>
  _sourceTableChangesTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.tableChanges,
    aliasName: $_aliasNameGenerator(
      db.billiardTables.id,
      db.tableChanges.mesaOrigenId,
    ),
  );

  $$TableChangesTableProcessedTableManager get sourceTableChanges {
    final manager = $$TableChangesTableTableManager(
      $_db,
      $_db.tableChanges,
    ).filter((f) => f.mesaOrigenId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sourceTableChangesTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TableChangesTable, List<TableChange>>
  _targetTableChangesTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.tableChanges,
    aliasName: $_aliasNameGenerator(
      db.billiardTables.id,
      db.tableChanges.mesaDestinoId,
    ),
  );

  $$TableChangesTableProcessedTableManager get targetTableChanges {
    final manager = $$TableChangesTableTableManager(
      $_db,
      $_db.tableChanges,
    ).filter((f) => f.mesaDestinoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_targetTableChangesTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BilliardTablesTableFilterComposer
    extends Composer<_$AppDatabase, $BilliardTablesTable> {
  $$BilliardTablesTableFilterComposer({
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

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activa => $composableBuilder(
    column: $table.activa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$RatesTableFilterComposer get tarifaId {
    final $$RatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tarifaId,
      referencedTable: $db.rates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RatesTableFilterComposer(
            $db: $db,
            $table: $db.rates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> gameSessionsRefs(
    Expression<bool> Function($$GameSessionsTableFilterComposer f) f,
  ) {
    final $$GameSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.mesaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableFilterComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sourceTableChanges(
    Expression<bool> Function($$TableChangesTableFilterComposer f) f,
  ) {
    final $$TableChangesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tableChanges,
      getReferencedColumn: (t) => t.mesaOrigenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TableChangesTableFilterComposer(
            $db: $db,
            $table: $db.tableChanges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> targetTableChanges(
    Expression<bool> Function($$TableChangesTableFilterComposer f) f,
  ) {
    final $$TableChangesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tableChanges,
      getReferencedColumn: (t) => t.mesaDestinoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TableChangesTableFilterComposer(
            $db: $db,
            $table: $db.tableChanges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BilliardTablesTableOrderingComposer
    extends Composer<_$AppDatabase, $BilliardTablesTable> {
  $$BilliardTablesTableOrderingComposer({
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

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activa => $composableBuilder(
    column: $table.activa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$RatesTableOrderingComposer get tarifaId {
    final $$RatesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tarifaId,
      referencedTable: $db.rates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RatesTableOrderingComposer(
            $db: $db,
            $table: $db.rates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BilliardTablesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BilliardTablesTable> {
  $$BilliardTablesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<bool> get activa =>
      $composableBuilder(column: $table.activa, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  $$RatesTableAnnotationComposer get tarifaId {
    final $$RatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tarifaId,
      referencedTable: $db.rates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RatesTableAnnotationComposer(
            $db: $db,
            $table: $db.rates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> gameSessionsRefs<T extends Object>(
    Expression<T> Function($$GameSessionsTableAnnotationComposer a) f,
  ) {
    final $$GameSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.mesaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sourceTableChanges<T extends Object>(
    Expression<T> Function($$TableChangesTableAnnotationComposer a) f,
  ) {
    final $$TableChangesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tableChanges,
      getReferencedColumn: (t) => t.mesaOrigenId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TableChangesTableAnnotationComposer(
            $db: $db,
            $table: $db.tableChanges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> targetTableChanges<T extends Object>(
    Expression<T> Function($$TableChangesTableAnnotationComposer a) f,
  ) {
    final $$TableChangesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tableChanges,
      getReferencedColumn: (t) => t.mesaDestinoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TableChangesTableAnnotationComposer(
            $db: $db,
            $table: $db.tableChanges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BilliardTablesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BilliardTablesTable,
          BilliardTable,
          $$BilliardTablesTableFilterComposer,
          $$BilliardTablesTableOrderingComposer,
          $$BilliardTablesTableAnnotationComposer,
          $$BilliardTablesTableCreateCompanionBuilder,
          $$BilliardTablesTableUpdateCompanionBuilder,
          (BilliardTable, $$BilliardTablesTableReferences),
          BilliardTable,
          PrefetchHooks Function({
            bool tarifaId,
            bool gameSessionsRefs,
            bool sourceTableChanges,
            bool targetTableChanges,
          })
        > {
  $$BilliardTablesTableTableManager(
    _$AppDatabase db,
    $BilliardTablesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BilliardTablesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BilliardTablesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BilliardTablesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> tarifaId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<bool> activa = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => BilliardTablesCompanion(
                id: id,
                tarifaId: tarifaId,
                nombre: nombre,
                estado: estado,
                activa: activa,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int tarifaId,
                required String nombre,
                Value<String> estado = const Value.absent(),
                Value<bool> activa = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => BilliardTablesCompanion.insert(
                id: id,
                tarifaId: tarifaId,
                nombre: nombre,
                estado: estado,
                activa: activa,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$BilliardTablesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                tarifaId = false,
                gameSessionsRefs = false,
                sourceTableChanges = false,
                targetTableChanges = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (gameSessionsRefs) db.gameSessions,
                    if (sourceTableChanges) db.tableChanges,
                    if (targetTableChanges) db.tableChanges,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (tarifaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.tarifaId,
                                    referencedTable:
                                        $$BilliardTablesTableReferences
                                            ._tarifaIdTable(db),
                                    referencedColumn:
                                        $$BilliardTablesTableReferences
                                            ._tarifaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (gameSessionsRefs)
                        await $_getPrefetchedData<
                          BilliardTable,
                          $BilliardTablesTable,
                          GameSession
                        >(
                          currentTable: table,
                          referencedTable: $$BilliardTablesTableReferences
                              ._gameSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BilliardTablesTableReferences(
                                db,
                                table,
                                p0,
                              ).gameSessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.mesaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (sourceTableChanges)
                        await $_getPrefetchedData<
                          BilliardTable,
                          $BilliardTablesTable,
                          TableChange
                        >(
                          currentTable: table,
                          referencedTable: $$BilliardTablesTableReferences
                              ._sourceTableChangesTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BilliardTablesTableReferences(
                                db,
                                table,
                                p0,
                              ).sourceTableChanges,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.mesaOrigenId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (targetTableChanges)
                        await $_getPrefetchedData<
                          BilliardTable,
                          $BilliardTablesTable,
                          TableChange
                        >(
                          currentTable: table,
                          referencedTable: $$BilliardTablesTableReferences
                              ._targetTableChangesTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BilliardTablesTableReferences(
                                db,
                                table,
                                p0,
                              ).targetTableChanges,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.mesaDestinoId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$BilliardTablesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BilliardTablesTable,
      BilliardTable,
      $$BilliardTablesTableFilterComposer,
      $$BilliardTablesTableOrderingComposer,
      $$BilliardTablesTableAnnotationComposer,
      $$BilliardTablesTableCreateCompanionBuilder,
      $$BilliardTablesTableUpdateCompanionBuilder,
      (BilliardTable, $$BilliardTablesTableReferences),
      BilliardTable,
      PrefetchHooks Function({
        bool tarifaId,
        bool gameSessionsRefs,
        bool sourceTableChanges,
        bool targetTableChanges,
      })
    >;
typedef $$GameSessionsTableCreateCompanionBuilder =
    GameSessionsCompanion Function({
      Value<int> id,
      required int mesaId,
      required int tarifaId,
      required int precioHora,
      required int abiertaPorUsuarioId,
      Value<String> modalidad,
      Value<int?> minutosContratados,
      Value<String> estado,
      required DateTime iniciadaEn,
      Value<DateTime?> finalizadaEn,
      Value<String?> notas,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
    });
typedef $$GameSessionsTableUpdateCompanionBuilder =
    GameSessionsCompanion Function({
      Value<int> id,
      Value<int> mesaId,
      Value<int> tarifaId,
      Value<int> precioHora,
      Value<int> abiertaPorUsuarioId,
      Value<String> modalidad,
      Value<int?> minutosContratados,
      Value<String> estado,
      Value<DateTime> iniciadaEn,
      Value<DateTime?> finalizadaEn,
      Value<String?> notas,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
    });

final class $$GameSessionsTableReferences
    extends BaseReferences<_$AppDatabase, $GameSessionsTable, GameSession> {
  $$GameSessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BilliardTablesTable _mesaIdTable(_$AppDatabase db) =>
      db.billiardTables.createAlias(
        $_aliasNameGenerator(db.gameSessions.mesaId, db.billiardTables.id),
      );

  $$BilliardTablesTableProcessedTableManager get mesaId {
    final $_column = $_itemColumn<int>('mesa_id')!;

    final manager = $$BilliardTablesTableTableManager(
      $_db,
      $_db.billiardTables,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mesaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RatesTable _tarifaIdTable(_$AppDatabase db) => db.rates.createAlias(
    $_aliasNameGenerator(db.gameSessions.tarifaId, db.rates.id),
  );

  $$RatesTableProcessedTableManager get tarifaId {
    final $_column = $_itemColumn<int>('tarifa_id')!;

    final manager = $$RatesTableTableManager(
      $_db,
      $_db.rates,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tarifaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _abiertaPorUsuarioIdTable(_$AppDatabase db) =>
      db.users.createAlias(
        $_aliasNameGenerator(db.gameSessions.abiertaPorUsuarioId, db.users.id),
      );

  $$UsersTableProcessedTableManager get abiertaPorUsuarioId {
    final $_column = $_itemColumn<int>('abierta_por_usuario_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_abiertaPorUsuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SessionPausesTable, List<SessionPause>>
  _sessionPausesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sessionPauses,
    aliasName: $_aliasNameGenerator(
      db.gameSessions.id,
      db.sessionPauses.sesionJuegoId,
    ),
  );

  $$SessionPausesTableProcessedTableManager get sessionPausesRefs {
    final manager = $$SessionPausesTableTableManager(
      $_db,
      $_db.sessionPauses,
    ).filter((f) => f.sesionJuegoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionPausesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TableChangesTable, List<TableChange>>
  _tableChangesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.tableChanges,
    aliasName: $_aliasNameGenerator(
      db.gameSessions.id,
      db.tableChanges.sesionJuegoId,
    ),
  );

  $$TableChangesTableProcessedTableManager get tableChangesRefs {
    final manager = $$TableChangesTableTableManager(
      $_db,
      $_db.tableChanges,
    ).filter((f) => f.sesionJuegoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_tableChangesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AccountsTable, List<Account>> _accountsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.accounts,
    aliasName: $_aliasNameGenerator(
      db.gameSessions.id,
      db.accounts.sesionJuegoId,
    ),
  );

  $$AccountsTableProcessedTableManager get accountsRefs {
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.sesionJuegoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_accountsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GameSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $GameSessionsTable> {
  $$GameSessionsTableFilterComposer({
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

  ColumnFilters<int> get precioHora => $composableBuilder(
    column: $table.precioHora,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modalidad => $composableBuilder(
    column: $table.modalidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutosContratados => $composableBuilder(
    column: $table.minutosContratados,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get iniciadaEn => $composableBuilder(
    column: $table.iniciadaEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get finalizadaEn => $composableBuilder(
    column: $table.finalizadaEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notas => $composableBuilder(
    column: $table.notas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$BilliardTablesTableFilterComposer get mesaId {
    final $$BilliardTablesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mesaId,
      referencedTable: $db.billiardTables,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BilliardTablesTableFilterComposer(
            $db: $db,
            $table: $db.billiardTables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RatesTableFilterComposer get tarifaId {
    final $$RatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tarifaId,
      referencedTable: $db.rates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RatesTableFilterComposer(
            $db: $db,
            $table: $db.rates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get abiertaPorUsuarioId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.abiertaPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> sessionPausesRefs(
    Expression<bool> Function($$SessionPausesTableFilterComposer f) f,
  ) {
    final $$SessionPausesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionPauses,
      getReferencedColumn: (t) => t.sesionJuegoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionPausesTableFilterComposer(
            $db: $db,
            $table: $db.sessionPauses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tableChangesRefs(
    Expression<bool> Function($$TableChangesTableFilterComposer f) f,
  ) {
    final $$TableChangesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tableChanges,
      getReferencedColumn: (t) => t.sesionJuegoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TableChangesTableFilterComposer(
            $db: $db,
            $table: $db.tableChanges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> accountsRefs(
    Expression<bool> Function($$AccountsTableFilterComposer f) f,
  ) {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.sesionJuegoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GameSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $GameSessionsTable> {
  $$GameSessionsTableOrderingComposer({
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

  ColumnOrderings<int> get precioHora => $composableBuilder(
    column: $table.precioHora,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modalidad => $composableBuilder(
    column: $table.modalidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutosContratados => $composableBuilder(
    column: $table.minutosContratados,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get iniciadaEn => $composableBuilder(
    column: $table.iniciadaEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get finalizadaEn => $composableBuilder(
    column: $table.finalizadaEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notas => $composableBuilder(
    column: $table.notas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$BilliardTablesTableOrderingComposer get mesaId {
    final $$BilliardTablesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mesaId,
      referencedTable: $db.billiardTables,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BilliardTablesTableOrderingComposer(
            $db: $db,
            $table: $db.billiardTables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RatesTableOrderingComposer get tarifaId {
    final $$RatesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tarifaId,
      referencedTable: $db.rates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RatesTableOrderingComposer(
            $db: $db,
            $table: $db.rates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get abiertaPorUsuarioId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.abiertaPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GameSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GameSessionsTable> {
  $$GameSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get precioHora => $composableBuilder(
    column: $table.precioHora,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modalidad =>
      $composableBuilder(column: $table.modalidad, builder: (column) => column);

  GeneratedColumn<int> get minutosContratados => $composableBuilder(
    column: $table.minutosContratados,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<DateTime> get iniciadaEn => $composableBuilder(
    column: $table.iniciadaEn,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get finalizadaEn => $composableBuilder(
    column: $table.finalizadaEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notas =>
      $composableBuilder(column: $table.notas, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  $$BilliardTablesTableAnnotationComposer get mesaId {
    final $$BilliardTablesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mesaId,
      referencedTable: $db.billiardTables,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BilliardTablesTableAnnotationComposer(
            $db: $db,
            $table: $db.billiardTables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RatesTableAnnotationComposer get tarifaId {
    final $$RatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tarifaId,
      referencedTable: $db.rates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RatesTableAnnotationComposer(
            $db: $db,
            $table: $db.rates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get abiertaPorUsuarioId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.abiertaPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> sessionPausesRefs<T extends Object>(
    Expression<T> Function($$SessionPausesTableAnnotationComposer a) f,
  ) {
    final $$SessionPausesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionPauses,
      getReferencedColumn: (t) => t.sesionJuegoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionPausesTableAnnotationComposer(
            $db: $db,
            $table: $db.sessionPauses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tableChangesRefs<T extends Object>(
    Expression<T> Function($$TableChangesTableAnnotationComposer a) f,
  ) {
    final $$TableChangesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tableChanges,
      getReferencedColumn: (t) => t.sesionJuegoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TableChangesTableAnnotationComposer(
            $db: $db,
            $table: $db.tableChanges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> accountsRefs<T extends Object>(
    Expression<T> Function($$AccountsTableAnnotationComposer a) f,
  ) {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.sesionJuegoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GameSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GameSessionsTable,
          GameSession,
          $$GameSessionsTableFilterComposer,
          $$GameSessionsTableOrderingComposer,
          $$GameSessionsTableAnnotationComposer,
          $$GameSessionsTableCreateCompanionBuilder,
          $$GameSessionsTableUpdateCompanionBuilder,
          (GameSession, $$GameSessionsTableReferences),
          GameSession,
          PrefetchHooks Function({
            bool mesaId,
            bool tarifaId,
            bool abiertaPorUsuarioId,
            bool sessionPausesRefs,
            bool tableChangesRefs,
            bool accountsRefs,
          })
        > {
  $$GameSessionsTableTableManager(_$AppDatabase db, $GameSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GameSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GameSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GameSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> mesaId = const Value.absent(),
                Value<int> tarifaId = const Value.absent(),
                Value<int> precioHora = const Value.absent(),
                Value<int> abiertaPorUsuarioId = const Value.absent(),
                Value<String> modalidad = const Value.absent(),
                Value<int?> minutosContratados = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<DateTime> iniciadaEn = const Value.absent(),
                Value<DateTime?> finalizadaEn = const Value.absent(),
                Value<String?> notas = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => GameSessionsCompanion(
                id: id,
                mesaId: mesaId,
                tarifaId: tarifaId,
                precioHora: precioHora,
                abiertaPorUsuarioId: abiertaPorUsuarioId,
                modalidad: modalidad,
                minutosContratados: minutosContratados,
                estado: estado,
                iniciadaEn: iniciadaEn,
                finalizadaEn: finalizadaEn,
                notas: notas,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int mesaId,
                required int tarifaId,
                required int precioHora,
                required int abiertaPorUsuarioId,
                Value<String> modalidad = const Value.absent(),
                Value<int?> minutosContratados = const Value.absent(),
                Value<String> estado = const Value.absent(),
                required DateTime iniciadaEn,
                Value<DateTime?> finalizadaEn = const Value.absent(),
                Value<String?> notas = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => GameSessionsCompanion.insert(
                id: id,
                mesaId: mesaId,
                tarifaId: tarifaId,
                precioHora: precioHora,
                abiertaPorUsuarioId: abiertaPorUsuarioId,
                modalidad: modalidad,
                minutosContratados: minutosContratados,
                estado: estado,
                iniciadaEn: iniciadaEn,
                finalizadaEn: finalizadaEn,
                notas: notas,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$GameSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                mesaId = false,
                tarifaId = false,
                abiertaPorUsuarioId = false,
                sessionPausesRefs = false,
                tableChangesRefs = false,
                accountsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sessionPausesRefs) db.sessionPauses,
                    if (tableChangesRefs) db.tableChanges,
                    if (accountsRefs) db.accounts,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (mesaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.mesaId,
                                    referencedTable:
                                        $$GameSessionsTableReferences
                                            ._mesaIdTable(db),
                                    referencedColumn:
                                        $$GameSessionsTableReferences
                                            ._mesaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (tarifaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.tarifaId,
                                    referencedTable:
                                        $$GameSessionsTableReferences
                                            ._tarifaIdTable(db),
                                    referencedColumn:
                                        $$GameSessionsTableReferences
                                            ._tarifaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (abiertaPorUsuarioId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.abiertaPorUsuarioId,
                                    referencedTable:
                                        $$GameSessionsTableReferences
                                            ._abiertaPorUsuarioIdTable(db),
                                    referencedColumn:
                                        $$GameSessionsTableReferences
                                            ._abiertaPorUsuarioIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sessionPausesRefs)
                        await $_getPrefetchedData<
                          GameSession,
                          $GameSessionsTable,
                          SessionPause
                        >(
                          currentTable: table,
                          referencedTable: $$GameSessionsTableReferences
                              ._sessionPausesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GameSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionPausesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sesionJuegoId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (tableChangesRefs)
                        await $_getPrefetchedData<
                          GameSession,
                          $GameSessionsTable,
                          TableChange
                        >(
                          currentTable: table,
                          referencedTable: $$GameSessionsTableReferences
                              ._tableChangesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GameSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).tableChangesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sesionJuegoId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (accountsRefs)
                        await $_getPrefetchedData<
                          GameSession,
                          $GameSessionsTable,
                          Account
                        >(
                          currentTable: table,
                          referencedTable: $$GameSessionsTableReferences
                              ._accountsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GameSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).accountsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sesionJuegoId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$GameSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GameSessionsTable,
      GameSession,
      $$GameSessionsTableFilterComposer,
      $$GameSessionsTableOrderingComposer,
      $$GameSessionsTableAnnotationComposer,
      $$GameSessionsTableCreateCompanionBuilder,
      $$GameSessionsTableUpdateCompanionBuilder,
      (GameSession, $$GameSessionsTableReferences),
      GameSession,
      PrefetchHooks Function({
        bool mesaId,
        bool tarifaId,
        bool abiertaPorUsuarioId,
        bool sessionPausesRefs,
        bool tableChangesRefs,
        bool accountsRefs,
      })
    >;
typedef $$SessionPausesTableCreateCompanionBuilder =
    SessionPausesCompanion Function({
      Value<int> id,
      required int sesionJuegoId,
      required DateTime pausadaEn,
      Value<DateTime?> reanudadaEn,
    });
typedef $$SessionPausesTableUpdateCompanionBuilder =
    SessionPausesCompanion Function({
      Value<int> id,
      Value<int> sesionJuegoId,
      Value<DateTime> pausadaEn,
      Value<DateTime?> reanudadaEn,
    });

final class $$SessionPausesTableReferences
    extends BaseReferences<_$AppDatabase, $SessionPausesTable, SessionPause> {
  $$SessionPausesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $GameSessionsTable _sesionJuegoIdTable(_$AppDatabase db) =>
      db.gameSessions.createAlias(
        $_aliasNameGenerator(
          db.sessionPauses.sesionJuegoId,
          db.gameSessions.id,
        ),
      );

  $$GameSessionsTableProcessedTableManager get sesionJuegoId {
    final $_column = $_itemColumn<int>('sesion_juego_id')!;

    final manager = $$GameSessionsTableTableManager(
      $_db,
      $_db.gameSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sesionJuegoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SessionPausesTableFilterComposer
    extends Composer<_$AppDatabase, $SessionPausesTable> {
  $$SessionPausesTableFilterComposer({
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

  ColumnFilters<DateTime> get pausadaEn => $composableBuilder(
    column: $table.pausadaEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reanudadaEn => $composableBuilder(
    column: $table.reanudadaEn,
    builder: (column) => ColumnFilters(column),
  );

  $$GameSessionsTableFilterComposer get sesionJuegoId {
    final $$GameSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sesionJuegoId,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableFilterComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionPausesTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionPausesTable> {
  $$SessionPausesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get pausadaEn => $composableBuilder(
    column: $table.pausadaEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reanudadaEn => $composableBuilder(
    column: $table.reanudadaEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$GameSessionsTableOrderingComposer get sesionJuegoId {
    final $$GameSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sesionJuegoId,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionPausesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionPausesTable> {
  $$SessionPausesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get pausadaEn =>
      $composableBuilder(column: $table.pausadaEn, builder: (column) => column);

  GeneratedColumn<DateTime> get reanudadaEn => $composableBuilder(
    column: $table.reanudadaEn,
    builder: (column) => column,
  );

  $$GameSessionsTableAnnotationComposer get sesionJuegoId {
    final $$GameSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sesionJuegoId,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionPausesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionPausesTable,
          SessionPause,
          $$SessionPausesTableFilterComposer,
          $$SessionPausesTableOrderingComposer,
          $$SessionPausesTableAnnotationComposer,
          $$SessionPausesTableCreateCompanionBuilder,
          $$SessionPausesTableUpdateCompanionBuilder,
          (SessionPause, $$SessionPausesTableReferences),
          SessionPause,
          PrefetchHooks Function({bool sesionJuegoId})
        > {
  $$SessionPausesTableTableManager(_$AppDatabase db, $SessionPausesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionPausesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionPausesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionPausesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sesionJuegoId = const Value.absent(),
                Value<DateTime> pausadaEn = const Value.absent(),
                Value<DateTime?> reanudadaEn = const Value.absent(),
              }) => SessionPausesCompanion(
                id: id,
                sesionJuegoId: sesionJuegoId,
                pausadaEn: pausadaEn,
                reanudadaEn: reanudadaEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sesionJuegoId,
                required DateTime pausadaEn,
                Value<DateTime?> reanudadaEn = const Value.absent(),
              }) => SessionPausesCompanion.insert(
                id: id,
                sesionJuegoId: sesionJuegoId,
                pausadaEn: pausadaEn,
                reanudadaEn: reanudadaEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SessionPausesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sesionJuegoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sesionJuegoId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sesionJuegoId,
                                referencedTable: $$SessionPausesTableReferences
                                    ._sesionJuegoIdTable(db),
                                referencedColumn: $$SessionPausesTableReferences
                                    ._sesionJuegoIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SessionPausesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionPausesTable,
      SessionPause,
      $$SessionPausesTableFilterComposer,
      $$SessionPausesTableOrderingComposer,
      $$SessionPausesTableAnnotationComposer,
      $$SessionPausesTableCreateCompanionBuilder,
      $$SessionPausesTableUpdateCompanionBuilder,
      (SessionPause, $$SessionPausesTableReferences),
      SessionPause,
      PrefetchHooks Function({bool sesionJuegoId})
    >;
typedef $$TableChangesTableCreateCompanionBuilder =
    TableChangesCompanion Function({
      Value<int> id,
      required int sesionJuegoId,
      required int mesaOrigenId,
      required int mesaDestinoId,
      required DateTime cambiadaEn,
      required int minutosJugados,
      required int precioHora,
      required int monto,
    });
typedef $$TableChangesTableUpdateCompanionBuilder =
    TableChangesCompanion Function({
      Value<int> id,
      Value<int> sesionJuegoId,
      Value<int> mesaOrigenId,
      Value<int> mesaDestinoId,
      Value<DateTime> cambiadaEn,
      Value<int> minutosJugados,
      Value<int> precioHora,
      Value<int> monto,
    });

final class $$TableChangesTableReferences
    extends BaseReferences<_$AppDatabase, $TableChangesTable, TableChange> {
  $$TableChangesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $GameSessionsTable _sesionJuegoIdTable(_$AppDatabase db) =>
      db.gameSessions.createAlias(
        $_aliasNameGenerator(db.tableChanges.sesionJuegoId, db.gameSessions.id),
      );

  $$GameSessionsTableProcessedTableManager get sesionJuegoId {
    final $_column = $_itemColumn<int>('sesion_juego_id')!;

    final manager = $$GameSessionsTableTableManager(
      $_db,
      $_db.gameSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sesionJuegoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BilliardTablesTable _mesaOrigenIdTable(_$AppDatabase db) =>
      db.billiardTables.createAlias(
        $_aliasNameGenerator(
          db.tableChanges.mesaOrigenId,
          db.billiardTables.id,
        ),
      );

  $$BilliardTablesTableProcessedTableManager get mesaOrigenId {
    final $_column = $_itemColumn<int>('mesa_origen_id')!;

    final manager = $$BilliardTablesTableTableManager(
      $_db,
      $_db.billiardTables,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mesaOrigenIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BilliardTablesTable _mesaDestinoIdTable(_$AppDatabase db) =>
      db.billiardTables.createAlias(
        $_aliasNameGenerator(
          db.tableChanges.mesaDestinoId,
          db.billiardTables.id,
        ),
      );

  $$BilliardTablesTableProcessedTableManager get mesaDestinoId {
    final $_column = $_itemColumn<int>('mesa_destino_id')!;

    final manager = $$BilliardTablesTableTableManager(
      $_db,
      $_db.billiardTables,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mesaDestinoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TableChangesTableFilterComposer
    extends Composer<_$AppDatabase, $TableChangesTable> {
  $$TableChangesTableFilterComposer({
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

  ColumnFilters<DateTime> get cambiadaEn => $composableBuilder(
    column: $table.cambiadaEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutosJugados => $composableBuilder(
    column: $table.minutosJugados,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get precioHora => $composableBuilder(
    column: $table.precioHora,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnFilters(column),
  );

  $$GameSessionsTableFilterComposer get sesionJuegoId {
    final $$GameSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sesionJuegoId,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableFilterComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BilliardTablesTableFilterComposer get mesaOrigenId {
    final $$BilliardTablesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mesaOrigenId,
      referencedTable: $db.billiardTables,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BilliardTablesTableFilterComposer(
            $db: $db,
            $table: $db.billiardTables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BilliardTablesTableFilterComposer get mesaDestinoId {
    final $$BilliardTablesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mesaDestinoId,
      referencedTable: $db.billiardTables,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BilliardTablesTableFilterComposer(
            $db: $db,
            $table: $db.billiardTables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TableChangesTableOrderingComposer
    extends Composer<_$AppDatabase, $TableChangesTable> {
  $$TableChangesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get cambiadaEn => $composableBuilder(
    column: $table.cambiadaEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutosJugados => $composableBuilder(
    column: $table.minutosJugados,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get precioHora => $composableBuilder(
    column: $table.precioHora,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnOrderings(column),
  );

  $$GameSessionsTableOrderingComposer get sesionJuegoId {
    final $$GameSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sesionJuegoId,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BilliardTablesTableOrderingComposer get mesaOrigenId {
    final $$BilliardTablesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mesaOrigenId,
      referencedTable: $db.billiardTables,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BilliardTablesTableOrderingComposer(
            $db: $db,
            $table: $db.billiardTables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BilliardTablesTableOrderingComposer get mesaDestinoId {
    final $$BilliardTablesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mesaDestinoId,
      referencedTable: $db.billiardTables,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BilliardTablesTableOrderingComposer(
            $db: $db,
            $table: $db.billiardTables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TableChangesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TableChangesTable> {
  $$TableChangesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get cambiadaEn => $composableBuilder(
    column: $table.cambiadaEn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minutosJugados => $composableBuilder(
    column: $table.minutosJugados,
    builder: (column) => column,
  );

  GeneratedColumn<int> get precioHora => $composableBuilder(
    column: $table.precioHora,
    builder: (column) => column,
  );

  GeneratedColumn<int> get monto =>
      $composableBuilder(column: $table.monto, builder: (column) => column);

  $$GameSessionsTableAnnotationComposer get sesionJuegoId {
    final $$GameSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sesionJuegoId,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BilliardTablesTableAnnotationComposer get mesaOrigenId {
    final $$BilliardTablesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mesaOrigenId,
      referencedTable: $db.billiardTables,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BilliardTablesTableAnnotationComposer(
            $db: $db,
            $table: $db.billiardTables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BilliardTablesTableAnnotationComposer get mesaDestinoId {
    final $$BilliardTablesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mesaDestinoId,
      referencedTable: $db.billiardTables,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BilliardTablesTableAnnotationComposer(
            $db: $db,
            $table: $db.billiardTables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TableChangesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TableChangesTable,
          TableChange,
          $$TableChangesTableFilterComposer,
          $$TableChangesTableOrderingComposer,
          $$TableChangesTableAnnotationComposer,
          $$TableChangesTableCreateCompanionBuilder,
          $$TableChangesTableUpdateCompanionBuilder,
          (TableChange, $$TableChangesTableReferences),
          TableChange,
          PrefetchHooks Function({
            bool sesionJuegoId,
            bool mesaOrigenId,
            bool mesaDestinoId,
          })
        > {
  $$TableChangesTableTableManager(_$AppDatabase db, $TableChangesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TableChangesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TableChangesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TableChangesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sesionJuegoId = const Value.absent(),
                Value<int> mesaOrigenId = const Value.absent(),
                Value<int> mesaDestinoId = const Value.absent(),
                Value<DateTime> cambiadaEn = const Value.absent(),
                Value<int> minutosJugados = const Value.absent(),
                Value<int> precioHora = const Value.absent(),
                Value<int> monto = const Value.absent(),
              }) => TableChangesCompanion(
                id: id,
                sesionJuegoId: sesionJuegoId,
                mesaOrigenId: mesaOrigenId,
                mesaDestinoId: mesaDestinoId,
                cambiadaEn: cambiadaEn,
                minutosJugados: minutosJugados,
                precioHora: precioHora,
                monto: monto,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sesionJuegoId,
                required int mesaOrigenId,
                required int mesaDestinoId,
                required DateTime cambiadaEn,
                required int minutosJugados,
                required int precioHora,
                required int monto,
              }) => TableChangesCompanion.insert(
                id: id,
                sesionJuegoId: sesionJuegoId,
                mesaOrigenId: mesaOrigenId,
                mesaDestinoId: mesaDestinoId,
                cambiadaEn: cambiadaEn,
                minutosJugados: minutosJugados,
                precioHora: precioHora,
                monto: monto,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TableChangesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sesionJuegoId = false,
                mesaOrigenId = false,
                mesaDestinoId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (sesionJuegoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sesionJuegoId,
                                    referencedTable:
                                        $$TableChangesTableReferences
                                            ._sesionJuegoIdTable(db),
                                    referencedColumn:
                                        $$TableChangesTableReferences
                                            ._sesionJuegoIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (mesaOrigenId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.mesaOrigenId,
                                    referencedTable:
                                        $$TableChangesTableReferences
                                            ._mesaOrigenIdTable(db),
                                    referencedColumn:
                                        $$TableChangesTableReferences
                                            ._mesaOrigenIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (mesaDestinoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.mesaDestinoId,
                                    referencedTable:
                                        $$TableChangesTableReferences
                                            ._mesaDestinoIdTable(db),
                                    referencedColumn:
                                        $$TableChangesTableReferences
                                            ._mesaDestinoIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$TableChangesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TableChangesTable,
      TableChange,
      $$TableChangesTableFilterComposer,
      $$TableChangesTableOrderingComposer,
      $$TableChangesTableAnnotationComposer,
      $$TableChangesTableCreateCompanionBuilder,
      $$TableChangesTableUpdateCompanionBuilder,
      (TableChange, $$TableChangesTableReferences),
      TableChange,
      PrefetchHooks Function({
        bool sesionJuegoId,
        bool mesaOrigenId,
        bool mesaDestinoId,
      })
    >;
typedef $$CashShiftsTableCreateCompanionBuilder =
    CashShiftsCompanion Function({
      Value<int> id,
      required int abiertoPorUsuarioId,
      Value<String?> responsableNombre,
      Value<String> estado,
      Value<int> montoApertura,
      Value<int?> montoCierre,
      Value<DateTime> abiertoEn,
      Value<DateTime?> cerradoEn,
    });
typedef $$CashShiftsTableUpdateCompanionBuilder =
    CashShiftsCompanion Function({
      Value<int> id,
      Value<int> abiertoPorUsuarioId,
      Value<String?> responsableNombre,
      Value<String> estado,
      Value<int> montoApertura,
      Value<int?> montoCierre,
      Value<DateTime> abiertoEn,
      Value<DateTime?> cerradoEn,
    });

final class $$CashShiftsTableReferences
    extends BaseReferences<_$AppDatabase, $CashShiftsTable, CashShift> {
  $$CashShiftsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _abiertoPorUsuarioIdTable(_$AppDatabase db) =>
      db.users.createAlias(
        $_aliasNameGenerator(db.cashShifts.abiertoPorUsuarioId, db.users.id),
      );

  $$UsersTableProcessedTableManager get abiertoPorUsuarioId {
    final $_column = $_itemColumn<int>('abierto_por_usuario_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_abiertoPorUsuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AccountsTable, List<Account>> _accountsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.accounts,
    aliasName: $_aliasNameGenerator(db.cashShifts.id, db.accounts.turnoCajaId),
  );

  $$AccountsTableProcessedTableManager get accountsRefs {
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.turnoCajaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_accountsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SalesTable, List<Sale>> _salesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sales,
    aliasName: $_aliasNameGenerator(db.cashShifts.id, db.sales.turnoCajaId),
  );

  $$SalesTableProcessedTableManager get salesRefs {
    final manager = $$SalesTableTableManager(
      $_db,
      $_db.sales,
    ).filter((f) => f.turnoCajaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_salesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PaymentsTable, List<Payment>> _paymentsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.payments,
    aliasName: $_aliasNameGenerator(db.cashShifts.id, db.payments.turnoCajaId),
  );

  $$PaymentsTableProcessedTableManager get paymentsRefs {
    final manager = $$PaymentsTableTableManager(
      $_db,
      $_db.payments,
    ).filter((f) => f.turnoCajaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CashMovementsTable, List<CashMovement>>
  _cashMovementsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.cashMovements,
    aliasName: $_aliasNameGenerator(
      db.cashShifts.id,
      db.cashMovements.turnoCajaId,
    ),
  );

  $$CashMovementsTableProcessedTableManager get cashMovementsRefs {
    final manager = $$CashMovementsTableTableManager(
      $_db,
      $_db.cashMovements,
    ).filter((f) => f.turnoCajaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_cashMovementsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CashShiftsTableFilterComposer
    extends Composer<_$AppDatabase, $CashShiftsTable> {
  $$CashShiftsTableFilterComposer({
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

  ColumnFilters<String> get responsableNombre => $composableBuilder(
    column: $table.responsableNombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get montoApertura => $composableBuilder(
    column: $table.montoApertura,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get montoCierre => $composableBuilder(
    column: $table.montoCierre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get abiertoEn => $composableBuilder(
    column: $table.abiertoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get cerradoEn => $composableBuilder(
    column: $table.cerradoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get abiertoPorUsuarioId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.abiertoPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> accountsRefs(
    Expression<bool> Function($$AccountsTableFilterComposer f) f,
  ) {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.turnoCajaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> salesRefs(
    Expression<bool> Function($$SalesTableFilterComposer f) f,
  ) {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.turnoCajaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> paymentsRefs(
    Expression<bool> Function($$PaymentsTableFilterComposer f) f,
  ) {
    final $$PaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.turnoCajaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableFilterComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> cashMovementsRefs(
    Expression<bool> Function($$CashMovementsTableFilterComposer f) f,
  ) {
    final $$CashMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashMovements,
      getReferencedColumn: (t) => t.turnoCajaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashMovementsTableFilterComposer(
            $db: $db,
            $table: $db.cashMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CashShiftsTableOrderingComposer
    extends Composer<_$AppDatabase, $CashShiftsTable> {
  $$CashShiftsTableOrderingComposer({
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

  ColumnOrderings<String> get responsableNombre => $composableBuilder(
    column: $table.responsableNombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get montoApertura => $composableBuilder(
    column: $table.montoApertura,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get montoCierre => $composableBuilder(
    column: $table.montoCierre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get abiertoEn => $composableBuilder(
    column: $table.abiertoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get cerradoEn => $composableBuilder(
    column: $table.cerradoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get abiertoPorUsuarioId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.abiertoPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CashShiftsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CashShiftsTable> {
  $$CashShiftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get responsableNombre => $composableBuilder(
    column: $table.responsableNombre,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<int> get montoApertura => $composableBuilder(
    column: $table.montoApertura,
    builder: (column) => column,
  );

  GeneratedColumn<int> get montoCierre => $composableBuilder(
    column: $table.montoCierre,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get abiertoEn =>
      $composableBuilder(column: $table.abiertoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get cerradoEn =>
      $composableBuilder(column: $table.cerradoEn, builder: (column) => column);

  $$UsersTableAnnotationComposer get abiertoPorUsuarioId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.abiertoPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> accountsRefs<T extends Object>(
    Expression<T> Function($$AccountsTableAnnotationComposer a) f,
  ) {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.turnoCajaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> salesRefs<T extends Object>(
    Expression<T> Function($$SalesTableAnnotationComposer a) f,
  ) {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.turnoCajaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> paymentsRefs<T extends Object>(
    Expression<T> Function($$PaymentsTableAnnotationComposer a) f,
  ) {
    final $$PaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.turnoCajaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> cashMovementsRefs<T extends Object>(
    Expression<T> Function($$CashMovementsTableAnnotationComposer a) f,
  ) {
    final $$CashMovementsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashMovements,
      getReferencedColumn: (t) => t.turnoCajaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashMovementsTableAnnotationComposer(
            $db: $db,
            $table: $db.cashMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CashShiftsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CashShiftsTable,
          CashShift,
          $$CashShiftsTableFilterComposer,
          $$CashShiftsTableOrderingComposer,
          $$CashShiftsTableAnnotationComposer,
          $$CashShiftsTableCreateCompanionBuilder,
          $$CashShiftsTableUpdateCompanionBuilder,
          (CashShift, $$CashShiftsTableReferences),
          CashShift,
          PrefetchHooks Function({
            bool abiertoPorUsuarioId,
            bool accountsRefs,
            bool salesRefs,
            bool paymentsRefs,
            bool cashMovementsRefs,
          })
        > {
  $$CashShiftsTableTableManager(_$AppDatabase db, $CashShiftsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CashShiftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CashShiftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CashShiftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> abiertoPorUsuarioId = const Value.absent(),
                Value<String?> responsableNombre = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int> montoApertura = const Value.absent(),
                Value<int?> montoCierre = const Value.absent(),
                Value<DateTime> abiertoEn = const Value.absent(),
                Value<DateTime?> cerradoEn = const Value.absent(),
              }) => CashShiftsCompanion(
                id: id,
                abiertoPorUsuarioId: abiertoPorUsuarioId,
                responsableNombre: responsableNombre,
                estado: estado,
                montoApertura: montoApertura,
                montoCierre: montoCierre,
                abiertoEn: abiertoEn,
                cerradoEn: cerradoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int abiertoPorUsuarioId,
                Value<String?> responsableNombre = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int> montoApertura = const Value.absent(),
                Value<int?> montoCierre = const Value.absent(),
                Value<DateTime> abiertoEn = const Value.absent(),
                Value<DateTime?> cerradoEn = const Value.absent(),
              }) => CashShiftsCompanion.insert(
                id: id,
                abiertoPorUsuarioId: abiertoPorUsuarioId,
                responsableNombre: responsableNombre,
                estado: estado,
                montoApertura: montoApertura,
                montoCierre: montoCierre,
                abiertoEn: abiertoEn,
                cerradoEn: cerradoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CashShiftsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                abiertoPorUsuarioId = false,
                accountsRefs = false,
                salesRefs = false,
                paymentsRefs = false,
                cashMovementsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (accountsRefs) db.accounts,
                    if (salesRefs) db.sales,
                    if (paymentsRefs) db.payments,
                    if (cashMovementsRefs) db.cashMovements,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (abiertoPorUsuarioId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.abiertoPorUsuarioId,
                                    referencedTable: $$CashShiftsTableReferences
                                        ._abiertoPorUsuarioIdTable(db),
                                    referencedColumn:
                                        $$CashShiftsTableReferences
                                            ._abiertoPorUsuarioIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (accountsRefs)
                        await $_getPrefetchedData<
                          CashShift,
                          $CashShiftsTable,
                          Account
                        >(
                          currentTable: table,
                          referencedTable: $$CashShiftsTableReferences
                              ._accountsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CashShiftsTableReferences(
                                db,
                                table,
                                p0,
                              ).accountsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.turnoCajaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (salesRefs)
                        await $_getPrefetchedData<
                          CashShift,
                          $CashShiftsTable,
                          Sale
                        >(
                          currentTable: table,
                          referencedTable: $$CashShiftsTableReferences
                              ._salesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CashShiftsTableReferences(
                                db,
                                table,
                                p0,
                              ).salesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.turnoCajaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (paymentsRefs)
                        await $_getPrefetchedData<
                          CashShift,
                          $CashShiftsTable,
                          Payment
                        >(
                          currentTable: table,
                          referencedTable: $$CashShiftsTableReferences
                              ._paymentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CashShiftsTableReferences(
                                db,
                                table,
                                p0,
                              ).paymentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.turnoCajaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (cashMovementsRefs)
                        await $_getPrefetchedData<
                          CashShift,
                          $CashShiftsTable,
                          CashMovement
                        >(
                          currentTable: table,
                          referencedTable: $$CashShiftsTableReferences
                              ._cashMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CashShiftsTableReferences(
                                db,
                                table,
                                p0,
                              ).cashMovementsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.turnoCajaId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CashShiftsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CashShiftsTable,
      CashShift,
      $$CashShiftsTableFilterComposer,
      $$CashShiftsTableOrderingComposer,
      $$CashShiftsTableAnnotationComposer,
      $$CashShiftsTableCreateCompanionBuilder,
      $$CashShiftsTableUpdateCompanionBuilder,
      (CashShift, $$CashShiftsTableReferences),
      CashShift,
      PrefetchHooks Function({
        bool abiertoPorUsuarioId,
        bool accountsRefs,
        bool salesRefs,
        bool paymentsRefs,
        bool cashMovementsRefs,
      })
    >;
typedef $$AccountsTableCreateCompanionBuilder =
    AccountsCompanion Function({
      Value<int> id,
      required int sesionJuegoId,
      Value<int?> turnoCajaId,
      required int montoTiempo,
      Value<int> montoDescuento,
      required int montoTotal,
      Value<String> estado,
      Value<int?> anuladaPorUsuarioId,
      Value<String?> motivoAnulacion,
      Value<DateTime?> anuladaEn,
      Value<DateTime> creadoEn,
    });
typedef $$AccountsTableUpdateCompanionBuilder =
    AccountsCompanion Function({
      Value<int> id,
      Value<int> sesionJuegoId,
      Value<int?> turnoCajaId,
      Value<int> montoTiempo,
      Value<int> montoDescuento,
      Value<int> montoTotal,
      Value<String> estado,
      Value<int?> anuladaPorUsuarioId,
      Value<String?> motivoAnulacion,
      Value<DateTime?> anuladaEn,
      Value<DateTime> creadoEn,
    });

final class $$AccountsTableReferences
    extends BaseReferences<_$AppDatabase, $AccountsTable, Account> {
  $$AccountsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $GameSessionsTable _sesionJuegoIdTable(_$AppDatabase db) =>
      db.gameSessions.createAlias(
        $_aliasNameGenerator(db.accounts.sesionJuegoId, db.gameSessions.id),
      );

  $$GameSessionsTableProcessedTableManager get sesionJuegoId {
    final $_column = $_itemColumn<int>('sesion_juego_id')!;

    final manager = $$GameSessionsTableTableManager(
      $_db,
      $_db.gameSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sesionJuegoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CashShiftsTable _turnoCajaIdTable(_$AppDatabase db) =>
      db.cashShifts.createAlias(
        $_aliasNameGenerator(db.accounts.turnoCajaId, db.cashShifts.id),
      );

  $$CashShiftsTableProcessedTableManager? get turnoCajaId {
    final $_column = $_itemColumn<int>('turno_caja_id');
    if ($_column == null) return null;
    final manager = $$CashShiftsTableTableManager(
      $_db,
      $_db.cashShifts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_turnoCajaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _anuladaPorUsuarioIdTable(_$AppDatabase db) =>
      db.users.createAlias(
        $_aliasNameGenerator(db.accounts.anuladaPorUsuarioId, db.users.id),
      );

  $$UsersTableProcessedTableManager? get anuladaPorUsuarioId {
    final $_column = $_itemColumn<int>('anulada_por_usuario_id');
    if ($_column == null) return null;
    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_anuladaPorUsuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AccountDiscountsTable, List<AccountDiscount>>
  _accountDiscountsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.accountDiscounts,
    aliasName: $_aliasNameGenerator(
      db.accounts.id,
      db.accountDiscounts.cuentaId,
    ),
  );

  $$AccountDiscountsTableProcessedTableManager get accountDiscountsRefs {
    final manager = $$AccountDiscountsTableTableManager(
      $_db,
      $_db.accountDiscounts,
    ).filter((f) => f.cuentaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _accountDiscountsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PaymentsTable, List<Payment>> _paymentsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.payments,
    aliasName: $_aliasNameGenerator(db.accounts.id, db.payments.cuentaId),
  );

  $$PaymentsTableProcessedTableManager get paymentsRefs {
    final manager = $$PaymentsTableTableManager(
      $_db,
      $_db.payments,
    ).filter((f) => f.cuentaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CashMovementsTable, List<CashMovement>>
  _cashMovementsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.cashMovements,
    aliasName: $_aliasNameGenerator(db.accounts.id, db.cashMovements.cuentaId),
  );

  $$CashMovementsTableProcessedTableManager get cashMovementsRefs {
    final manager = $$CashMovementsTableTableManager(
      $_db,
      $_db.cashMovements,
    ).filter((f) => f.cuentaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_cashMovementsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AccountsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableFilterComposer({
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

  ColumnFilters<int> get montoTiempo => $composableBuilder(
    column: $table.montoTiempo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get montoDescuento => $composableBuilder(
    column: $table.montoDescuento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get montoTotal => $composableBuilder(
    column: $table.montoTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivoAnulacion => $composableBuilder(
    column: $table.motivoAnulacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get anuladaEn => $composableBuilder(
    column: $table.anuladaEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$GameSessionsTableFilterComposer get sesionJuegoId {
    final $$GameSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sesionJuegoId,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableFilterComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CashShiftsTableFilterComposer get turnoCajaId {
    final $$CashShiftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoCajaId,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableFilterComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get anuladaPorUsuarioId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anuladaPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> accountDiscountsRefs(
    Expression<bool> Function($$AccountDiscountsTableFilterComposer f) f,
  ) {
    final $$AccountDiscountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accountDiscounts,
      getReferencedColumn: (t) => t.cuentaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountDiscountsTableFilterComposer(
            $db: $db,
            $table: $db.accountDiscounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> paymentsRefs(
    Expression<bool> Function($$PaymentsTableFilterComposer f) f,
  ) {
    final $$PaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.cuentaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableFilterComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> cashMovementsRefs(
    Expression<bool> Function($$CashMovementsTableFilterComposer f) f,
  ) {
    final $$CashMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashMovements,
      getReferencedColumn: (t) => t.cuentaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashMovementsTableFilterComposer(
            $db: $db,
            $table: $db.cashMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableOrderingComposer({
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

  ColumnOrderings<int> get montoTiempo => $composableBuilder(
    column: $table.montoTiempo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get montoDescuento => $composableBuilder(
    column: $table.montoDescuento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get montoTotal => $composableBuilder(
    column: $table.montoTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivoAnulacion => $composableBuilder(
    column: $table.motivoAnulacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get anuladaEn => $composableBuilder(
    column: $table.anuladaEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$GameSessionsTableOrderingComposer get sesionJuegoId {
    final $$GameSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sesionJuegoId,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CashShiftsTableOrderingComposer get turnoCajaId {
    final $$CashShiftsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoCajaId,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableOrderingComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get anuladaPorUsuarioId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anuladaPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get montoTiempo => $composableBuilder(
    column: $table.montoTiempo,
    builder: (column) => column,
  );

  GeneratedColumn<int> get montoDescuento => $composableBuilder(
    column: $table.montoDescuento,
    builder: (column) => column,
  );

  GeneratedColumn<int> get montoTotal => $composableBuilder(
    column: $table.montoTotal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get motivoAnulacion => $composableBuilder(
    column: $table.motivoAnulacion,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get anuladaEn =>
      $composableBuilder(column: $table.anuladaEn, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  $$GameSessionsTableAnnotationComposer get sesionJuegoId {
    final $$GameSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sesionJuegoId,
      referencedTable: $db.gameSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.gameSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CashShiftsTableAnnotationComposer get turnoCajaId {
    final $$CashShiftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoCajaId,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableAnnotationComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get anuladaPorUsuarioId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anuladaPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> accountDiscountsRefs<T extends Object>(
    Expression<T> Function($$AccountDiscountsTableAnnotationComposer a) f,
  ) {
    final $$AccountDiscountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.accountDiscounts,
      getReferencedColumn: (t) => t.cuentaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountDiscountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accountDiscounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> paymentsRefs<T extends Object>(
    Expression<T> Function($$PaymentsTableAnnotationComposer a) f,
  ) {
    final $$PaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.cuentaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> cashMovementsRefs<T extends Object>(
    Expression<T> Function($$CashMovementsTableAnnotationComposer a) f,
  ) {
    final $$CashMovementsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashMovements,
      getReferencedColumn: (t) => t.cuentaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashMovementsTableAnnotationComposer(
            $db: $db,
            $table: $db.cashMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountsTable,
          Account,
          $$AccountsTableFilterComposer,
          $$AccountsTableOrderingComposer,
          $$AccountsTableAnnotationComposer,
          $$AccountsTableCreateCompanionBuilder,
          $$AccountsTableUpdateCompanionBuilder,
          (Account, $$AccountsTableReferences),
          Account,
          PrefetchHooks Function({
            bool sesionJuegoId,
            bool turnoCajaId,
            bool anuladaPorUsuarioId,
            bool accountDiscountsRefs,
            bool paymentsRefs,
            bool cashMovementsRefs,
          })
        > {
  $$AccountsTableTableManager(_$AppDatabase db, $AccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sesionJuegoId = const Value.absent(),
                Value<int?> turnoCajaId = const Value.absent(),
                Value<int> montoTiempo = const Value.absent(),
                Value<int> montoDescuento = const Value.absent(),
                Value<int> montoTotal = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int?> anuladaPorUsuarioId = const Value.absent(),
                Value<String?> motivoAnulacion = const Value.absent(),
                Value<DateTime?> anuladaEn = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
              }) => AccountsCompanion(
                id: id,
                sesionJuegoId: sesionJuegoId,
                turnoCajaId: turnoCajaId,
                montoTiempo: montoTiempo,
                montoDescuento: montoDescuento,
                montoTotal: montoTotal,
                estado: estado,
                anuladaPorUsuarioId: anuladaPorUsuarioId,
                motivoAnulacion: motivoAnulacion,
                anuladaEn: anuladaEn,
                creadoEn: creadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sesionJuegoId,
                Value<int?> turnoCajaId = const Value.absent(),
                required int montoTiempo,
                Value<int> montoDescuento = const Value.absent(),
                required int montoTotal,
                Value<String> estado = const Value.absent(),
                Value<int?> anuladaPorUsuarioId = const Value.absent(),
                Value<String?> motivoAnulacion = const Value.absent(),
                Value<DateTime?> anuladaEn = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
              }) => AccountsCompanion.insert(
                id: id,
                sesionJuegoId: sesionJuegoId,
                turnoCajaId: turnoCajaId,
                montoTiempo: montoTiempo,
                montoDescuento: montoDescuento,
                montoTotal: montoTotal,
                estado: estado,
                anuladaPorUsuarioId: anuladaPorUsuarioId,
                motivoAnulacion: motivoAnulacion,
                anuladaEn: anuladaEn,
                creadoEn: creadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AccountsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sesionJuegoId = false,
                turnoCajaId = false,
                anuladaPorUsuarioId = false,
                accountDiscountsRefs = false,
                paymentsRefs = false,
                cashMovementsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (accountDiscountsRefs) db.accountDiscounts,
                    if (paymentsRefs) db.payments,
                    if (cashMovementsRefs) db.cashMovements,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (sesionJuegoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sesionJuegoId,
                                    referencedTable: $$AccountsTableReferences
                                        ._sesionJuegoIdTable(db),
                                    referencedColumn: $$AccountsTableReferences
                                        ._sesionJuegoIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (turnoCajaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.turnoCajaId,
                                    referencedTable: $$AccountsTableReferences
                                        ._turnoCajaIdTable(db),
                                    referencedColumn: $$AccountsTableReferences
                                        ._turnoCajaIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (anuladaPorUsuarioId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.anuladaPorUsuarioId,
                                    referencedTable: $$AccountsTableReferences
                                        ._anuladaPorUsuarioIdTable(db),
                                    referencedColumn: $$AccountsTableReferences
                                        ._anuladaPorUsuarioIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (accountDiscountsRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          AccountDiscount
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._accountDiscountsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).accountDiscountsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.cuentaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (paymentsRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          Payment
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._paymentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).paymentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.cuentaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (cashMovementsRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          CashMovement
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._cashMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).cashMovementsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.cuentaId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountsTable,
      Account,
      $$AccountsTableFilterComposer,
      $$AccountsTableOrderingComposer,
      $$AccountsTableAnnotationComposer,
      $$AccountsTableCreateCompanionBuilder,
      $$AccountsTableUpdateCompanionBuilder,
      (Account, $$AccountsTableReferences),
      Account,
      PrefetchHooks Function({
        bool sesionJuegoId,
        bool turnoCajaId,
        bool anuladaPorUsuarioId,
        bool accountDiscountsRefs,
        bool paymentsRefs,
        bool cashMovementsRefs,
      })
    >;
typedef $$AccountDiscountsTableCreateCompanionBuilder =
    AccountDiscountsCompanion Function({
      Value<int> id,
      required int cuentaId,
      required String tipo,
      required int monto,
      Value<int?> horasDescontadas,
      Value<int?> precioHora,
      Value<String?> motivo,
      required int creadoPorUsuarioId,
      Value<DateTime> creadoEn,
    });
typedef $$AccountDiscountsTableUpdateCompanionBuilder =
    AccountDiscountsCompanion Function({
      Value<int> id,
      Value<int> cuentaId,
      Value<String> tipo,
      Value<int> monto,
      Value<int?> horasDescontadas,
      Value<int?> precioHora,
      Value<String?> motivo,
      Value<int> creadoPorUsuarioId,
      Value<DateTime> creadoEn,
    });

final class $$AccountDiscountsTableReferences
    extends
        BaseReferences<_$AppDatabase, $AccountDiscountsTable, AccountDiscount> {
  $$AccountDiscountsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountsTable _cuentaIdTable(_$AppDatabase db) =>
      db.accounts.createAlias(
        $_aliasNameGenerator(db.accountDiscounts.cuentaId, db.accounts.id),
      );

  $$AccountsTableProcessedTableManager get cuentaId {
    final $_column = $_itemColumn<int>('cuenta_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cuentaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _creadoPorUsuarioIdTable(_$AppDatabase db) =>
      db.users.createAlias(
        $_aliasNameGenerator(
          db.accountDiscounts.creadoPorUsuarioId,
          db.users.id,
        ),
      );

  $$UsersTableProcessedTableManager get creadoPorUsuarioId {
    final $_column = $_itemColumn<int>('creado_por_usuario_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_creadoPorUsuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AccountDiscountsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountDiscountsTable> {
  $$AccountDiscountsTableFilterComposer({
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

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get horasDescontadas => $composableBuilder(
    column: $table.horasDescontadas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get precioHora => $composableBuilder(
    column: $table.precioHora,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get cuentaId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get creadoPorUsuarioId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.creadoPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountDiscountsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountDiscountsTable> {
  $$AccountDiscountsTableOrderingComposer({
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

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get horasDescontadas => $composableBuilder(
    column: $table.horasDescontadas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get precioHora => $composableBuilder(
    column: $table.precioHora,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get cuentaId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get creadoPorUsuarioId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.creadoPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountDiscountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountDiscountsTable> {
  $$AccountDiscountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<int> get monto =>
      $composableBuilder(column: $table.monto, builder: (column) => column);

  GeneratedColumn<int> get horasDescontadas => $composableBuilder(
    column: $table.horasDescontadas,
    builder: (column) => column,
  );

  GeneratedColumn<int> get precioHora => $composableBuilder(
    column: $table.precioHora,
    builder: (column) => column,
  );

  GeneratedColumn<String> get motivo =>
      $composableBuilder(column: $table.motivo, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  $$AccountsTableAnnotationComposer get cuentaId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get creadoPorUsuarioId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.creadoPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AccountDiscountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountDiscountsTable,
          AccountDiscount,
          $$AccountDiscountsTableFilterComposer,
          $$AccountDiscountsTableOrderingComposer,
          $$AccountDiscountsTableAnnotationComposer,
          $$AccountDiscountsTableCreateCompanionBuilder,
          $$AccountDiscountsTableUpdateCompanionBuilder,
          (AccountDiscount, $$AccountDiscountsTableReferences),
          AccountDiscount,
          PrefetchHooks Function({bool cuentaId, bool creadoPorUsuarioId})
        > {
  $$AccountDiscountsTableTableManager(
    _$AppDatabase db,
    $AccountDiscountsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountDiscountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountDiscountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountDiscountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> cuentaId = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<int> monto = const Value.absent(),
                Value<int?> horasDescontadas = const Value.absent(),
                Value<int?> precioHora = const Value.absent(),
                Value<String?> motivo = const Value.absent(),
                Value<int> creadoPorUsuarioId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
              }) => AccountDiscountsCompanion(
                id: id,
                cuentaId: cuentaId,
                tipo: tipo,
                monto: monto,
                horasDescontadas: horasDescontadas,
                precioHora: precioHora,
                motivo: motivo,
                creadoPorUsuarioId: creadoPorUsuarioId,
                creadoEn: creadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int cuentaId,
                required String tipo,
                required int monto,
                Value<int?> horasDescontadas = const Value.absent(),
                Value<int?> precioHora = const Value.absent(),
                Value<String?> motivo = const Value.absent(),
                required int creadoPorUsuarioId,
                Value<DateTime> creadoEn = const Value.absent(),
              }) => AccountDiscountsCompanion.insert(
                id: id,
                cuentaId: cuentaId,
                tipo: tipo,
                monto: monto,
                horasDescontadas: horasDescontadas,
                precioHora: precioHora,
                motivo: motivo,
                creadoPorUsuarioId: creadoPorUsuarioId,
                creadoEn: creadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AccountDiscountsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({cuentaId = false, creadoPorUsuarioId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (cuentaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.cuentaId,
                                    referencedTable:
                                        $$AccountDiscountsTableReferences
                                            ._cuentaIdTable(db),
                                    referencedColumn:
                                        $$AccountDiscountsTableReferences
                                            ._cuentaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (creadoPorUsuarioId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.creadoPorUsuarioId,
                                    referencedTable:
                                        $$AccountDiscountsTableReferences
                                            ._creadoPorUsuarioIdTable(db),
                                    referencedColumn:
                                        $$AccountDiscountsTableReferences
                                            ._creadoPorUsuarioIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$AccountDiscountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountDiscountsTable,
      AccountDiscount,
      $$AccountDiscountsTableFilterComposer,
      $$AccountDiscountsTableOrderingComposer,
      $$AccountDiscountsTableAnnotationComposer,
      $$AccountDiscountsTableCreateCompanionBuilder,
      $$AccountDiscountsTableUpdateCompanionBuilder,
      (AccountDiscount, $$AccountDiscountsTableReferences),
      AccountDiscount,
      PrefetchHooks Function({bool cuentaId, bool creadoPorUsuarioId})
    >;
typedef $$SalesTableCreateCompanionBuilder =
    SalesCompanion Function({
      Value<int> id,
      Value<int?> turnoCajaId,
      required int montoTotal,
      Value<String> estado,
      Value<String?> notas,
      Value<int?> anuladaPorUsuarioId,
      Value<String?> motivoAnulacion,
      Value<DateTime?> anuladaEn,
      required int creadoPorUsuarioId,
      Value<DateTime> creadoEn,
    });
typedef $$SalesTableUpdateCompanionBuilder =
    SalesCompanion Function({
      Value<int> id,
      Value<int?> turnoCajaId,
      Value<int> montoTotal,
      Value<String> estado,
      Value<String?> notas,
      Value<int?> anuladaPorUsuarioId,
      Value<String?> motivoAnulacion,
      Value<DateTime?> anuladaEn,
      Value<int> creadoPorUsuarioId,
      Value<DateTime> creadoEn,
    });

final class $$SalesTableReferences
    extends BaseReferences<_$AppDatabase, $SalesTable, Sale> {
  $$SalesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CashShiftsTable _turnoCajaIdTable(_$AppDatabase db) =>
      db.cashShifts.createAlias(
        $_aliasNameGenerator(db.sales.turnoCajaId, db.cashShifts.id),
      );

  $$CashShiftsTableProcessedTableManager? get turnoCajaId {
    final $_column = $_itemColumn<int>('turno_caja_id');
    if ($_column == null) return null;
    final manager = $$CashShiftsTableTableManager(
      $_db,
      $_db.cashShifts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_turnoCajaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _anuladaPorUsuarioIdTable(_$AppDatabase db) =>
      db.users.createAlias(
        $_aliasNameGenerator(db.sales.anuladaPorUsuarioId, db.users.id),
      );

  $$UsersTableProcessedTableManager? get anuladaPorUsuarioId {
    final $_column = $_itemColumn<int>('anulada_por_usuario_id');
    if ($_column == null) return null;
    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_anuladaPorUsuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _creadoPorUsuarioIdTable(_$AppDatabase db) =>
      db.users.createAlias(
        $_aliasNameGenerator(db.sales.creadoPorUsuarioId, db.users.id),
      );

  $$UsersTableProcessedTableManager get creadoPorUsuarioId {
    final $_column = $_itemColumn<int>('creado_por_usuario_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_creadoPorUsuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SaleItemsTable, List<SaleItem>>
  _saleItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleItems,
    aliasName: $_aliasNameGenerator(db.sales.id, db.saleItems.ventaId),
  );

  $$SaleItemsTableProcessedTableManager get saleItemsRefs {
    final manager = $$SaleItemsTableTableManager(
      $_db,
      $_db.saleItems,
    ).filter((f) => f.ventaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_saleItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PaymentsTable, List<Payment>> _paymentsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.payments,
    aliasName: $_aliasNameGenerator(db.sales.id, db.payments.ventaId),
  );

  $$PaymentsTableProcessedTableManager get paymentsRefs {
    final manager = $$PaymentsTableTableManager(
      $_db,
      $_db.payments,
    ).filter((f) => f.ventaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CashMovementsTable, List<CashMovement>>
  _cashMovementsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.cashMovements,
    aliasName: $_aliasNameGenerator(db.sales.id, db.cashMovements.ventaId),
  );

  $$CashMovementsTableProcessedTableManager get cashMovementsRefs {
    final manager = $$CashMovementsTableTableManager(
      $_db,
      $_db.cashMovements,
    ).filter((f) => f.ventaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_cashMovementsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SalesTableFilterComposer extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableFilterComposer({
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

  ColumnFilters<int> get montoTotal => $composableBuilder(
    column: $table.montoTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notas => $composableBuilder(
    column: $table.notas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivoAnulacion => $composableBuilder(
    column: $table.motivoAnulacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get anuladaEn => $composableBuilder(
    column: $table.anuladaEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$CashShiftsTableFilterComposer get turnoCajaId {
    final $$CashShiftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoCajaId,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableFilterComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get anuladaPorUsuarioId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anuladaPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get creadoPorUsuarioId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.creadoPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> saleItemsRefs(
    Expression<bool> Function($$SaleItemsTableFilterComposer f) f,
  ) {
    final $$SaleItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.ventaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableFilterComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> paymentsRefs(
    Expression<bool> Function($$PaymentsTableFilterComposer f) f,
  ) {
    final $$PaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.ventaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableFilterComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> cashMovementsRefs(
    Expression<bool> Function($$CashMovementsTableFilterComposer f) f,
  ) {
    final $$CashMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashMovements,
      getReferencedColumn: (t) => t.ventaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashMovementsTableFilterComposer(
            $db: $db,
            $table: $db.cashMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SalesTableOrderingComposer
    extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableOrderingComposer({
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

  ColumnOrderings<int> get montoTotal => $composableBuilder(
    column: $table.montoTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notas => $composableBuilder(
    column: $table.notas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivoAnulacion => $composableBuilder(
    column: $table.motivoAnulacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get anuladaEn => $composableBuilder(
    column: $table.anuladaEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$CashShiftsTableOrderingComposer get turnoCajaId {
    final $$CashShiftsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoCajaId,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableOrderingComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get anuladaPorUsuarioId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anuladaPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get creadoPorUsuarioId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.creadoPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get montoTotal => $composableBuilder(
    column: $table.montoTotal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get notas =>
      $composableBuilder(column: $table.notas, builder: (column) => column);

  GeneratedColumn<String> get motivoAnulacion => $composableBuilder(
    column: $table.motivoAnulacion,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get anuladaEn =>
      $composableBuilder(column: $table.anuladaEn, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  $$CashShiftsTableAnnotationComposer get turnoCajaId {
    final $$CashShiftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoCajaId,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableAnnotationComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get anuladaPorUsuarioId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anuladaPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get creadoPorUsuarioId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.creadoPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> saleItemsRefs<T extends Object>(
    Expression<T> Function($$SaleItemsTableAnnotationComposer a) f,
  ) {
    final $$SaleItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.ventaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> paymentsRefs<T extends Object>(
    Expression<T> Function($$PaymentsTableAnnotationComposer a) f,
  ) {
    final $$PaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.ventaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> cashMovementsRefs<T extends Object>(
    Expression<T> Function($$CashMovementsTableAnnotationComposer a) f,
  ) {
    final $$CashMovementsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cashMovements,
      getReferencedColumn: (t) => t.ventaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashMovementsTableAnnotationComposer(
            $db: $db,
            $table: $db.cashMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SalesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalesTable,
          Sale,
          $$SalesTableFilterComposer,
          $$SalesTableOrderingComposer,
          $$SalesTableAnnotationComposer,
          $$SalesTableCreateCompanionBuilder,
          $$SalesTableUpdateCompanionBuilder,
          (Sale, $$SalesTableReferences),
          Sale,
          PrefetchHooks Function({
            bool turnoCajaId,
            bool anuladaPorUsuarioId,
            bool creadoPorUsuarioId,
            bool saleItemsRefs,
            bool paymentsRefs,
            bool cashMovementsRefs,
          })
        > {
  $$SalesTableTableManager(_$AppDatabase db, $SalesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> turnoCajaId = const Value.absent(),
                Value<int> montoTotal = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<String?> notas = const Value.absent(),
                Value<int?> anuladaPorUsuarioId = const Value.absent(),
                Value<String?> motivoAnulacion = const Value.absent(),
                Value<DateTime?> anuladaEn = const Value.absent(),
                Value<int> creadoPorUsuarioId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
              }) => SalesCompanion(
                id: id,
                turnoCajaId: turnoCajaId,
                montoTotal: montoTotal,
                estado: estado,
                notas: notas,
                anuladaPorUsuarioId: anuladaPorUsuarioId,
                motivoAnulacion: motivoAnulacion,
                anuladaEn: anuladaEn,
                creadoPorUsuarioId: creadoPorUsuarioId,
                creadoEn: creadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> turnoCajaId = const Value.absent(),
                required int montoTotal,
                Value<String> estado = const Value.absent(),
                Value<String?> notas = const Value.absent(),
                Value<int?> anuladaPorUsuarioId = const Value.absent(),
                Value<String?> motivoAnulacion = const Value.absent(),
                Value<DateTime?> anuladaEn = const Value.absent(),
                required int creadoPorUsuarioId,
                Value<DateTime> creadoEn = const Value.absent(),
              }) => SalesCompanion.insert(
                id: id,
                turnoCajaId: turnoCajaId,
                montoTotal: montoTotal,
                estado: estado,
                notas: notas,
                anuladaPorUsuarioId: anuladaPorUsuarioId,
                motivoAnulacion: motivoAnulacion,
                anuladaEn: anuladaEn,
                creadoPorUsuarioId: creadoPorUsuarioId,
                creadoEn: creadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$SalesTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                turnoCajaId = false,
                anuladaPorUsuarioId = false,
                creadoPorUsuarioId = false,
                saleItemsRefs = false,
                paymentsRefs = false,
                cashMovementsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (saleItemsRefs) db.saleItems,
                    if (paymentsRefs) db.payments,
                    if (cashMovementsRefs) db.cashMovements,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (turnoCajaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.turnoCajaId,
                                    referencedTable: $$SalesTableReferences
                                        ._turnoCajaIdTable(db),
                                    referencedColumn: $$SalesTableReferences
                                        ._turnoCajaIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (anuladaPorUsuarioId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.anuladaPorUsuarioId,
                                    referencedTable: $$SalesTableReferences
                                        ._anuladaPorUsuarioIdTable(db),
                                    referencedColumn: $$SalesTableReferences
                                        ._anuladaPorUsuarioIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (creadoPorUsuarioId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.creadoPorUsuarioId,
                                    referencedTable: $$SalesTableReferences
                                        ._creadoPorUsuarioIdTable(db),
                                    referencedColumn: $$SalesTableReferences
                                        ._creadoPorUsuarioIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (saleItemsRefs)
                        await $_getPrefetchedData<Sale, $SalesTable, SaleItem>(
                          currentTable: table,
                          referencedTable: $$SalesTableReferences
                              ._saleItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SalesTableReferences(
                                db,
                                table,
                                p0,
                              ).saleItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.ventaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (paymentsRefs)
                        await $_getPrefetchedData<Sale, $SalesTable, Payment>(
                          currentTable: table,
                          referencedTable: $$SalesTableReferences
                              ._paymentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SalesTableReferences(
                                db,
                                table,
                                p0,
                              ).paymentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.ventaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (cashMovementsRefs)
                        await $_getPrefetchedData<
                          Sale,
                          $SalesTable,
                          CashMovement
                        >(
                          currentTable: table,
                          referencedTable: $$SalesTableReferences
                              ._cashMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SalesTableReferences(
                                db,
                                table,
                                p0,
                              ).cashMovementsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.ventaId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SalesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalesTable,
      Sale,
      $$SalesTableFilterComposer,
      $$SalesTableOrderingComposer,
      $$SalesTableAnnotationComposer,
      $$SalesTableCreateCompanionBuilder,
      $$SalesTableUpdateCompanionBuilder,
      (Sale, $$SalesTableReferences),
      Sale,
      PrefetchHooks Function({
        bool turnoCajaId,
        bool anuladaPorUsuarioId,
        bool creadoPorUsuarioId,
        bool saleItemsRefs,
        bool paymentsRefs,
        bool cashMovementsRefs,
      })
    >;
typedef $$SaleItemsTableCreateCompanionBuilder =
    SaleItemsCompanion Function({
      Value<int> id,
      required int ventaId,
      required int productoId,
      required String nombreProducto,
      required int cantidad,
      required int precioUnitario,
      required int subtotal,
    });
typedef $$SaleItemsTableUpdateCompanionBuilder =
    SaleItemsCompanion Function({
      Value<int> id,
      Value<int> ventaId,
      Value<int> productoId,
      Value<String> nombreProducto,
      Value<int> cantidad,
      Value<int> precioUnitario,
      Value<int> subtotal,
    });

final class $$SaleItemsTableReferences
    extends BaseReferences<_$AppDatabase, $SaleItemsTable, SaleItem> {
  $$SaleItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SalesTable _ventaIdTable(_$AppDatabase db) => db.sales.createAlias(
    $_aliasNameGenerator(db.saleItems.ventaId, db.sales.id),
  );

  $$SalesTableProcessedTableManager get ventaId {
    final $_column = $_itemColumn<int>('venta_id')!;

    final manager = $$SalesTableTableManager(
      $_db,
      $_db.sales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ventaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProductsTable _productoIdTable(_$AppDatabase db) =>
      db.products.createAlias(
        $_aliasNameGenerator(db.saleItems.productoId, db.products.id),
      );

  $$ProductsTableProcessedTableManager get productoId {
    final $_column = $_itemColumn<int>('producto_id')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$InventoryMovementsTable, List<InventoryMovement>>
  _inventoryMovementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inventoryMovements,
        aliasName: $_aliasNameGenerator(
          db.saleItems.id,
          db.inventoryMovements.detalleVentaId,
        ),
      );

  $$InventoryMovementsTableProcessedTableManager get inventoryMovementsRefs {
    final manager = $$InventoryMovementsTableTableManager(
      $_db,
      $_db.inventoryMovements,
    ).filter((f) => f.detalleVentaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inventoryMovementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SaleItemsTableFilterComposer
    extends Composer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableFilterComposer({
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

  ColumnFilters<String> get nombreProducto => $composableBuilder(
    column: $table.nombreProducto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get precioUnitario => $composableBuilder(
    column: $table.precioUnitario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnFilters(column),
  );

  $$SalesTableFilterComposer get ventaId {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableFilterComposer get productoId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productoId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> inventoryMovementsRefs(
    Expression<bool> Function($$InventoryMovementsTableFilterComposer f) f,
  ) {
    final $$InventoryMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inventoryMovements,
      getReferencedColumn: (t) => t.detalleVentaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryMovementsTableFilterComposer(
            $db: $db,
            $table: $db.inventoryMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SaleItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableOrderingComposer({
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

  ColumnOrderings<String> get nombreProducto => $composableBuilder(
    column: $table.nombreProducto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get precioUnitario => $composableBuilder(
    column: $table.precioUnitario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnOrderings(column),
  );

  $$SalesTableOrderingComposer get ventaId {
    final $$SalesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableOrderingComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableOrderingComposer get productoId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productoId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SaleItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombreProducto => $composableBuilder(
    column: $table.nombreProducto,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cantidad =>
      $composableBuilder(column: $table.cantidad, builder: (column) => column);

  GeneratedColumn<int> get precioUnitario => $composableBuilder(
    column: $table.precioUnitario,
    builder: (column) => column,
  );

  GeneratedColumn<int> get subtotal =>
      $composableBuilder(column: $table.subtotal, builder: (column) => column);

  $$SalesTableAnnotationComposer get ventaId {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableAnnotationComposer get productoId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productoId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> inventoryMovementsRefs<T extends Object>(
    Expression<T> Function($$InventoryMovementsTableAnnotationComposer a) f,
  ) {
    final $$InventoryMovementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inventoryMovements,
          getReferencedColumn: (t) => t.detalleVentaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InventoryMovementsTableAnnotationComposer(
                $db: $db,
                $table: $db.inventoryMovements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SaleItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SaleItemsTable,
          SaleItem,
          $$SaleItemsTableFilterComposer,
          $$SaleItemsTableOrderingComposer,
          $$SaleItemsTableAnnotationComposer,
          $$SaleItemsTableCreateCompanionBuilder,
          $$SaleItemsTableUpdateCompanionBuilder,
          (SaleItem, $$SaleItemsTableReferences),
          SaleItem,
          PrefetchHooks Function({
            bool ventaId,
            bool productoId,
            bool inventoryMovementsRefs,
          })
        > {
  $$SaleItemsTableTableManager(_$AppDatabase db, $SaleItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SaleItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SaleItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SaleItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> ventaId = const Value.absent(),
                Value<int> productoId = const Value.absent(),
                Value<String> nombreProducto = const Value.absent(),
                Value<int> cantidad = const Value.absent(),
                Value<int> precioUnitario = const Value.absent(),
                Value<int> subtotal = const Value.absent(),
              }) => SaleItemsCompanion(
                id: id,
                ventaId: ventaId,
                productoId: productoId,
                nombreProducto: nombreProducto,
                cantidad: cantidad,
                precioUnitario: precioUnitario,
                subtotal: subtotal,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int ventaId,
                required int productoId,
                required String nombreProducto,
                required int cantidad,
                required int precioUnitario,
                required int subtotal,
              }) => SaleItemsCompanion.insert(
                id: id,
                ventaId: ventaId,
                productoId: productoId,
                nombreProducto: nombreProducto,
                cantidad: cantidad,
                precioUnitario: precioUnitario,
                subtotal: subtotal,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SaleItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                ventaId = false,
                productoId = false,
                inventoryMovementsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (inventoryMovementsRefs) db.inventoryMovements,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (ventaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.ventaId,
                                    referencedTable: $$SaleItemsTableReferences
                                        ._ventaIdTable(db),
                                    referencedColumn: $$SaleItemsTableReferences
                                        ._ventaIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (productoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.productoId,
                                    referencedTable: $$SaleItemsTableReferences
                                        ._productoIdTable(db),
                                    referencedColumn: $$SaleItemsTableReferences
                                        ._productoIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (inventoryMovementsRefs)
                        await $_getPrefetchedData<
                          SaleItem,
                          $SaleItemsTable,
                          InventoryMovement
                        >(
                          currentTable: table,
                          referencedTable: $$SaleItemsTableReferences
                              ._inventoryMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SaleItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).inventoryMovementsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.detalleVentaId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SaleItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SaleItemsTable,
      SaleItem,
      $$SaleItemsTableFilterComposer,
      $$SaleItemsTableOrderingComposer,
      $$SaleItemsTableAnnotationComposer,
      $$SaleItemsTableCreateCompanionBuilder,
      $$SaleItemsTableUpdateCompanionBuilder,
      (SaleItem, $$SaleItemsTableReferences),
      SaleItem,
      PrefetchHooks Function({
        bool ventaId,
        bool productoId,
        bool inventoryMovementsRefs,
      })
    >;
typedef $$PaymentsTableCreateCompanionBuilder =
    PaymentsCompanion Function({
      Value<int> id,
      required int turnoCajaId,
      Value<int?> cuentaId,
      Value<int?> ventaId,
      required String metodo,
      required int monto,
      Value<String?> referencia,
      required DateTime pagadoEn,
      required int creadoPorUsuarioId,
    });
typedef $$PaymentsTableUpdateCompanionBuilder =
    PaymentsCompanion Function({
      Value<int> id,
      Value<int> turnoCajaId,
      Value<int?> cuentaId,
      Value<int?> ventaId,
      Value<String> metodo,
      Value<int> monto,
      Value<String?> referencia,
      Value<DateTime> pagadoEn,
      Value<int> creadoPorUsuarioId,
    });

final class $$PaymentsTableReferences
    extends BaseReferences<_$AppDatabase, $PaymentsTable, Payment> {
  $$PaymentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CashShiftsTable _turnoCajaIdTable(_$AppDatabase db) =>
      db.cashShifts.createAlias(
        $_aliasNameGenerator(db.payments.turnoCajaId, db.cashShifts.id),
      );

  $$CashShiftsTableProcessedTableManager get turnoCajaId {
    final $_column = $_itemColumn<int>('turno_caja_id')!;

    final manager = $$CashShiftsTableTableManager(
      $_db,
      $_db.cashShifts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_turnoCajaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AccountsTable _cuentaIdTable(_$AppDatabase db) => db.accounts
      .createAlias($_aliasNameGenerator(db.payments.cuentaId, db.accounts.id));

  $$AccountsTableProcessedTableManager? get cuentaId {
    final $_column = $_itemColumn<int>('cuenta_id');
    if ($_column == null) return null;
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cuentaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SalesTable _ventaIdTable(_$AppDatabase db) => db.sales.createAlias(
    $_aliasNameGenerator(db.payments.ventaId, db.sales.id),
  );

  $$SalesTableProcessedTableManager? get ventaId {
    final $_column = $_itemColumn<int>('venta_id');
    if ($_column == null) return null;
    final manager = $$SalesTableTableManager(
      $_db,
      $_db.sales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ventaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _creadoPorUsuarioIdTable(_$AppDatabase db) =>
      db.users.createAlias(
        $_aliasNameGenerator(db.payments.creadoPorUsuarioId, db.users.id),
      );

  $$UsersTableProcessedTableManager get creadoPorUsuarioId {
    final $_column = $_itemColumn<int>('creado_por_usuario_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_creadoPorUsuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableFilterComposer({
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

  ColumnFilters<String> get metodo => $composableBuilder(
    column: $table.metodo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referencia => $composableBuilder(
    column: $table.referencia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pagadoEn => $composableBuilder(
    column: $table.pagadoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$CashShiftsTableFilterComposer get turnoCajaId {
    final $$CashShiftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoCajaId,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableFilterComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableFilterComposer get cuentaId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalesTableFilterComposer get ventaId {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get creadoPorUsuarioId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.creadoPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableOrderingComposer({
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

  ColumnOrderings<String> get metodo => $composableBuilder(
    column: $table.metodo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referencia => $composableBuilder(
    column: $table.referencia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pagadoEn => $composableBuilder(
    column: $table.pagadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$CashShiftsTableOrderingComposer get turnoCajaId {
    final $$CashShiftsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoCajaId,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableOrderingComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableOrderingComposer get cuentaId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalesTableOrderingComposer get ventaId {
    final $$SalesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableOrderingComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get creadoPorUsuarioId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.creadoPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get metodo =>
      $composableBuilder(column: $table.metodo, builder: (column) => column);

  GeneratedColumn<int> get monto =>
      $composableBuilder(column: $table.monto, builder: (column) => column);

  GeneratedColumn<String> get referencia => $composableBuilder(
    column: $table.referencia,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get pagadoEn =>
      $composableBuilder(column: $table.pagadoEn, builder: (column) => column);

  $$CashShiftsTableAnnotationComposer get turnoCajaId {
    final $$CashShiftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoCajaId,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableAnnotationComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableAnnotationComposer get cuentaId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalesTableAnnotationComposer get ventaId {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get creadoPorUsuarioId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.creadoPorUsuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentsTable,
          Payment,
          $$PaymentsTableFilterComposer,
          $$PaymentsTableOrderingComposer,
          $$PaymentsTableAnnotationComposer,
          $$PaymentsTableCreateCompanionBuilder,
          $$PaymentsTableUpdateCompanionBuilder,
          (Payment, $$PaymentsTableReferences),
          Payment,
          PrefetchHooks Function({
            bool turnoCajaId,
            bool cuentaId,
            bool ventaId,
            bool creadoPorUsuarioId,
          })
        > {
  $$PaymentsTableTableManager(_$AppDatabase db, $PaymentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> turnoCajaId = const Value.absent(),
                Value<int?> cuentaId = const Value.absent(),
                Value<int?> ventaId = const Value.absent(),
                Value<String> metodo = const Value.absent(),
                Value<int> monto = const Value.absent(),
                Value<String?> referencia = const Value.absent(),
                Value<DateTime> pagadoEn = const Value.absent(),
                Value<int> creadoPorUsuarioId = const Value.absent(),
              }) => PaymentsCompanion(
                id: id,
                turnoCajaId: turnoCajaId,
                cuentaId: cuentaId,
                ventaId: ventaId,
                metodo: metodo,
                monto: monto,
                referencia: referencia,
                pagadoEn: pagadoEn,
                creadoPorUsuarioId: creadoPorUsuarioId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int turnoCajaId,
                Value<int?> cuentaId = const Value.absent(),
                Value<int?> ventaId = const Value.absent(),
                required String metodo,
                required int monto,
                Value<String?> referencia = const Value.absent(),
                required DateTime pagadoEn,
                required int creadoPorUsuarioId,
              }) => PaymentsCompanion.insert(
                id: id,
                turnoCajaId: turnoCajaId,
                cuentaId: cuentaId,
                ventaId: ventaId,
                metodo: metodo,
                monto: monto,
                referencia: referencia,
                pagadoEn: pagadoEn,
                creadoPorUsuarioId: creadoPorUsuarioId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PaymentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                turnoCajaId = false,
                cuentaId = false,
                ventaId = false,
                creadoPorUsuarioId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (turnoCajaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.turnoCajaId,
                                    referencedTable: $$PaymentsTableReferences
                                        ._turnoCajaIdTable(db),
                                    referencedColumn: $$PaymentsTableReferences
                                        ._turnoCajaIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (cuentaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.cuentaId,
                                    referencedTable: $$PaymentsTableReferences
                                        ._cuentaIdTable(db),
                                    referencedColumn: $$PaymentsTableReferences
                                        ._cuentaIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (ventaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.ventaId,
                                    referencedTable: $$PaymentsTableReferences
                                        ._ventaIdTable(db),
                                    referencedColumn: $$PaymentsTableReferences
                                        ._ventaIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (creadoPorUsuarioId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.creadoPorUsuarioId,
                                    referencedTable: $$PaymentsTableReferences
                                        ._creadoPorUsuarioIdTable(db),
                                    referencedColumn: $$PaymentsTableReferences
                                        ._creadoPorUsuarioIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$PaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentsTable,
      Payment,
      $$PaymentsTableFilterComposer,
      $$PaymentsTableOrderingComposer,
      $$PaymentsTableAnnotationComposer,
      $$PaymentsTableCreateCompanionBuilder,
      $$PaymentsTableUpdateCompanionBuilder,
      (Payment, $$PaymentsTableReferences),
      Payment,
      PrefetchHooks Function({
        bool turnoCajaId,
        bool cuentaId,
        bool ventaId,
        bool creadoPorUsuarioId,
      })
    >;
typedef $$CashMovementsTableCreateCompanionBuilder =
    CashMovementsCompanion Function({
      Value<int> id,
      required int turnoCajaId,
      required String tipo,
      required int monto,
      required String motivo,
      Value<int?> cuentaId,
      Value<int?> ventaId,
      required int usuarioId,
      Value<DateTime> creadoEn,
    });
typedef $$CashMovementsTableUpdateCompanionBuilder =
    CashMovementsCompanion Function({
      Value<int> id,
      Value<int> turnoCajaId,
      Value<String> tipo,
      Value<int> monto,
      Value<String> motivo,
      Value<int?> cuentaId,
      Value<int?> ventaId,
      Value<int> usuarioId,
      Value<DateTime> creadoEn,
    });

final class $$CashMovementsTableReferences
    extends BaseReferences<_$AppDatabase, $CashMovementsTable, CashMovement> {
  $$CashMovementsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CashShiftsTable _turnoCajaIdTable(_$AppDatabase db) =>
      db.cashShifts.createAlias(
        $_aliasNameGenerator(db.cashMovements.turnoCajaId, db.cashShifts.id),
      );

  $$CashShiftsTableProcessedTableManager get turnoCajaId {
    final $_column = $_itemColumn<int>('turno_caja_id')!;

    final manager = $$CashShiftsTableTableManager(
      $_db,
      $_db.cashShifts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_turnoCajaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AccountsTable _cuentaIdTable(_$AppDatabase db) =>
      db.accounts.createAlias(
        $_aliasNameGenerator(db.cashMovements.cuentaId, db.accounts.id),
      );

  $$AccountsTableProcessedTableManager? get cuentaId {
    final $_column = $_itemColumn<int>('cuenta_id');
    if ($_column == null) return null;
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cuentaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SalesTable _ventaIdTable(_$AppDatabase db) => db.sales.createAlias(
    $_aliasNameGenerator(db.cashMovements.ventaId, db.sales.id),
  );

  $$SalesTableProcessedTableManager? get ventaId {
    final $_column = $_itemColumn<int>('venta_id');
    if ($_column == null) return null;
    final manager = $$SalesTableTableManager(
      $_db,
      $_db.sales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ventaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _usuarioIdTable(_$AppDatabase db) => db.users.createAlias(
    $_aliasNameGenerator(db.cashMovements.usuarioId, db.users.id),
  );

  $$UsersTableProcessedTableManager get usuarioId {
    final $_column = $_itemColumn<int>('usuario_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_usuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CashMovementsTableFilterComposer
    extends Composer<_$AppDatabase, $CashMovementsTable> {
  $$CashMovementsTableFilterComposer({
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

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$CashShiftsTableFilterComposer get turnoCajaId {
    final $$CashShiftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoCajaId,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableFilterComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableFilterComposer get cuentaId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalesTableFilterComposer get ventaId {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get usuarioId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CashMovementsTableOrderingComposer
    extends Composer<_$AppDatabase, $CashMovementsTable> {
  $$CashMovementsTableOrderingComposer({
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

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$CashShiftsTableOrderingComposer get turnoCajaId {
    final $$CashShiftsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoCajaId,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableOrderingComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableOrderingComposer get cuentaId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalesTableOrderingComposer get ventaId {
    final $$SalesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableOrderingComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get usuarioId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CashMovementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CashMovementsTable> {
  $$CashMovementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<int> get monto =>
      $composableBuilder(column: $table.monto, builder: (column) => column);

  GeneratedColumn<String> get motivo =>
      $composableBuilder(column: $table.motivo, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  $$CashShiftsTableAnnotationComposer get turnoCajaId {
    final $$CashShiftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.turnoCajaId,
      referencedTable: $db.cashShifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CashShiftsTableAnnotationComposer(
            $db: $db,
            $table: $db.cashShifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableAnnotationComposer get cuentaId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cuentaId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalesTableAnnotationComposer get ventaId {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ventaId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get usuarioId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CashMovementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CashMovementsTable,
          CashMovement,
          $$CashMovementsTableFilterComposer,
          $$CashMovementsTableOrderingComposer,
          $$CashMovementsTableAnnotationComposer,
          $$CashMovementsTableCreateCompanionBuilder,
          $$CashMovementsTableUpdateCompanionBuilder,
          (CashMovement, $$CashMovementsTableReferences),
          CashMovement,
          PrefetchHooks Function({
            bool turnoCajaId,
            bool cuentaId,
            bool ventaId,
            bool usuarioId,
          })
        > {
  $$CashMovementsTableTableManager(_$AppDatabase db, $CashMovementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CashMovementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CashMovementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CashMovementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> turnoCajaId = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<int> monto = const Value.absent(),
                Value<String> motivo = const Value.absent(),
                Value<int?> cuentaId = const Value.absent(),
                Value<int?> ventaId = const Value.absent(),
                Value<int> usuarioId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
              }) => CashMovementsCompanion(
                id: id,
                turnoCajaId: turnoCajaId,
                tipo: tipo,
                monto: monto,
                motivo: motivo,
                cuentaId: cuentaId,
                ventaId: ventaId,
                usuarioId: usuarioId,
                creadoEn: creadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int turnoCajaId,
                required String tipo,
                required int monto,
                required String motivo,
                Value<int?> cuentaId = const Value.absent(),
                Value<int?> ventaId = const Value.absent(),
                required int usuarioId,
                Value<DateTime> creadoEn = const Value.absent(),
              }) => CashMovementsCompanion.insert(
                id: id,
                turnoCajaId: turnoCajaId,
                tipo: tipo,
                monto: monto,
                motivo: motivo,
                cuentaId: cuentaId,
                ventaId: ventaId,
                usuarioId: usuarioId,
                creadoEn: creadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CashMovementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                turnoCajaId = false,
                cuentaId = false,
                ventaId = false,
                usuarioId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (turnoCajaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.turnoCajaId,
                                    referencedTable:
                                        $$CashMovementsTableReferences
                                            ._turnoCajaIdTable(db),
                                    referencedColumn:
                                        $$CashMovementsTableReferences
                                            ._turnoCajaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (cuentaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.cuentaId,
                                    referencedTable:
                                        $$CashMovementsTableReferences
                                            ._cuentaIdTable(db),
                                    referencedColumn:
                                        $$CashMovementsTableReferences
                                            ._cuentaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (ventaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.ventaId,
                                    referencedTable:
                                        $$CashMovementsTableReferences
                                            ._ventaIdTable(db),
                                    referencedColumn:
                                        $$CashMovementsTableReferences
                                            ._ventaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (usuarioId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.usuarioId,
                                    referencedTable:
                                        $$CashMovementsTableReferences
                                            ._usuarioIdTable(db),
                                    referencedColumn:
                                        $$CashMovementsTableReferences
                                            ._usuarioIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$CashMovementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CashMovementsTable,
      CashMovement,
      $$CashMovementsTableFilterComposer,
      $$CashMovementsTableOrderingComposer,
      $$CashMovementsTableAnnotationComposer,
      $$CashMovementsTableCreateCompanionBuilder,
      $$CashMovementsTableUpdateCompanionBuilder,
      (CashMovement, $$CashMovementsTableReferences),
      CashMovement,
      PrefetchHooks Function({
        bool turnoCajaId,
        bool cuentaId,
        bool ventaId,
        bool usuarioId,
      })
    >;
typedef $$InventoryMovementsTableCreateCompanionBuilder =
    InventoryMovementsCompanion Function({
      Value<int> id,
      required int productoId,
      required String tipo,
      required int cantidad,
      Value<int?> detalleVentaId,
      Value<String?> motivo,
      required int usuarioId,
      Value<DateTime> creadoEn,
    });
typedef $$InventoryMovementsTableUpdateCompanionBuilder =
    InventoryMovementsCompanion Function({
      Value<int> id,
      Value<int> productoId,
      Value<String> tipo,
      Value<int> cantidad,
      Value<int?> detalleVentaId,
      Value<String?> motivo,
      Value<int> usuarioId,
      Value<DateTime> creadoEn,
    });

final class $$InventoryMovementsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InventoryMovementsTable,
          InventoryMovement
        > {
  $$InventoryMovementsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProductsTable _productoIdTable(_$AppDatabase db) =>
      db.products.createAlias(
        $_aliasNameGenerator(db.inventoryMovements.productoId, db.products.id),
      );

  $$ProductsTableProcessedTableManager get productoId {
    final $_column = $_itemColumn<int>('producto_id')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SaleItemsTable _detalleVentaIdTable(_$AppDatabase db) =>
      db.saleItems.createAlias(
        $_aliasNameGenerator(
          db.inventoryMovements.detalleVentaId,
          db.saleItems.id,
        ),
      );

  $$SaleItemsTableProcessedTableManager? get detalleVentaId {
    final $_column = $_itemColumn<int>('detalle_venta_id');
    if ($_column == null) return null;
    final manager = $$SaleItemsTableTableManager(
      $_db,
      $_db.saleItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_detalleVentaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _usuarioIdTable(_$AppDatabase db) => db.users.createAlias(
    $_aliasNameGenerator(db.inventoryMovements.usuarioId, db.users.id),
  );

  $$UsersTableProcessedTableManager get usuarioId {
    final $_column = $_itemColumn<int>('usuario_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_usuarioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InventoryMovementsTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryMovementsTable> {
  $$InventoryMovementsTableFilterComposer({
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

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductsTableFilterComposer get productoId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productoId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SaleItemsTableFilterComposer get detalleVentaId {
    final $$SaleItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.detalleVentaId,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableFilterComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get usuarioId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InventoryMovementsTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryMovementsTable> {
  $$InventoryMovementsTableOrderingComposer({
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

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivo => $composableBuilder(
    column: $table.motivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductsTableOrderingComposer get productoId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productoId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SaleItemsTableOrderingComposer get detalleVentaId {
    final $$SaleItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.detalleVentaId,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableOrderingComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get usuarioId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InventoryMovementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryMovementsTable> {
  $$InventoryMovementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<int> get cantidad =>
      $composableBuilder(column: $table.cantidad, builder: (column) => column);

  GeneratedColumn<String> get motivo =>
      $composableBuilder(column: $table.motivo, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  $$ProductsTableAnnotationComposer get productoId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productoId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SaleItemsTableAnnotationComposer get detalleVentaId {
    final $$SaleItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.detalleVentaId,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get usuarioId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.usuarioId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InventoryMovementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InventoryMovementsTable,
          InventoryMovement,
          $$InventoryMovementsTableFilterComposer,
          $$InventoryMovementsTableOrderingComposer,
          $$InventoryMovementsTableAnnotationComposer,
          $$InventoryMovementsTableCreateCompanionBuilder,
          $$InventoryMovementsTableUpdateCompanionBuilder,
          (InventoryMovement, $$InventoryMovementsTableReferences),
          InventoryMovement,
          PrefetchHooks Function({
            bool productoId,
            bool detalleVentaId,
            bool usuarioId,
          })
        > {
  $$InventoryMovementsTableTableManager(
    _$AppDatabase db,
    $InventoryMovementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryMovementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryMovementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryMovementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> productoId = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<int> cantidad = const Value.absent(),
                Value<int?> detalleVentaId = const Value.absent(),
                Value<String?> motivo = const Value.absent(),
                Value<int> usuarioId = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
              }) => InventoryMovementsCompanion(
                id: id,
                productoId: productoId,
                tipo: tipo,
                cantidad: cantidad,
                detalleVentaId: detalleVentaId,
                motivo: motivo,
                usuarioId: usuarioId,
                creadoEn: creadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int productoId,
                required String tipo,
                required int cantidad,
                Value<int?> detalleVentaId = const Value.absent(),
                Value<String?> motivo = const Value.absent(),
                required int usuarioId,
                Value<DateTime> creadoEn = const Value.absent(),
              }) => InventoryMovementsCompanion.insert(
                id: id,
                productoId: productoId,
                tipo: tipo,
                cantidad: cantidad,
                detalleVentaId: detalleVentaId,
                motivo: motivo,
                usuarioId: usuarioId,
                creadoEn: creadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$InventoryMovementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                productoId = false,
                detalleVentaId = false,
                usuarioId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (productoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.productoId,
                                    referencedTable:
                                        $$InventoryMovementsTableReferences
                                            ._productoIdTable(db),
                                    referencedColumn:
                                        $$InventoryMovementsTableReferences
                                            ._productoIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (detalleVentaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.detalleVentaId,
                                    referencedTable:
                                        $$InventoryMovementsTableReferences
                                            ._detalleVentaIdTable(db),
                                    referencedColumn:
                                        $$InventoryMovementsTableReferences
                                            ._detalleVentaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (usuarioId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.usuarioId,
                                    referencedTable:
                                        $$InventoryMovementsTableReferences
                                            ._usuarioIdTable(db),
                                    referencedColumn:
                                        $$InventoryMovementsTableReferences
                                            ._usuarioIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$InventoryMovementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InventoryMovementsTable,
      InventoryMovement,
      $$InventoryMovementsTableFilterComposer,
      $$InventoryMovementsTableOrderingComposer,
      $$InventoryMovementsTableAnnotationComposer,
      $$InventoryMovementsTableCreateCompanionBuilder,
      $$InventoryMovementsTableUpdateCompanionBuilder,
      (InventoryMovement, $$InventoryMovementsTableReferences),
      InventoryMovement,
      PrefetchHooks Function({
        bool productoId,
        bool detalleVentaId,
        bool usuarioId,
      })
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$ProductCategoriesTableTableManager get productCategories =>
      $$ProductCategoriesTableTableManager(_db, _db.productCategories);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$RatesTableTableManager get rates =>
      $$RatesTableTableManager(_db, _db.rates);
  $$BilliardTablesTableTableManager get billiardTables =>
      $$BilliardTablesTableTableManager(_db, _db.billiardTables);
  $$GameSessionsTableTableManager get gameSessions =>
      $$GameSessionsTableTableManager(_db, _db.gameSessions);
  $$SessionPausesTableTableManager get sessionPauses =>
      $$SessionPausesTableTableManager(_db, _db.sessionPauses);
  $$TableChangesTableTableManager get tableChanges =>
      $$TableChangesTableTableManager(_db, _db.tableChanges);
  $$CashShiftsTableTableManager get cashShifts =>
      $$CashShiftsTableTableManager(_db, _db.cashShifts);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
  $$AccountDiscountsTableTableManager get accountDiscounts =>
      $$AccountDiscountsTableTableManager(_db, _db.accountDiscounts);
  $$SalesTableTableManager get sales =>
      $$SalesTableTableManager(_db, _db.sales);
  $$SaleItemsTableTableManager get saleItems =>
      $$SaleItemsTableTableManager(_db, _db.saleItems);
  $$PaymentsTableTableManager get payments =>
      $$PaymentsTableTableManager(_db, _db.payments);
  $$CashMovementsTableTableManager get cashMovements =>
      $$CashMovementsTableTableManager(_db, _db.cashMovements);
  $$InventoryMovementsTableTableManager get inventoryMovements =>
      $$InventoryMovementsTableTableManager(_db, _db.inventoryMovements);
}
