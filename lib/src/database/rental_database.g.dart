// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rental_database.dart';

// ignore_for_file: type=lint
class $EquipmentCategoriesTable extends EquipmentCategories
    with TableInfo<$EquipmentCategoriesTable, EquipmentCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EquipmentCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _isCustomMeta =
      const VerificationMeta('isCustom');
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
      'is_custom', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_custom" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [id, name, isCustom, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'equipment_categories';
  @override
  VerificationContext validateIntegrity(Insertable<EquipmentCategory> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_custom')) {
      context.handle(_isCustomMeta,
          isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EquipmentCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EquipmentCategory(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      isCustom: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_custom'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $EquipmentCategoriesTable createAlias(String alias) {
    return $EquipmentCategoriesTable(attachedDatabase, alias);
  }
}

class EquipmentCategory extends DataClass
    implements Insertable<EquipmentCategory> {
  final int id;
  final String name;
  final bool isCustom;
  final DateTime createdAt;
  const EquipmentCategory(
      {required this.id,
      required this.name,
      required this.isCustom,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['is_custom'] = Variable<bool>(isCustom);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  EquipmentCategoriesCompanion toCompanion(bool nullToAbsent) {
    return EquipmentCategoriesCompanion(
      id: Value(id),
      name: Value(name),
      isCustom: Value(isCustom),
      createdAt: Value(createdAt),
    );
  }

  factory EquipmentCategory.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EquipmentCategory(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'isCustom': serializer.toJson<bool>(isCustom),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  EquipmentCategory copyWith(
          {int? id, String? name, bool? isCustom, DateTime? createdAt}) =>
      EquipmentCategory(
        id: id ?? this.id,
        name: name ?? this.name,
        isCustom: isCustom ?? this.isCustom,
        createdAt: createdAt ?? this.createdAt,
      );
  EquipmentCategory copyWithCompanion(EquipmentCategoriesCompanion data) {
    return EquipmentCategory(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EquipmentCategory(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isCustom: $isCustom, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, isCustom, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EquipmentCategory &&
          other.id == this.id &&
          other.name == this.name &&
          other.isCustom == this.isCustom &&
          other.createdAt == this.createdAt);
}

class EquipmentCategoriesCompanion extends UpdateCompanion<EquipmentCategory> {
  final Value<int> id;
  final Value<String> name;
  final Value<bool> isCustom;
  final Value<DateTime> createdAt;
  const EquipmentCategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  EquipmentCategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.isCustom = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<EquipmentCategory> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<bool>? isCustom,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isCustom != null) 'is_custom': isCustom,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  EquipmentCategoriesCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<bool>? isCustom,
      Value<DateTime>? createdAt}) {
    return EquipmentCategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isCustom: isCustom ?? this.isCustom,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EquipmentCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isCustom: $isCustom, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $EquipmentTable extends Equipment
    with TableInfo<$EquipmentTable, EquipmentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EquipmentTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 200),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _assetCodeMeta =
      const VerificationMeta('assetCode');
  @override
  late final GeneratedColumn<String> assetCode = GeneratedColumn<String>(
      'asset_code', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 50),
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _serialNumberMeta =
      const VerificationMeta('serialNumber');
  @override
  late final GeneratedColumn<String> serialNumber = GeneratedColumn<String>(
      'serial_number', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
      'category_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES equipment_categories (id)'));
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
      'brand', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
      'model', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _totalQuantityMeta =
      const VerificationMeta('totalQuantity');
  @override
  late final GeneratedColumn<int> totalQuantity = GeneratedColumn<int>(
      'total_quantity', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _rentalPriceMeta =
      const VerificationMeta('rentalPrice');
  @override
  late final GeneratedColumn<double> rentalPrice = GeneratedColumn<double>(
      'rental_price', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _pricingUnitMeta =
      const VerificationMeta('pricingUnit');
  @override
  late final GeneratedColumn<String> pricingUnit = GeneratedColumn<String>(
      'pricing_unit', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('day'));
  static const VerificationMeta _depositAmountMeta =
      const VerificationMeta('depositAmount');
  @override
  late final GeneratedColumn<double> depositAmount = GeneratedColumn<double>(
      'deposit_amount', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _purchaseDateMeta =
      const VerificationMeta('purchaseDate');
  @override
  late final GeneratedColumn<DateTime> purchaseDate = GeneratedColumn<DateTime>(
      'purchase_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _storageLocationMeta =
      const VerificationMeta('storageLocation');
  @override
  late final GeneratedColumn<String> storageLocation = GeneratedColumn<String>(
      'storage_location', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _conditionMeta =
      const VerificationMeta('condition');
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
      'condition', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('good'));
  static const VerificationMeta _photoPathMeta =
      const VerificationMeta('photoPath');
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
      'photo_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('available'));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        assetCode,
        serialNumber,
        categoryId,
        brand,
        model,
        description,
        totalQuantity,
        rentalPrice,
        pricingUnit,
        depositAmount,
        purchaseDate,
        storageLocation,
        condition,
        photoPath,
        status,
        notes,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'equipment';
  @override
  VerificationContext validateIntegrity(Insertable<EquipmentData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('asset_code')) {
      context.handle(_assetCodeMeta,
          assetCode.isAcceptableOrUnknown(data['asset_code']!, _assetCodeMeta));
    } else if (isInserting) {
      context.missing(_assetCodeMeta);
    }
    if (data.containsKey('serial_number')) {
      context.handle(
          _serialNumberMeta,
          serialNumber.isAcceptableOrUnknown(
              data['serial_number']!, _serialNumberMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('brand')) {
      context.handle(
          _brandMeta, brand.isAcceptableOrUnknown(data['brand']!, _brandMeta));
    }
    if (data.containsKey('model')) {
      context.handle(
          _modelMeta, model.isAcceptableOrUnknown(data['model']!, _modelMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('total_quantity')) {
      context.handle(
          _totalQuantityMeta,
          totalQuantity.isAcceptableOrUnknown(
              data['total_quantity']!, _totalQuantityMeta));
    }
    if (data.containsKey('rental_price')) {
      context.handle(
          _rentalPriceMeta,
          rentalPrice.isAcceptableOrUnknown(
              data['rental_price']!, _rentalPriceMeta));
    }
    if (data.containsKey('pricing_unit')) {
      context.handle(
          _pricingUnitMeta,
          pricingUnit.isAcceptableOrUnknown(
              data['pricing_unit']!, _pricingUnitMeta));
    }
    if (data.containsKey('deposit_amount')) {
      context.handle(
          _depositAmountMeta,
          depositAmount.isAcceptableOrUnknown(
              data['deposit_amount']!, _depositAmountMeta));
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
          _purchaseDateMeta,
          purchaseDate.isAcceptableOrUnknown(
              data['purchase_date']!, _purchaseDateMeta));
    }
    if (data.containsKey('storage_location')) {
      context.handle(
          _storageLocationMeta,
          storageLocation.isAcceptableOrUnknown(
              data['storage_location']!, _storageLocationMeta));
    }
    if (data.containsKey('condition')) {
      context.handle(_conditionMeta,
          condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta));
    }
    if (data.containsKey('photo_path')) {
      context.handle(_photoPathMeta,
          photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EquipmentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EquipmentData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      assetCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}asset_code'])!,
      serialNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}serial_number']),
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}category_id'])!,
      brand: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}brand']),
      model: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}model']),
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      totalQuantity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_quantity'])!,
      rentalPrice: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}rental_price'])!,
      pricingUnit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pricing_unit'])!,
      depositAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}deposit_amount'])!,
      purchaseDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}purchase_date']),
      storageLocation: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}storage_location']),
      condition: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}condition'])!,
      photoPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photo_path']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $EquipmentTable createAlias(String alias) {
    return $EquipmentTable(attachedDatabase, alias);
  }
}

class EquipmentData extends DataClass implements Insertable<EquipmentData> {
  final int id;
  final String name;
  final String assetCode;
  final String? serialNumber;
  final int categoryId;
  final String? brand;
  final String? model;
  final String? description;
  final int totalQuantity;
  final double rentalPrice;
  final String pricingUnit;
  final double depositAmount;
  final DateTime? purchaseDate;
  final String? storageLocation;
  final String condition;
  final String? photoPath;
  final String status;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const EquipmentData(
      {required this.id,
      required this.name,
      required this.assetCode,
      this.serialNumber,
      required this.categoryId,
      this.brand,
      this.model,
      this.description,
      required this.totalQuantity,
      required this.rentalPrice,
      required this.pricingUnit,
      required this.depositAmount,
      this.purchaseDate,
      this.storageLocation,
      required this.condition,
      this.photoPath,
      required this.status,
      this.notes,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['asset_code'] = Variable<String>(assetCode);
    if (!nullToAbsent || serialNumber != null) {
      map['serial_number'] = Variable<String>(serialNumber);
    }
    map['category_id'] = Variable<int>(categoryId);
    if (!nullToAbsent || brand != null) {
      map['brand'] = Variable<String>(brand);
    }
    if (!nullToAbsent || model != null) {
      map['model'] = Variable<String>(model);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['total_quantity'] = Variable<int>(totalQuantity);
    map['rental_price'] = Variable<double>(rentalPrice);
    map['pricing_unit'] = Variable<String>(pricingUnit);
    map['deposit_amount'] = Variable<double>(depositAmount);
    if (!nullToAbsent || purchaseDate != null) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate);
    }
    if (!nullToAbsent || storageLocation != null) {
      map['storage_location'] = Variable<String>(storageLocation);
    }
    map['condition'] = Variable<String>(condition);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  EquipmentCompanion toCompanion(bool nullToAbsent) {
    return EquipmentCompanion(
      id: Value(id),
      name: Value(name),
      assetCode: Value(assetCode),
      serialNumber: serialNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(serialNumber),
      categoryId: Value(categoryId),
      brand:
          brand == null && nullToAbsent ? const Value.absent() : Value(brand),
      model:
          model == null && nullToAbsent ? const Value.absent() : Value(model),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      totalQuantity: Value(totalQuantity),
      rentalPrice: Value(rentalPrice),
      pricingUnit: Value(pricingUnit),
      depositAmount: Value(depositAmount),
      purchaseDate: purchaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseDate),
      storageLocation: storageLocation == null && nullToAbsent
          ? const Value.absent()
          : Value(storageLocation),
      condition: Value(condition),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      status: Value(status),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory EquipmentData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EquipmentData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      assetCode: serializer.fromJson<String>(json['assetCode']),
      serialNumber: serializer.fromJson<String?>(json['serialNumber']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      brand: serializer.fromJson<String?>(json['brand']),
      model: serializer.fromJson<String?>(json['model']),
      description: serializer.fromJson<String?>(json['description']),
      totalQuantity: serializer.fromJson<int>(json['totalQuantity']),
      rentalPrice: serializer.fromJson<double>(json['rentalPrice']),
      pricingUnit: serializer.fromJson<String>(json['pricingUnit']),
      depositAmount: serializer.fromJson<double>(json['depositAmount']),
      purchaseDate: serializer.fromJson<DateTime?>(json['purchaseDate']),
      storageLocation: serializer.fromJson<String?>(json['storageLocation']),
      condition: serializer.fromJson<String>(json['condition']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'assetCode': serializer.toJson<String>(assetCode),
      'serialNumber': serializer.toJson<String?>(serialNumber),
      'categoryId': serializer.toJson<int>(categoryId),
      'brand': serializer.toJson<String?>(brand),
      'model': serializer.toJson<String?>(model),
      'description': serializer.toJson<String?>(description),
      'totalQuantity': serializer.toJson<int>(totalQuantity),
      'rentalPrice': serializer.toJson<double>(rentalPrice),
      'pricingUnit': serializer.toJson<String>(pricingUnit),
      'depositAmount': serializer.toJson<double>(depositAmount),
      'purchaseDate': serializer.toJson<DateTime?>(purchaseDate),
      'storageLocation': serializer.toJson<String?>(storageLocation),
      'condition': serializer.toJson<String>(condition),
      'photoPath': serializer.toJson<String?>(photoPath),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  EquipmentData copyWith(
          {int? id,
          String? name,
          String? assetCode,
          Value<String?> serialNumber = const Value.absent(),
          int? categoryId,
          Value<String?> brand = const Value.absent(),
          Value<String?> model = const Value.absent(),
          Value<String?> description = const Value.absent(),
          int? totalQuantity,
          double? rentalPrice,
          String? pricingUnit,
          double? depositAmount,
          Value<DateTime?> purchaseDate = const Value.absent(),
          Value<String?> storageLocation = const Value.absent(),
          String? condition,
          Value<String?> photoPath = const Value.absent(),
          String? status,
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      EquipmentData(
        id: id ?? this.id,
        name: name ?? this.name,
        assetCode: assetCode ?? this.assetCode,
        serialNumber:
            serialNumber.present ? serialNumber.value : this.serialNumber,
        categoryId: categoryId ?? this.categoryId,
        brand: brand.present ? brand.value : this.brand,
        model: model.present ? model.value : this.model,
        description: description.present ? description.value : this.description,
        totalQuantity: totalQuantity ?? this.totalQuantity,
        rentalPrice: rentalPrice ?? this.rentalPrice,
        pricingUnit: pricingUnit ?? this.pricingUnit,
        depositAmount: depositAmount ?? this.depositAmount,
        purchaseDate:
            purchaseDate.present ? purchaseDate.value : this.purchaseDate,
        storageLocation: storageLocation.present
            ? storageLocation.value
            : this.storageLocation,
        condition: condition ?? this.condition,
        photoPath: photoPath.present ? photoPath.value : this.photoPath,
        status: status ?? this.status,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  EquipmentData copyWithCompanion(EquipmentCompanion data) {
    return EquipmentData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      assetCode: data.assetCode.present ? data.assetCode.value : this.assetCode,
      serialNumber: data.serialNumber.present
          ? data.serialNumber.value
          : this.serialNumber,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      brand: data.brand.present ? data.brand.value : this.brand,
      model: data.model.present ? data.model.value : this.model,
      description:
          data.description.present ? data.description.value : this.description,
      totalQuantity: data.totalQuantity.present
          ? data.totalQuantity.value
          : this.totalQuantity,
      rentalPrice:
          data.rentalPrice.present ? data.rentalPrice.value : this.rentalPrice,
      pricingUnit:
          data.pricingUnit.present ? data.pricingUnit.value : this.pricingUnit,
      depositAmount: data.depositAmount.present
          ? data.depositAmount.value
          : this.depositAmount,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      storageLocation: data.storageLocation.present
          ? data.storageLocation.value
          : this.storageLocation,
      condition: data.condition.present ? data.condition.value : this.condition,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EquipmentData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('assetCode: $assetCode, ')
          ..write('serialNumber: $serialNumber, ')
          ..write('categoryId: $categoryId, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('description: $description, ')
          ..write('totalQuantity: $totalQuantity, ')
          ..write('rentalPrice: $rentalPrice, ')
          ..write('pricingUnit: $pricingUnit, ')
          ..write('depositAmount: $depositAmount, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('storageLocation: $storageLocation, ')
          ..write('condition: $condition, ')
          ..write('photoPath: $photoPath, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      assetCode,
      serialNumber,
      categoryId,
      brand,
      model,
      description,
      totalQuantity,
      rentalPrice,
      pricingUnit,
      depositAmount,
      purchaseDate,
      storageLocation,
      condition,
      photoPath,
      status,
      notes,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EquipmentData &&
          other.id == this.id &&
          other.name == this.name &&
          other.assetCode == this.assetCode &&
          other.serialNumber == this.serialNumber &&
          other.categoryId == this.categoryId &&
          other.brand == this.brand &&
          other.model == this.model &&
          other.description == this.description &&
          other.totalQuantity == this.totalQuantity &&
          other.rentalPrice == this.rentalPrice &&
          other.pricingUnit == this.pricingUnit &&
          other.depositAmount == this.depositAmount &&
          other.purchaseDate == this.purchaseDate &&
          other.storageLocation == this.storageLocation &&
          other.condition == this.condition &&
          other.photoPath == this.photoPath &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class EquipmentCompanion extends UpdateCompanion<EquipmentData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> assetCode;
  final Value<String?> serialNumber;
  final Value<int> categoryId;
  final Value<String?> brand;
  final Value<String?> model;
  final Value<String?> description;
  final Value<int> totalQuantity;
  final Value<double> rentalPrice;
  final Value<String> pricingUnit;
  final Value<double> depositAmount;
  final Value<DateTime?> purchaseDate;
  final Value<String?> storageLocation;
  final Value<String> condition;
  final Value<String?> photoPath;
  final Value<String> status;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const EquipmentCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.assetCode = const Value.absent(),
    this.serialNumber = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.description = const Value.absent(),
    this.totalQuantity = const Value.absent(),
    this.rentalPrice = const Value.absent(),
    this.pricingUnit = const Value.absent(),
    this.depositAmount = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.storageLocation = const Value.absent(),
    this.condition = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  EquipmentCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String assetCode,
    this.serialNumber = const Value.absent(),
    required int categoryId,
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.description = const Value.absent(),
    this.totalQuantity = const Value.absent(),
    this.rentalPrice = const Value.absent(),
    this.pricingUnit = const Value.absent(),
    this.depositAmount = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.storageLocation = const Value.absent(),
    this.condition = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : name = Value(name),
        assetCode = Value(assetCode),
        categoryId = Value(categoryId);
  static Insertable<EquipmentData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? assetCode,
    Expression<String>? serialNumber,
    Expression<int>? categoryId,
    Expression<String>? brand,
    Expression<String>? model,
    Expression<String>? description,
    Expression<int>? totalQuantity,
    Expression<double>? rentalPrice,
    Expression<String>? pricingUnit,
    Expression<double>? depositAmount,
    Expression<DateTime>? purchaseDate,
    Expression<String>? storageLocation,
    Expression<String>? condition,
    Expression<String>? photoPath,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (assetCode != null) 'asset_code': assetCode,
      if (serialNumber != null) 'serial_number': serialNumber,
      if (categoryId != null) 'category_id': categoryId,
      if (brand != null) 'brand': brand,
      if (model != null) 'model': model,
      if (description != null) 'description': description,
      if (totalQuantity != null) 'total_quantity': totalQuantity,
      if (rentalPrice != null) 'rental_price': rentalPrice,
      if (pricingUnit != null) 'pricing_unit': pricingUnit,
      if (depositAmount != null) 'deposit_amount': depositAmount,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (storageLocation != null) 'storage_location': storageLocation,
      if (condition != null) 'condition': condition,
      if (photoPath != null) 'photo_path': photoPath,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  EquipmentCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? assetCode,
      Value<String?>? serialNumber,
      Value<int>? categoryId,
      Value<String?>? brand,
      Value<String?>? model,
      Value<String?>? description,
      Value<int>? totalQuantity,
      Value<double>? rentalPrice,
      Value<String>? pricingUnit,
      Value<double>? depositAmount,
      Value<DateTime?>? purchaseDate,
      Value<String?>? storageLocation,
      Value<String>? condition,
      Value<String?>? photoPath,
      Value<String>? status,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return EquipmentCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      assetCode: assetCode ?? this.assetCode,
      serialNumber: serialNumber ?? this.serialNumber,
      categoryId: categoryId ?? this.categoryId,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      description: description ?? this.description,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      rentalPrice: rentalPrice ?? this.rentalPrice,
      pricingUnit: pricingUnit ?? this.pricingUnit,
      depositAmount: depositAmount ?? this.depositAmount,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      storageLocation: storageLocation ?? this.storageLocation,
      condition: condition ?? this.condition,
      photoPath: photoPath ?? this.photoPath,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (assetCode.present) {
      map['asset_code'] = Variable<String>(assetCode.value);
    }
    if (serialNumber.present) {
      map['serial_number'] = Variable<String>(serialNumber.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (totalQuantity.present) {
      map['total_quantity'] = Variable<int>(totalQuantity.value);
    }
    if (rentalPrice.present) {
      map['rental_price'] = Variable<double>(rentalPrice.value);
    }
    if (pricingUnit.present) {
      map['pricing_unit'] = Variable<String>(pricingUnit.value);
    }
    if (depositAmount.present) {
      map['deposit_amount'] = Variable<double>(depositAmount.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate.value);
    }
    if (storageLocation.present) {
      map['storage_location'] = Variable<String>(storageLocation.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EquipmentCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('assetCode: $assetCode, ')
          ..write('serialNumber: $serialNumber, ')
          ..write('categoryId: $categoryId, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('description: $description, ')
          ..write('totalQuantity: $totalQuantity, ')
          ..write('rentalPrice: $rentalPrice, ')
          ..write('pricingUnit: $pricingUnit, ')
          ..write('depositAmount: $depositAmount, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('storageLocation: $storageLocation, ')
          ..write('condition: $condition, ')
          ..write('photoPath: $photoPath, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CustomersTable extends Customers
    with TableInfo<$CustomersTable, Customer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 200),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _phoneNumberMeta =
      const VerificationMeta('phoneNumber');
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
      'phone_number', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 50),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _identificationReferenceMeta =
      const VerificationMeta('identificationReference');
  @override
  late final GeneratedColumn<String> identificationReference =
      GeneratedColumn<String>('identification_reference', aliasedName, true,
          additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 100),
          type: DriftSqlType.string,
          requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        phoneNumber,
        email,
        address,
        identificationReference,
        notes,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customers';
  @override
  VerificationContext validateIntegrity(Insertable<Customer> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone_number')) {
      context.handle(
          _phoneNumberMeta,
          phoneNumber.isAcceptableOrUnknown(
              data['phone_number']!, _phoneNumberMeta));
    } else if (isInserting) {
      context.missing(_phoneNumberMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    }
    if (data.containsKey('identification_reference')) {
      context.handle(
          _identificationReferenceMeta,
          identificationReference.isAcceptableOrUnknown(
              data['identification_reference']!, _identificationReferenceMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Customer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Customer(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      phoneNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone_number'])!,
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email']),
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address']),
      identificationReference: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}identification_reference']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CustomersTable createAlias(String alias) {
    return $CustomersTable(attachedDatabase, alias);
  }
}

class Customer extends DataClass implements Insertable<Customer> {
  final int id;
  final String name;
  final String phoneNumber;
  final String? email;
  final String? address;
  final String? identificationReference;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Customer(
      {required this.id,
      required this.name,
      required this.phoneNumber,
      this.email,
      this.address,
      this.identificationReference,
      this.notes,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['phone_number'] = Variable<String>(phoneNumber);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || identificationReference != null) {
      map['identification_reference'] =
          Variable<String>(identificationReference);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CustomersCompanion toCompanion(bool nullToAbsent) {
    return CustomersCompanion(
      id: Value(id),
      name: Value(name),
      phoneNumber: Value(phoneNumber),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      identificationReference: identificationReference == null && nullToAbsent
          ? const Value.absent()
          : Value(identificationReference),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Customer.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Customer(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      phoneNumber: serializer.fromJson<String>(json['phoneNumber']),
      email: serializer.fromJson<String?>(json['email']),
      address: serializer.fromJson<String?>(json['address']),
      identificationReference:
          serializer.fromJson<String?>(json['identificationReference']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'phoneNumber': serializer.toJson<String>(phoneNumber),
      'email': serializer.toJson<String?>(email),
      'address': serializer.toJson<String?>(address),
      'identificationReference':
          serializer.toJson<String?>(identificationReference),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Customer copyWith(
          {int? id,
          String? name,
          String? phoneNumber,
          Value<String?> email = const Value.absent(),
          Value<String?> address = const Value.absent(),
          Value<String?> identificationReference = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      Customer(
        id: id ?? this.id,
        name: name ?? this.name,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        email: email.present ? email.value : this.email,
        address: address.present ? address.value : this.address,
        identificationReference: identificationReference.present
            ? identificationReference.value
            : this.identificationReference,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Customer copyWithCompanion(CustomersCompanion data) {
    return Customer(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      phoneNumber:
          data.phoneNumber.present ? data.phoneNumber.value : this.phoneNumber,
      email: data.email.present ? data.email.value : this.email,
      address: data.address.present ? data.address.value : this.address,
      identificationReference: data.identificationReference.present
          ? data.identificationReference.value
          : this.identificationReference,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Customer(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('identificationReference: $identificationReference, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, phoneNumber, email, address,
      identificationReference, notes, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Customer &&
          other.id == this.id &&
          other.name == this.name &&
          other.phoneNumber == this.phoneNumber &&
          other.email == this.email &&
          other.address == this.address &&
          other.identificationReference == this.identificationReference &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CustomersCompanion extends UpdateCompanion<Customer> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> phoneNumber;
  final Value<String?> email;
  final Value<String?> address;
  final Value<String?> identificationReference;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const CustomersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.identificationReference = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CustomersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String phoneNumber,
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.identificationReference = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : name = Value(name),
        phoneNumber = Value(phoneNumber);
  static Insertable<Customer> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? phoneNumber,
    Expression<String>? email,
    Expression<String>? address,
    Expression<String>? identificationReference,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (identificationReference != null)
        'identification_reference': identificationReference,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CustomersCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? phoneNumber,
      Value<String?>? email,
      Value<String?>? address,
      Value<String?>? identificationReference,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return CustomersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      address: address ?? this.address,
      identificationReference:
          identificationReference ?? this.identificationReference,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (identificationReference.present) {
      map['identification_reference'] =
          Variable<String>(identificationReference.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('identificationReference: $identificationReference, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $RentalOrdersTable extends RentalOrders
    with TableInfo<$RentalOrdersTable, RentalOrder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RentalOrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _orderNumberMeta =
      const VerificationMeta('orderNumber');
  @override
  late final GeneratedColumn<String> orderNumber = GeneratedColumn<String>(
      'order_number', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 50),
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _customerIdMeta =
      const VerificationMeta('customerId');
  @override
  late final GeneratedColumn<int> customerId = GeneratedColumn<int>(
      'customer_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES customers (id)'));
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _expectedReturnDateMeta =
      const VerificationMeta('expectedReturnDate');
  @override
  late final GeneratedColumn<DateTime> expectedReturnDate =
      GeneratedColumn<DateTime>('expected_return_date', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('draft'));
  static const VerificationMeta _estimatedRentalChargeMeta =
      const VerificationMeta('estimatedRentalCharge');
  @override
  late final GeneratedColumn<double> estimatedRentalCharge =
      GeneratedColumn<double>('estimated_rental_charge', aliasedName, false,
          type: DriftSqlType.double,
          requiredDuringInsert: false,
          defaultValue: const Constant(0.0));
  static const VerificationMeta _totalDepositMeta =
      const VerificationMeta('totalDeposit');
  @override
  late final GeneratedColumn<double> totalDeposit = GeneratedColumn<double>(
      'total_deposit', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _discountMeta =
      const VerificationMeta('discount');
  @override
  late final GeneratedColumn<double> discount = GeneratedColumn<double>(
      'discount', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _currencyCodeMeta =
      const VerificationMeta('currencyCode');
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
      'currency_code', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('USD'));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        orderNumber,
        customerId,
        startDate,
        expectedReturnDate,
        status,
        estimatedRentalCharge,
        totalDeposit,
        discount,
        currencyCode,
        notes,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rental_orders';
  @override
  VerificationContext validateIntegrity(Insertable<RentalOrder> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('order_number')) {
      context.handle(
          _orderNumberMeta,
          orderNumber.isAcceptableOrUnknown(
              data['order_number']!, _orderNumberMeta));
    } else if (isInserting) {
      context.missing(_orderNumberMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
          _customerIdMeta,
          customerId.isAcceptableOrUnknown(
              data['customer_id']!, _customerIdMeta));
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('expected_return_date')) {
      context.handle(
          _expectedReturnDateMeta,
          expectedReturnDate.isAcceptableOrUnknown(
              data['expected_return_date']!, _expectedReturnDateMeta));
    } else if (isInserting) {
      context.missing(_expectedReturnDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('estimated_rental_charge')) {
      context.handle(
          _estimatedRentalChargeMeta,
          estimatedRentalCharge.isAcceptableOrUnknown(
              data['estimated_rental_charge']!, _estimatedRentalChargeMeta));
    }
    if (data.containsKey('total_deposit')) {
      context.handle(
          _totalDepositMeta,
          totalDeposit.isAcceptableOrUnknown(
              data['total_deposit']!, _totalDepositMeta));
    }
    if (data.containsKey('discount')) {
      context.handle(_discountMeta,
          discount.isAcceptableOrUnknown(data['discount']!, _discountMeta));
    }
    if (data.containsKey('currency_code')) {
      context.handle(
          _currencyCodeMeta,
          currencyCode.isAcceptableOrUnknown(
              data['currency_code']!, _currencyCodeMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RentalOrder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RentalOrder(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      orderNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}order_number'])!,
      customerId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}customer_id'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      expectedReturnDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}expected_return_date'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      estimatedRentalCharge: attachedDatabase.typeMapping.read(
          DriftSqlType.double,
          data['${effectivePrefix}estimated_rental_charge'])!,
      totalDeposit: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_deposit'])!,
      discount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}discount'])!,
      currencyCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency_code'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $RentalOrdersTable createAlias(String alias) {
    return $RentalOrdersTable(attachedDatabase, alias);
  }
}

class RentalOrder extends DataClass implements Insertable<RentalOrder> {
  final int id;
  final String orderNumber;
  final int customerId;
  final DateTime startDate;
  final DateTime expectedReturnDate;
  final String status;
  final double estimatedRentalCharge;
  final double totalDeposit;
  final double discount;
  final String currencyCode;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const RentalOrder(
      {required this.id,
      required this.orderNumber,
      required this.customerId,
      required this.startDate,
      required this.expectedReturnDate,
      required this.status,
      required this.estimatedRentalCharge,
      required this.totalDeposit,
      required this.discount,
      required this.currencyCode,
      this.notes,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['order_number'] = Variable<String>(orderNumber);
    map['customer_id'] = Variable<int>(customerId);
    map['start_date'] = Variable<DateTime>(startDate);
    map['expected_return_date'] = Variable<DateTime>(expectedReturnDate);
    map['status'] = Variable<String>(status);
    map['estimated_rental_charge'] = Variable<double>(estimatedRentalCharge);
    map['total_deposit'] = Variable<double>(totalDeposit);
    map['discount'] = Variable<double>(discount);
    map['currency_code'] = Variable<String>(currencyCode);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  RentalOrdersCompanion toCompanion(bool nullToAbsent) {
    return RentalOrdersCompanion(
      id: Value(id),
      orderNumber: Value(orderNumber),
      customerId: Value(customerId),
      startDate: Value(startDate),
      expectedReturnDate: Value(expectedReturnDate),
      status: Value(status),
      estimatedRentalCharge: Value(estimatedRentalCharge),
      totalDeposit: Value(totalDeposit),
      discount: Value(discount),
      currencyCode: Value(currencyCode),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory RentalOrder.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RentalOrder(
      id: serializer.fromJson<int>(json['id']),
      orderNumber: serializer.fromJson<String>(json['orderNumber']),
      customerId: serializer.fromJson<int>(json['customerId']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      expectedReturnDate:
          serializer.fromJson<DateTime>(json['expectedReturnDate']),
      status: serializer.fromJson<String>(json['status']),
      estimatedRentalCharge:
          serializer.fromJson<double>(json['estimatedRentalCharge']),
      totalDeposit: serializer.fromJson<double>(json['totalDeposit']),
      discount: serializer.fromJson<double>(json['discount']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'orderNumber': serializer.toJson<String>(orderNumber),
      'customerId': serializer.toJson<int>(customerId),
      'startDate': serializer.toJson<DateTime>(startDate),
      'expectedReturnDate': serializer.toJson<DateTime>(expectedReturnDate),
      'status': serializer.toJson<String>(status),
      'estimatedRentalCharge': serializer.toJson<double>(estimatedRentalCharge),
      'totalDeposit': serializer.toJson<double>(totalDeposit),
      'discount': serializer.toJson<double>(discount),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  RentalOrder copyWith(
          {int? id,
          String? orderNumber,
          int? customerId,
          DateTime? startDate,
          DateTime? expectedReturnDate,
          String? status,
          double? estimatedRentalCharge,
          double? totalDeposit,
          double? discount,
          String? currencyCode,
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      RentalOrder(
        id: id ?? this.id,
        orderNumber: orderNumber ?? this.orderNumber,
        customerId: customerId ?? this.customerId,
        startDate: startDate ?? this.startDate,
        expectedReturnDate: expectedReturnDate ?? this.expectedReturnDate,
        status: status ?? this.status,
        estimatedRentalCharge:
            estimatedRentalCharge ?? this.estimatedRentalCharge,
        totalDeposit: totalDeposit ?? this.totalDeposit,
        discount: discount ?? this.discount,
        currencyCode: currencyCode ?? this.currencyCode,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  RentalOrder copyWithCompanion(RentalOrdersCompanion data) {
    return RentalOrder(
      id: data.id.present ? data.id.value : this.id,
      orderNumber:
          data.orderNumber.present ? data.orderNumber.value : this.orderNumber,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      expectedReturnDate: data.expectedReturnDate.present
          ? data.expectedReturnDate.value
          : this.expectedReturnDate,
      status: data.status.present ? data.status.value : this.status,
      estimatedRentalCharge: data.estimatedRentalCharge.present
          ? data.estimatedRentalCharge.value
          : this.estimatedRentalCharge,
      totalDeposit: data.totalDeposit.present
          ? data.totalDeposit.value
          : this.totalDeposit,
      discount: data.discount.present ? data.discount.value : this.discount,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RentalOrder(')
          ..write('id: $id, ')
          ..write('orderNumber: $orderNumber, ')
          ..write('customerId: $customerId, ')
          ..write('startDate: $startDate, ')
          ..write('expectedReturnDate: $expectedReturnDate, ')
          ..write('status: $status, ')
          ..write('estimatedRentalCharge: $estimatedRentalCharge, ')
          ..write('totalDeposit: $totalDeposit, ')
          ..write('discount: $discount, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      orderNumber,
      customerId,
      startDate,
      expectedReturnDate,
      status,
      estimatedRentalCharge,
      totalDeposit,
      discount,
      currencyCode,
      notes,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RentalOrder &&
          other.id == this.id &&
          other.orderNumber == this.orderNumber &&
          other.customerId == this.customerId &&
          other.startDate == this.startDate &&
          other.expectedReturnDate == this.expectedReturnDate &&
          other.status == this.status &&
          other.estimatedRentalCharge == this.estimatedRentalCharge &&
          other.totalDeposit == this.totalDeposit &&
          other.discount == this.discount &&
          other.currencyCode == this.currencyCode &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class RentalOrdersCompanion extends UpdateCompanion<RentalOrder> {
  final Value<int> id;
  final Value<String> orderNumber;
  final Value<int> customerId;
  final Value<DateTime> startDate;
  final Value<DateTime> expectedReturnDate;
  final Value<String> status;
  final Value<double> estimatedRentalCharge;
  final Value<double> totalDeposit;
  final Value<double> discount;
  final Value<String> currencyCode;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const RentalOrdersCompanion({
    this.id = const Value.absent(),
    this.orderNumber = const Value.absent(),
    this.customerId = const Value.absent(),
    this.startDate = const Value.absent(),
    this.expectedReturnDate = const Value.absent(),
    this.status = const Value.absent(),
    this.estimatedRentalCharge = const Value.absent(),
    this.totalDeposit = const Value.absent(),
    this.discount = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  RentalOrdersCompanion.insert({
    this.id = const Value.absent(),
    required String orderNumber,
    required int customerId,
    required DateTime startDate,
    required DateTime expectedReturnDate,
    this.status = const Value.absent(),
    this.estimatedRentalCharge = const Value.absent(),
    this.totalDeposit = const Value.absent(),
    this.discount = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : orderNumber = Value(orderNumber),
        customerId = Value(customerId),
        startDate = Value(startDate),
        expectedReturnDate = Value(expectedReturnDate);
  static Insertable<RentalOrder> custom({
    Expression<int>? id,
    Expression<String>? orderNumber,
    Expression<int>? customerId,
    Expression<DateTime>? startDate,
    Expression<DateTime>? expectedReturnDate,
    Expression<String>? status,
    Expression<double>? estimatedRentalCharge,
    Expression<double>? totalDeposit,
    Expression<double>? discount,
    Expression<String>? currencyCode,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orderNumber != null) 'order_number': orderNumber,
      if (customerId != null) 'customer_id': customerId,
      if (startDate != null) 'start_date': startDate,
      if (expectedReturnDate != null)
        'expected_return_date': expectedReturnDate,
      if (status != null) 'status': status,
      if (estimatedRentalCharge != null)
        'estimated_rental_charge': estimatedRentalCharge,
      if (totalDeposit != null) 'total_deposit': totalDeposit,
      if (discount != null) 'discount': discount,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  RentalOrdersCompanion copyWith(
      {Value<int>? id,
      Value<String>? orderNumber,
      Value<int>? customerId,
      Value<DateTime>? startDate,
      Value<DateTime>? expectedReturnDate,
      Value<String>? status,
      Value<double>? estimatedRentalCharge,
      Value<double>? totalDeposit,
      Value<double>? discount,
      Value<String>? currencyCode,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return RentalOrdersCompanion(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      customerId: customerId ?? this.customerId,
      startDate: startDate ?? this.startDate,
      expectedReturnDate: expectedReturnDate ?? this.expectedReturnDate,
      status: status ?? this.status,
      estimatedRentalCharge:
          estimatedRentalCharge ?? this.estimatedRentalCharge,
      totalDeposit: totalDeposit ?? this.totalDeposit,
      discount: discount ?? this.discount,
      currencyCode: currencyCode ?? this.currencyCode,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (orderNumber.present) {
      map['order_number'] = Variable<String>(orderNumber.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<int>(customerId.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (expectedReturnDate.present) {
      map['expected_return_date'] =
          Variable<DateTime>(expectedReturnDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (estimatedRentalCharge.present) {
      map['estimated_rental_charge'] =
          Variable<double>(estimatedRentalCharge.value);
    }
    if (totalDeposit.present) {
      map['total_deposit'] = Variable<double>(totalDeposit.value);
    }
    if (discount.present) {
      map['discount'] = Variable<double>(discount.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RentalOrdersCompanion(')
          ..write('id: $id, ')
          ..write('orderNumber: $orderNumber, ')
          ..write('customerId: $customerId, ')
          ..write('startDate: $startDate, ')
          ..write('expectedReturnDate: $expectedReturnDate, ')
          ..write('status: $status, ')
          ..write('estimatedRentalCharge: $estimatedRentalCharge, ')
          ..write('totalDeposit: $totalDeposit, ')
          ..write('discount: $discount, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $RentalItemsTable extends RentalItems
    with TableInfo<$RentalItemsTable, RentalItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RentalItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _rentalOrderIdMeta =
      const VerificationMeta('rentalOrderId');
  @override
  late final GeneratedColumn<int> rentalOrderId = GeneratedColumn<int>(
      'rental_order_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES rental_orders (id) ON DELETE CASCADE'));
  static const VerificationMeta _equipmentIdMeta =
      const VerificationMeta('equipmentId');
  @override
  late final GeneratedColumn<int> equipmentId = GeneratedColumn<int>(
      'equipment_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES equipment (id)'));
  static const VerificationMeta _quantityMeta =
      const VerificationMeta('quantity');
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
      'quantity', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _returnedQuantityMeta =
      const VerificationMeta('returnedQuantity');
  @override
  late final GeneratedColumn<int> returnedQuantity = GeneratedColumn<int>(
      'returned_quantity', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _rentalPriceSnapshotMeta =
      const VerificationMeta('rentalPriceSnapshot');
  @override
  late final GeneratedColumn<double> rentalPriceSnapshot =
      GeneratedColumn<double>('rental_price_snapshot', aliasedName, false,
          type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _pricingUnitSnapshotMeta =
      const VerificationMeta('pricingUnitSnapshot');
  @override
  late final GeneratedColumn<String> pricingUnitSnapshot =
      GeneratedColumn<String>('pricing_unit_snapshot', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _depositSnapshotMeta =
      const VerificationMeta('depositSnapshot');
  @override
  late final GeneratedColumn<double> depositSnapshot = GeneratedColumn<double>(
      'deposit_snapshot', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        rentalOrderId,
        equipmentId,
        quantity,
        returnedQuantity,
        rentalPriceSnapshot,
        pricingUnitSnapshot,
        depositSnapshot,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rental_items';
  @override
  VerificationContext validateIntegrity(Insertable<RentalItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('rental_order_id')) {
      context.handle(
          _rentalOrderIdMeta,
          rentalOrderId.isAcceptableOrUnknown(
              data['rental_order_id']!, _rentalOrderIdMeta));
    } else if (isInserting) {
      context.missing(_rentalOrderIdMeta);
    }
    if (data.containsKey('equipment_id')) {
      context.handle(
          _equipmentIdMeta,
          equipmentId.isAcceptableOrUnknown(
              data['equipment_id']!, _equipmentIdMeta));
    } else if (isInserting) {
      context.missing(_equipmentIdMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(_quantityMeta,
          quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta));
    }
    if (data.containsKey('returned_quantity')) {
      context.handle(
          _returnedQuantityMeta,
          returnedQuantity.isAcceptableOrUnknown(
              data['returned_quantity']!, _returnedQuantityMeta));
    }
    if (data.containsKey('rental_price_snapshot')) {
      context.handle(
          _rentalPriceSnapshotMeta,
          rentalPriceSnapshot.isAcceptableOrUnknown(
              data['rental_price_snapshot']!, _rentalPriceSnapshotMeta));
    } else if (isInserting) {
      context.missing(_rentalPriceSnapshotMeta);
    }
    if (data.containsKey('pricing_unit_snapshot')) {
      context.handle(
          _pricingUnitSnapshotMeta,
          pricingUnitSnapshot.isAcceptableOrUnknown(
              data['pricing_unit_snapshot']!, _pricingUnitSnapshotMeta));
    } else if (isInserting) {
      context.missing(_pricingUnitSnapshotMeta);
    }
    if (data.containsKey('deposit_snapshot')) {
      context.handle(
          _depositSnapshotMeta,
          depositSnapshot.isAcceptableOrUnknown(
              data['deposit_snapshot']!, _depositSnapshotMeta));
    } else if (isInserting) {
      context.missing(_depositSnapshotMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RentalItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RentalItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      rentalOrderId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rental_order_id'])!,
      equipmentId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}equipment_id'])!,
      quantity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quantity'])!,
      returnedQuantity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}returned_quantity'])!,
      rentalPriceSnapshot: attachedDatabase.typeMapping.read(
          DriftSqlType.double,
          data['${effectivePrefix}rental_price_snapshot'])!,
      pricingUnitSnapshot: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}pricing_unit_snapshot'])!,
      depositSnapshot: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}deposit_snapshot'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $RentalItemsTable createAlias(String alias) {
    return $RentalItemsTable(attachedDatabase, alias);
  }
}

class RentalItem extends DataClass implements Insertable<RentalItem> {
  final int id;
  final int rentalOrderId;
  final int equipmentId;
  final int quantity;
  final int returnedQuantity;
  final double rentalPriceSnapshot;
  final String pricingUnitSnapshot;
  final double depositSnapshot;
  final DateTime createdAt;
  const RentalItem(
      {required this.id,
      required this.rentalOrderId,
      required this.equipmentId,
      required this.quantity,
      required this.returnedQuantity,
      required this.rentalPriceSnapshot,
      required this.pricingUnitSnapshot,
      required this.depositSnapshot,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['rental_order_id'] = Variable<int>(rentalOrderId);
    map['equipment_id'] = Variable<int>(equipmentId);
    map['quantity'] = Variable<int>(quantity);
    map['returned_quantity'] = Variable<int>(returnedQuantity);
    map['rental_price_snapshot'] = Variable<double>(rentalPriceSnapshot);
    map['pricing_unit_snapshot'] = Variable<String>(pricingUnitSnapshot);
    map['deposit_snapshot'] = Variable<double>(depositSnapshot);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RentalItemsCompanion toCompanion(bool nullToAbsent) {
    return RentalItemsCompanion(
      id: Value(id),
      rentalOrderId: Value(rentalOrderId),
      equipmentId: Value(equipmentId),
      quantity: Value(quantity),
      returnedQuantity: Value(returnedQuantity),
      rentalPriceSnapshot: Value(rentalPriceSnapshot),
      pricingUnitSnapshot: Value(pricingUnitSnapshot),
      depositSnapshot: Value(depositSnapshot),
      createdAt: Value(createdAt),
    );
  }

  factory RentalItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RentalItem(
      id: serializer.fromJson<int>(json['id']),
      rentalOrderId: serializer.fromJson<int>(json['rentalOrderId']),
      equipmentId: serializer.fromJson<int>(json['equipmentId']),
      quantity: serializer.fromJson<int>(json['quantity']),
      returnedQuantity: serializer.fromJson<int>(json['returnedQuantity']),
      rentalPriceSnapshot:
          serializer.fromJson<double>(json['rentalPriceSnapshot']),
      pricingUnitSnapshot:
          serializer.fromJson<String>(json['pricingUnitSnapshot']),
      depositSnapshot: serializer.fromJson<double>(json['depositSnapshot']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'rentalOrderId': serializer.toJson<int>(rentalOrderId),
      'equipmentId': serializer.toJson<int>(equipmentId),
      'quantity': serializer.toJson<int>(quantity),
      'returnedQuantity': serializer.toJson<int>(returnedQuantity),
      'rentalPriceSnapshot': serializer.toJson<double>(rentalPriceSnapshot),
      'pricingUnitSnapshot': serializer.toJson<String>(pricingUnitSnapshot),
      'depositSnapshot': serializer.toJson<double>(depositSnapshot),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RentalItem copyWith(
          {int? id,
          int? rentalOrderId,
          int? equipmentId,
          int? quantity,
          int? returnedQuantity,
          double? rentalPriceSnapshot,
          String? pricingUnitSnapshot,
          double? depositSnapshot,
          DateTime? createdAt}) =>
      RentalItem(
        id: id ?? this.id,
        rentalOrderId: rentalOrderId ?? this.rentalOrderId,
        equipmentId: equipmentId ?? this.equipmentId,
        quantity: quantity ?? this.quantity,
        returnedQuantity: returnedQuantity ?? this.returnedQuantity,
        rentalPriceSnapshot: rentalPriceSnapshot ?? this.rentalPriceSnapshot,
        pricingUnitSnapshot: pricingUnitSnapshot ?? this.pricingUnitSnapshot,
        depositSnapshot: depositSnapshot ?? this.depositSnapshot,
        createdAt: createdAt ?? this.createdAt,
      );
  RentalItem copyWithCompanion(RentalItemsCompanion data) {
    return RentalItem(
      id: data.id.present ? data.id.value : this.id,
      rentalOrderId: data.rentalOrderId.present
          ? data.rentalOrderId.value
          : this.rentalOrderId,
      equipmentId:
          data.equipmentId.present ? data.equipmentId.value : this.equipmentId,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      returnedQuantity: data.returnedQuantity.present
          ? data.returnedQuantity.value
          : this.returnedQuantity,
      rentalPriceSnapshot: data.rentalPriceSnapshot.present
          ? data.rentalPriceSnapshot.value
          : this.rentalPriceSnapshot,
      pricingUnitSnapshot: data.pricingUnitSnapshot.present
          ? data.pricingUnitSnapshot.value
          : this.pricingUnitSnapshot,
      depositSnapshot: data.depositSnapshot.present
          ? data.depositSnapshot.value
          : this.depositSnapshot,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RentalItem(')
          ..write('id: $id, ')
          ..write('rentalOrderId: $rentalOrderId, ')
          ..write('equipmentId: $equipmentId, ')
          ..write('quantity: $quantity, ')
          ..write('returnedQuantity: $returnedQuantity, ')
          ..write('rentalPriceSnapshot: $rentalPriceSnapshot, ')
          ..write('pricingUnitSnapshot: $pricingUnitSnapshot, ')
          ..write('depositSnapshot: $depositSnapshot, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      rentalOrderId,
      equipmentId,
      quantity,
      returnedQuantity,
      rentalPriceSnapshot,
      pricingUnitSnapshot,
      depositSnapshot,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RentalItem &&
          other.id == this.id &&
          other.rentalOrderId == this.rentalOrderId &&
          other.equipmentId == this.equipmentId &&
          other.quantity == this.quantity &&
          other.returnedQuantity == this.returnedQuantity &&
          other.rentalPriceSnapshot == this.rentalPriceSnapshot &&
          other.pricingUnitSnapshot == this.pricingUnitSnapshot &&
          other.depositSnapshot == this.depositSnapshot &&
          other.createdAt == this.createdAt);
}

class RentalItemsCompanion extends UpdateCompanion<RentalItem> {
  final Value<int> id;
  final Value<int> rentalOrderId;
  final Value<int> equipmentId;
  final Value<int> quantity;
  final Value<int> returnedQuantity;
  final Value<double> rentalPriceSnapshot;
  final Value<String> pricingUnitSnapshot;
  final Value<double> depositSnapshot;
  final Value<DateTime> createdAt;
  const RentalItemsCompanion({
    this.id = const Value.absent(),
    this.rentalOrderId = const Value.absent(),
    this.equipmentId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.returnedQuantity = const Value.absent(),
    this.rentalPriceSnapshot = const Value.absent(),
    this.pricingUnitSnapshot = const Value.absent(),
    this.depositSnapshot = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  RentalItemsCompanion.insert({
    this.id = const Value.absent(),
    required int rentalOrderId,
    required int equipmentId,
    this.quantity = const Value.absent(),
    this.returnedQuantity = const Value.absent(),
    required double rentalPriceSnapshot,
    required String pricingUnitSnapshot,
    required double depositSnapshot,
    this.createdAt = const Value.absent(),
  })  : rentalOrderId = Value(rentalOrderId),
        equipmentId = Value(equipmentId),
        rentalPriceSnapshot = Value(rentalPriceSnapshot),
        pricingUnitSnapshot = Value(pricingUnitSnapshot),
        depositSnapshot = Value(depositSnapshot);
  static Insertable<RentalItem> custom({
    Expression<int>? id,
    Expression<int>? rentalOrderId,
    Expression<int>? equipmentId,
    Expression<int>? quantity,
    Expression<int>? returnedQuantity,
    Expression<double>? rentalPriceSnapshot,
    Expression<String>? pricingUnitSnapshot,
    Expression<double>? depositSnapshot,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (rentalOrderId != null) 'rental_order_id': rentalOrderId,
      if (equipmentId != null) 'equipment_id': equipmentId,
      if (quantity != null) 'quantity': quantity,
      if (returnedQuantity != null) 'returned_quantity': returnedQuantity,
      if (rentalPriceSnapshot != null)
        'rental_price_snapshot': rentalPriceSnapshot,
      if (pricingUnitSnapshot != null)
        'pricing_unit_snapshot': pricingUnitSnapshot,
      if (depositSnapshot != null) 'deposit_snapshot': depositSnapshot,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  RentalItemsCompanion copyWith(
      {Value<int>? id,
      Value<int>? rentalOrderId,
      Value<int>? equipmentId,
      Value<int>? quantity,
      Value<int>? returnedQuantity,
      Value<double>? rentalPriceSnapshot,
      Value<String>? pricingUnitSnapshot,
      Value<double>? depositSnapshot,
      Value<DateTime>? createdAt}) {
    return RentalItemsCompanion(
      id: id ?? this.id,
      rentalOrderId: rentalOrderId ?? this.rentalOrderId,
      equipmentId: equipmentId ?? this.equipmentId,
      quantity: quantity ?? this.quantity,
      returnedQuantity: returnedQuantity ?? this.returnedQuantity,
      rentalPriceSnapshot: rentalPriceSnapshot ?? this.rentalPriceSnapshot,
      pricingUnitSnapshot: pricingUnitSnapshot ?? this.pricingUnitSnapshot,
      depositSnapshot: depositSnapshot ?? this.depositSnapshot,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (rentalOrderId.present) {
      map['rental_order_id'] = Variable<int>(rentalOrderId.value);
    }
    if (equipmentId.present) {
      map['equipment_id'] = Variable<int>(equipmentId.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (returnedQuantity.present) {
      map['returned_quantity'] = Variable<int>(returnedQuantity.value);
    }
    if (rentalPriceSnapshot.present) {
      map['rental_price_snapshot'] =
          Variable<double>(rentalPriceSnapshot.value);
    }
    if (pricingUnitSnapshot.present) {
      map['pricing_unit_snapshot'] =
          Variable<String>(pricingUnitSnapshot.value);
    }
    if (depositSnapshot.present) {
      map['deposit_snapshot'] = Variable<double>(depositSnapshot.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RentalItemsCompanion(')
          ..write('id: $id, ')
          ..write('rentalOrderId: $rentalOrderId, ')
          ..write('equipmentId: $equipmentId, ')
          ..write('quantity: $quantity, ')
          ..write('returnedQuantity: $returnedQuantity, ')
          ..write('rentalPriceSnapshot: $rentalPriceSnapshot, ')
          ..write('pricingUnitSnapshot: $pricingUnitSnapshot, ')
          ..write('depositSnapshot: $depositSnapshot, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $HandoverRecordsTable extends HandoverRecords
    with TableInfo<$HandoverRecordsTable, HandoverRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HandoverRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _rentalOrderIdMeta =
      const VerificationMeta('rentalOrderId');
  @override
  late final GeneratedColumn<int> rentalOrderId = GeneratedColumn<int>(
      'rental_order_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES rental_orders (id) ON DELETE CASCADE'));
  static const VerificationMeta _handoverDateMeta =
      const VerificationMeta('handoverDate');
  @override
  late final GeneratedColumn<DateTime> handoverDate = GeneratedColumn<DateTime>(
      'handover_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _conditionMeta =
      const VerificationMeta('condition');
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
      'condition', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _accessoriesMeta =
      const VerificationMeta('accessories');
  @override
  late final GeneratedColumn<String> accessories = GeneratedColumn<String>(
      'accessories', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        rentalOrderId,
        handoverDate,
        condition,
        accessories,
        notes,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'handover_records';
  @override
  VerificationContext validateIntegrity(Insertable<HandoverRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('rental_order_id')) {
      context.handle(
          _rentalOrderIdMeta,
          rentalOrderId.isAcceptableOrUnknown(
              data['rental_order_id']!, _rentalOrderIdMeta));
    } else if (isInserting) {
      context.missing(_rentalOrderIdMeta);
    }
    if (data.containsKey('handover_date')) {
      context.handle(
          _handoverDateMeta,
          handoverDate.isAcceptableOrUnknown(
              data['handover_date']!, _handoverDateMeta));
    } else if (isInserting) {
      context.missing(_handoverDateMeta);
    }
    if (data.containsKey('condition')) {
      context.handle(_conditionMeta,
          condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta));
    } else if (isInserting) {
      context.missing(_conditionMeta);
    }
    if (data.containsKey('accessories')) {
      context.handle(
          _accessoriesMeta,
          accessories.isAcceptableOrUnknown(
              data['accessories']!, _accessoriesMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HandoverRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HandoverRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      rentalOrderId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rental_order_id'])!,
      handoverDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}handover_date'])!,
      condition: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}condition'])!,
      accessories: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}accessories']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $HandoverRecordsTable createAlias(String alias) {
    return $HandoverRecordsTable(attachedDatabase, alias);
  }
}

class HandoverRecord extends DataClass implements Insertable<HandoverRecord> {
  final int id;
  final int rentalOrderId;
  final DateTime handoverDate;
  final String condition;
  final String? accessories;
  final String? notes;
  final DateTime createdAt;
  const HandoverRecord(
      {required this.id,
      required this.rentalOrderId,
      required this.handoverDate,
      required this.condition,
      this.accessories,
      this.notes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['rental_order_id'] = Variable<int>(rentalOrderId);
    map['handover_date'] = Variable<DateTime>(handoverDate);
    map['condition'] = Variable<String>(condition);
    if (!nullToAbsent || accessories != null) {
      map['accessories'] = Variable<String>(accessories);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  HandoverRecordsCompanion toCompanion(bool nullToAbsent) {
    return HandoverRecordsCompanion(
      id: Value(id),
      rentalOrderId: Value(rentalOrderId),
      handoverDate: Value(handoverDate),
      condition: Value(condition),
      accessories: accessories == null && nullToAbsent
          ? const Value.absent()
          : Value(accessories),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory HandoverRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HandoverRecord(
      id: serializer.fromJson<int>(json['id']),
      rentalOrderId: serializer.fromJson<int>(json['rentalOrderId']),
      handoverDate: serializer.fromJson<DateTime>(json['handoverDate']),
      condition: serializer.fromJson<String>(json['condition']),
      accessories: serializer.fromJson<String?>(json['accessories']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'rentalOrderId': serializer.toJson<int>(rentalOrderId),
      'handoverDate': serializer.toJson<DateTime>(handoverDate),
      'condition': serializer.toJson<String>(condition),
      'accessories': serializer.toJson<String?>(accessories),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  HandoverRecord copyWith(
          {int? id,
          int? rentalOrderId,
          DateTime? handoverDate,
          String? condition,
          Value<String?> accessories = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt}) =>
      HandoverRecord(
        id: id ?? this.id,
        rentalOrderId: rentalOrderId ?? this.rentalOrderId,
        handoverDate: handoverDate ?? this.handoverDate,
        condition: condition ?? this.condition,
        accessories: accessories.present ? accessories.value : this.accessories,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
      );
  HandoverRecord copyWithCompanion(HandoverRecordsCompanion data) {
    return HandoverRecord(
      id: data.id.present ? data.id.value : this.id,
      rentalOrderId: data.rentalOrderId.present
          ? data.rentalOrderId.value
          : this.rentalOrderId,
      handoverDate: data.handoverDate.present
          ? data.handoverDate.value
          : this.handoverDate,
      condition: data.condition.present ? data.condition.value : this.condition,
      accessories:
          data.accessories.present ? data.accessories.value : this.accessories,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HandoverRecord(')
          ..write('id: $id, ')
          ..write('rentalOrderId: $rentalOrderId, ')
          ..write('handoverDate: $handoverDate, ')
          ..write('condition: $condition, ')
          ..write('accessories: $accessories, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, rentalOrderId, handoverDate, condition,
      accessories, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HandoverRecord &&
          other.id == this.id &&
          other.rentalOrderId == this.rentalOrderId &&
          other.handoverDate == this.handoverDate &&
          other.condition == this.condition &&
          other.accessories == this.accessories &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class HandoverRecordsCompanion extends UpdateCompanion<HandoverRecord> {
  final Value<int> id;
  final Value<int> rentalOrderId;
  final Value<DateTime> handoverDate;
  final Value<String> condition;
  final Value<String?> accessories;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const HandoverRecordsCompanion({
    this.id = const Value.absent(),
    this.rentalOrderId = const Value.absent(),
    this.handoverDate = const Value.absent(),
    this.condition = const Value.absent(),
    this.accessories = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  HandoverRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int rentalOrderId,
    required DateTime handoverDate,
    required String condition,
    this.accessories = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : rentalOrderId = Value(rentalOrderId),
        handoverDate = Value(handoverDate),
        condition = Value(condition);
  static Insertable<HandoverRecord> custom({
    Expression<int>? id,
    Expression<int>? rentalOrderId,
    Expression<DateTime>? handoverDate,
    Expression<String>? condition,
    Expression<String>? accessories,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (rentalOrderId != null) 'rental_order_id': rentalOrderId,
      if (handoverDate != null) 'handover_date': handoverDate,
      if (condition != null) 'condition': condition,
      if (accessories != null) 'accessories': accessories,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  HandoverRecordsCompanion copyWith(
      {Value<int>? id,
      Value<int>? rentalOrderId,
      Value<DateTime>? handoverDate,
      Value<String>? condition,
      Value<String?>? accessories,
      Value<String?>? notes,
      Value<DateTime>? createdAt}) {
    return HandoverRecordsCompanion(
      id: id ?? this.id,
      rentalOrderId: rentalOrderId ?? this.rentalOrderId,
      handoverDate: handoverDate ?? this.handoverDate,
      condition: condition ?? this.condition,
      accessories: accessories ?? this.accessories,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (rentalOrderId.present) {
      map['rental_order_id'] = Variable<int>(rentalOrderId.value);
    }
    if (handoverDate.present) {
      map['handover_date'] = Variable<DateTime>(handoverDate.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (accessories.present) {
      map['accessories'] = Variable<String>(accessories.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HandoverRecordsCompanion(')
          ..write('id: $id, ')
          ..write('rentalOrderId: $rentalOrderId, ')
          ..write('handoverDate: $handoverDate, ')
          ..write('condition: $condition, ')
          ..write('accessories: $accessories, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ReturnRecordsTable extends ReturnRecords
    with TableInfo<$ReturnRecordsTable, ReturnRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReturnRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _rentalOrderIdMeta =
      const VerificationMeta('rentalOrderId');
  @override
  late final GeneratedColumn<int> rentalOrderId = GeneratedColumn<int>(
      'rental_order_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES rental_orders (id) ON DELETE CASCADE'));
  static const VerificationMeta _rentalItemIdMeta =
      const VerificationMeta('rentalItemId');
  @override
  late final GeneratedColumn<int> rentalItemId = GeneratedColumn<int>(
      'rental_item_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES rental_items (id) ON DELETE CASCADE'));
  static const VerificationMeta _returnedQuantityMeta =
      const VerificationMeta('returnedQuantity');
  @override
  late final GeneratedColumn<int> returnedQuantity = GeneratedColumn<int>(
      'returned_quantity', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _returnDateMeta =
      const VerificationMeta('returnDate');
  @override
  late final GeneratedColumn<DateTime> returnDate = GeneratedColumn<DateTime>(
      'return_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _conditionMeta =
      const VerificationMeta('condition');
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
      'condition', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _damageDescriptionMeta =
      const VerificationMeta('damageDescription');
  @override
  late final GeneratedColumn<String> damageDescription =
      GeneratedColumn<String>('damage_description', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _missingAccessoriesMeta =
      const VerificationMeta('missingAccessories');
  @override
  late final GeneratedColumn<String> missingAccessories =
      GeneratedColumn<String>('missing_accessories', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        rentalOrderId,
        rentalItemId,
        returnedQuantity,
        returnDate,
        condition,
        damageDescription,
        missingAccessories,
        notes,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'return_records';
  @override
  VerificationContext validateIntegrity(Insertable<ReturnRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('rental_order_id')) {
      context.handle(
          _rentalOrderIdMeta,
          rentalOrderId.isAcceptableOrUnknown(
              data['rental_order_id']!, _rentalOrderIdMeta));
    } else if (isInserting) {
      context.missing(_rentalOrderIdMeta);
    }
    if (data.containsKey('rental_item_id')) {
      context.handle(
          _rentalItemIdMeta,
          rentalItemId.isAcceptableOrUnknown(
              data['rental_item_id']!, _rentalItemIdMeta));
    } else if (isInserting) {
      context.missing(_rentalItemIdMeta);
    }
    if (data.containsKey('returned_quantity')) {
      context.handle(
          _returnedQuantityMeta,
          returnedQuantity.isAcceptableOrUnknown(
              data['returned_quantity']!, _returnedQuantityMeta));
    } else if (isInserting) {
      context.missing(_returnedQuantityMeta);
    }
    if (data.containsKey('return_date')) {
      context.handle(
          _returnDateMeta,
          returnDate.isAcceptableOrUnknown(
              data['return_date']!, _returnDateMeta));
    } else if (isInserting) {
      context.missing(_returnDateMeta);
    }
    if (data.containsKey('condition')) {
      context.handle(_conditionMeta,
          condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta));
    } else if (isInserting) {
      context.missing(_conditionMeta);
    }
    if (data.containsKey('damage_description')) {
      context.handle(
          _damageDescriptionMeta,
          damageDescription.isAcceptableOrUnknown(
              data['damage_description']!, _damageDescriptionMeta));
    }
    if (data.containsKey('missing_accessories')) {
      context.handle(
          _missingAccessoriesMeta,
          missingAccessories.isAcceptableOrUnknown(
              data['missing_accessories']!, _missingAccessoriesMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReturnRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReturnRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      rentalOrderId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rental_order_id'])!,
      rentalItemId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rental_item_id'])!,
      returnedQuantity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}returned_quantity'])!,
      returnDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}return_date'])!,
      condition: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}condition'])!,
      damageDescription: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}damage_description']),
      missingAccessories: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}missing_accessories']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $ReturnRecordsTable createAlias(String alias) {
    return $ReturnRecordsTable(attachedDatabase, alias);
  }
}

class ReturnRecord extends DataClass implements Insertable<ReturnRecord> {
  final int id;
  final int rentalOrderId;
  final int rentalItemId;
  final int returnedQuantity;
  final DateTime returnDate;
  final String condition;
  final String? damageDescription;
  final String? missingAccessories;
  final String? notes;
  final DateTime createdAt;
  const ReturnRecord(
      {required this.id,
      required this.rentalOrderId,
      required this.rentalItemId,
      required this.returnedQuantity,
      required this.returnDate,
      required this.condition,
      this.damageDescription,
      this.missingAccessories,
      this.notes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['rental_order_id'] = Variable<int>(rentalOrderId);
    map['rental_item_id'] = Variable<int>(rentalItemId);
    map['returned_quantity'] = Variable<int>(returnedQuantity);
    map['return_date'] = Variable<DateTime>(returnDate);
    map['condition'] = Variable<String>(condition);
    if (!nullToAbsent || damageDescription != null) {
      map['damage_description'] = Variable<String>(damageDescription);
    }
    if (!nullToAbsent || missingAccessories != null) {
      map['missing_accessories'] = Variable<String>(missingAccessories);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ReturnRecordsCompanion toCompanion(bool nullToAbsent) {
    return ReturnRecordsCompanion(
      id: Value(id),
      rentalOrderId: Value(rentalOrderId),
      rentalItemId: Value(rentalItemId),
      returnedQuantity: Value(returnedQuantity),
      returnDate: Value(returnDate),
      condition: Value(condition),
      damageDescription: damageDescription == null && nullToAbsent
          ? const Value.absent()
          : Value(damageDescription),
      missingAccessories: missingAccessories == null && nullToAbsent
          ? const Value.absent()
          : Value(missingAccessories),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory ReturnRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReturnRecord(
      id: serializer.fromJson<int>(json['id']),
      rentalOrderId: serializer.fromJson<int>(json['rentalOrderId']),
      rentalItemId: serializer.fromJson<int>(json['rentalItemId']),
      returnedQuantity: serializer.fromJson<int>(json['returnedQuantity']),
      returnDate: serializer.fromJson<DateTime>(json['returnDate']),
      condition: serializer.fromJson<String>(json['condition']),
      damageDescription:
          serializer.fromJson<String?>(json['damageDescription']),
      missingAccessories:
          serializer.fromJson<String?>(json['missingAccessories']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'rentalOrderId': serializer.toJson<int>(rentalOrderId),
      'rentalItemId': serializer.toJson<int>(rentalItemId),
      'returnedQuantity': serializer.toJson<int>(returnedQuantity),
      'returnDate': serializer.toJson<DateTime>(returnDate),
      'condition': serializer.toJson<String>(condition),
      'damageDescription': serializer.toJson<String?>(damageDescription),
      'missingAccessories': serializer.toJson<String?>(missingAccessories),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ReturnRecord copyWith(
          {int? id,
          int? rentalOrderId,
          int? rentalItemId,
          int? returnedQuantity,
          DateTime? returnDate,
          String? condition,
          Value<String?> damageDescription = const Value.absent(),
          Value<String?> missingAccessories = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt}) =>
      ReturnRecord(
        id: id ?? this.id,
        rentalOrderId: rentalOrderId ?? this.rentalOrderId,
        rentalItemId: rentalItemId ?? this.rentalItemId,
        returnedQuantity: returnedQuantity ?? this.returnedQuantity,
        returnDate: returnDate ?? this.returnDate,
        condition: condition ?? this.condition,
        damageDescription: damageDescription.present
            ? damageDescription.value
            : this.damageDescription,
        missingAccessories: missingAccessories.present
            ? missingAccessories.value
            : this.missingAccessories,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
      );
  ReturnRecord copyWithCompanion(ReturnRecordsCompanion data) {
    return ReturnRecord(
      id: data.id.present ? data.id.value : this.id,
      rentalOrderId: data.rentalOrderId.present
          ? data.rentalOrderId.value
          : this.rentalOrderId,
      rentalItemId: data.rentalItemId.present
          ? data.rentalItemId.value
          : this.rentalItemId,
      returnedQuantity: data.returnedQuantity.present
          ? data.returnedQuantity.value
          : this.returnedQuantity,
      returnDate:
          data.returnDate.present ? data.returnDate.value : this.returnDate,
      condition: data.condition.present ? data.condition.value : this.condition,
      damageDescription: data.damageDescription.present
          ? data.damageDescription.value
          : this.damageDescription,
      missingAccessories: data.missingAccessories.present
          ? data.missingAccessories.value
          : this.missingAccessories,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReturnRecord(')
          ..write('id: $id, ')
          ..write('rentalOrderId: $rentalOrderId, ')
          ..write('rentalItemId: $rentalItemId, ')
          ..write('returnedQuantity: $returnedQuantity, ')
          ..write('returnDate: $returnDate, ')
          ..write('condition: $condition, ')
          ..write('damageDescription: $damageDescription, ')
          ..write('missingAccessories: $missingAccessories, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      rentalOrderId,
      rentalItemId,
      returnedQuantity,
      returnDate,
      condition,
      damageDescription,
      missingAccessories,
      notes,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReturnRecord &&
          other.id == this.id &&
          other.rentalOrderId == this.rentalOrderId &&
          other.rentalItemId == this.rentalItemId &&
          other.returnedQuantity == this.returnedQuantity &&
          other.returnDate == this.returnDate &&
          other.condition == this.condition &&
          other.damageDescription == this.damageDescription &&
          other.missingAccessories == this.missingAccessories &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class ReturnRecordsCompanion extends UpdateCompanion<ReturnRecord> {
  final Value<int> id;
  final Value<int> rentalOrderId;
  final Value<int> rentalItemId;
  final Value<int> returnedQuantity;
  final Value<DateTime> returnDate;
  final Value<String> condition;
  final Value<String?> damageDescription;
  final Value<String?> missingAccessories;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const ReturnRecordsCompanion({
    this.id = const Value.absent(),
    this.rentalOrderId = const Value.absent(),
    this.rentalItemId = const Value.absent(),
    this.returnedQuantity = const Value.absent(),
    this.returnDate = const Value.absent(),
    this.condition = const Value.absent(),
    this.damageDescription = const Value.absent(),
    this.missingAccessories = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ReturnRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int rentalOrderId,
    required int rentalItemId,
    required int returnedQuantity,
    required DateTime returnDate,
    required String condition,
    this.damageDescription = const Value.absent(),
    this.missingAccessories = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : rentalOrderId = Value(rentalOrderId),
        rentalItemId = Value(rentalItemId),
        returnedQuantity = Value(returnedQuantity),
        returnDate = Value(returnDate),
        condition = Value(condition);
  static Insertable<ReturnRecord> custom({
    Expression<int>? id,
    Expression<int>? rentalOrderId,
    Expression<int>? rentalItemId,
    Expression<int>? returnedQuantity,
    Expression<DateTime>? returnDate,
    Expression<String>? condition,
    Expression<String>? damageDescription,
    Expression<String>? missingAccessories,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (rentalOrderId != null) 'rental_order_id': rentalOrderId,
      if (rentalItemId != null) 'rental_item_id': rentalItemId,
      if (returnedQuantity != null) 'returned_quantity': returnedQuantity,
      if (returnDate != null) 'return_date': returnDate,
      if (condition != null) 'condition': condition,
      if (damageDescription != null) 'damage_description': damageDescription,
      if (missingAccessories != null) 'missing_accessories': missingAccessories,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ReturnRecordsCompanion copyWith(
      {Value<int>? id,
      Value<int>? rentalOrderId,
      Value<int>? rentalItemId,
      Value<int>? returnedQuantity,
      Value<DateTime>? returnDate,
      Value<String>? condition,
      Value<String?>? damageDescription,
      Value<String?>? missingAccessories,
      Value<String?>? notes,
      Value<DateTime>? createdAt}) {
    return ReturnRecordsCompanion(
      id: id ?? this.id,
      rentalOrderId: rentalOrderId ?? this.rentalOrderId,
      rentalItemId: rentalItemId ?? this.rentalItemId,
      returnedQuantity: returnedQuantity ?? this.returnedQuantity,
      returnDate: returnDate ?? this.returnDate,
      condition: condition ?? this.condition,
      damageDescription: damageDescription ?? this.damageDescription,
      missingAccessories: missingAccessories ?? this.missingAccessories,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (rentalOrderId.present) {
      map['rental_order_id'] = Variable<int>(rentalOrderId.value);
    }
    if (rentalItemId.present) {
      map['rental_item_id'] = Variable<int>(rentalItemId.value);
    }
    if (returnedQuantity.present) {
      map['returned_quantity'] = Variable<int>(returnedQuantity.value);
    }
    if (returnDate.present) {
      map['return_date'] = Variable<DateTime>(returnDate.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (damageDescription.present) {
      map['damage_description'] = Variable<String>(damageDescription.value);
    }
    if (missingAccessories.present) {
      map['missing_accessories'] = Variable<String>(missingAccessories.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReturnRecordsCompanion(')
          ..write('id: $id, ')
          ..write('rentalOrderId: $rentalOrderId, ')
          ..write('rentalItemId: $rentalItemId, ')
          ..write('returnedQuantity: $returnedQuantity, ')
          ..write('returnDate: $returnDate, ')
          ..write('condition: $condition, ')
          ..write('damageDescription: $damageDescription, ')
          ..write('missingAccessories: $missingAccessories, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FinancialTransactionsTable extends FinancialTransactions
    with TableInfo<$FinancialTransactionsTable, FinancialTransaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinancialTransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _rentalOrderIdMeta =
      const VerificationMeta('rentalOrderId');
  @override
  late final GeneratedColumn<int> rentalOrderId = GeneratedColumn<int>(
      'rental_order_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES rental_orders (id) ON DELETE CASCADE'));
  static const VerificationMeta _transactionTypeMeta =
      const VerificationMeta('transactionType');
  @override
  late final GeneratedColumn<String> transactionType = GeneratedColumn<String>(
      'transaction_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _transactionDateMeta =
      const VerificationMeta('transactionDate');
  @override
  late final GeneratedColumn<DateTime> transactionDate =
      GeneratedColumn<DateTime>('transaction_date', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _paymentMethodMeta =
      const VerificationMeta('paymentMethod');
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
      'payment_method', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _referenceMeta =
      const VerificationMeta('reference');
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
      'reference', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        rentalOrderId,
        transactionType,
        amount,
        transactionDate,
        paymentMethod,
        reference,
        note,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'financial_transactions';
  @override
  VerificationContext validateIntegrity(
      Insertable<FinancialTransaction> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('rental_order_id')) {
      context.handle(
          _rentalOrderIdMeta,
          rentalOrderId.isAcceptableOrUnknown(
              data['rental_order_id']!, _rentalOrderIdMeta));
    } else if (isInserting) {
      context.missing(_rentalOrderIdMeta);
    }
    if (data.containsKey('transaction_type')) {
      context.handle(
          _transactionTypeMeta,
          transactionType.isAcceptableOrUnknown(
              data['transaction_type']!, _transactionTypeMeta));
    } else if (isInserting) {
      context.missing(_transactionTypeMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('transaction_date')) {
      context.handle(
          _transactionDateMeta,
          transactionDate.isAcceptableOrUnknown(
              data['transaction_date']!, _transactionDateMeta));
    } else if (isInserting) {
      context.missing(_transactionDateMeta);
    }
    if (data.containsKey('payment_method')) {
      context.handle(
          _paymentMethodMeta,
          paymentMethod.isAcceptableOrUnknown(
              data['payment_method']!, _paymentMethodMeta));
    }
    if (data.containsKey('reference')) {
      context.handle(_referenceMeta,
          reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinancialTransaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinancialTransaction(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      rentalOrderId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rental_order_id'])!,
      transactionType: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}transaction_type'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      transactionDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}transaction_date'])!,
      paymentMethod: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_method']),
      reference: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reference']),
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $FinancialTransactionsTable createAlias(String alias) {
    return $FinancialTransactionsTable(attachedDatabase, alias);
  }
}

class FinancialTransaction extends DataClass
    implements Insertable<FinancialTransaction> {
  final int id;
  final int rentalOrderId;
  final String transactionType;
  final double amount;
  final DateTime transactionDate;
  final String? paymentMethod;
  final String? reference;
  final String? note;
  final DateTime createdAt;
  const FinancialTransaction(
      {required this.id,
      required this.rentalOrderId,
      required this.transactionType,
      required this.amount,
      required this.transactionDate,
      this.paymentMethod,
      this.reference,
      this.note,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['rental_order_id'] = Variable<int>(rentalOrderId);
    map['transaction_type'] = Variable<String>(transactionType);
    map['amount'] = Variable<double>(amount);
    map['transaction_date'] = Variable<DateTime>(transactionDate);
    if (!nullToAbsent || paymentMethod != null) {
      map['payment_method'] = Variable<String>(paymentMethod);
    }
    if (!nullToAbsent || reference != null) {
      map['reference'] = Variable<String>(reference);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FinancialTransactionsCompanion toCompanion(bool nullToAbsent) {
    return FinancialTransactionsCompanion(
      id: Value(id),
      rentalOrderId: Value(rentalOrderId),
      transactionType: Value(transactionType),
      amount: Value(amount),
      transactionDate: Value(transactionDate),
      paymentMethod: paymentMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentMethod),
      reference: reference == null && nullToAbsent
          ? const Value.absent()
          : Value(reference),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory FinancialTransaction.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinancialTransaction(
      id: serializer.fromJson<int>(json['id']),
      rentalOrderId: serializer.fromJson<int>(json['rentalOrderId']),
      transactionType: serializer.fromJson<String>(json['transactionType']),
      amount: serializer.fromJson<double>(json['amount']),
      transactionDate: serializer.fromJson<DateTime>(json['transactionDate']),
      paymentMethod: serializer.fromJson<String?>(json['paymentMethod']),
      reference: serializer.fromJson<String?>(json['reference']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'rentalOrderId': serializer.toJson<int>(rentalOrderId),
      'transactionType': serializer.toJson<String>(transactionType),
      'amount': serializer.toJson<double>(amount),
      'transactionDate': serializer.toJson<DateTime>(transactionDate),
      'paymentMethod': serializer.toJson<String?>(paymentMethod),
      'reference': serializer.toJson<String?>(reference),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FinancialTransaction copyWith(
          {int? id,
          int? rentalOrderId,
          String? transactionType,
          double? amount,
          DateTime? transactionDate,
          Value<String?> paymentMethod = const Value.absent(),
          Value<String?> reference = const Value.absent(),
          Value<String?> note = const Value.absent(),
          DateTime? createdAt}) =>
      FinancialTransaction(
        id: id ?? this.id,
        rentalOrderId: rentalOrderId ?? this.rentalOrderId,
        transactionType: transactionType ?? this.transactionType,
        amount: amount ?? this.amount,
        transactionDate: transactionDate ?? this.transactionDate,
        paymentMethod:
            paymentMethod.present ? paymentMethod.value : this.paymentMethod,
        reference: reference.present ? reference.value : this.reference,
        note: note.present ? note.value : this.note,
        createdAt: createdAt ?? this.createdAt,
      );
  FinancialTransaction copyWithCompanion(FinancialTransactionsCompanion data) {
    return FinancialTransaction(
      id: data.id.present ? data.id.value : this.id,
      rentalOrderId: data.rentalOrderId.present
          ? data.rentalOrderId.value
          : this.rentalOrderId,
      transactionType: data.transactionType.present
          ? data.transactionType.value
          : this.transactionType,
      amount: data.amount.present ? data.amount.value : this.amount,
      transactionDate: data.transactionDate.present
          ? data.transactionDate.value
          : this.transactionDate,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      reference: data.reference.present ? data.reference.value : this.reference,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinancialTransaction(')
          ..write('id: $id, ')
          ..write('rentalOrderId: $rentalOrderId, ')
          ..write('transactionType: $transactionType, ')
          ..write('amount: $amount, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('reference: $reference, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, rentalOrderId, transactionType, amount,
      transactionDate, paymentMethod, reference, note, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinancialTransaction &&
          other.id == this.id &&
          other.rentalOrderId == this.rentalOrderId &&
          other.transactionType == this.transactionType &&
          other.amount == this.amount &&
          other.transactionDate == this.transactionDate &&
          other.paymentMethod == this.paymentMethod &&
          other.reference == this.reference &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class FinancialTransactionsCompanion
    extends UpdateCompanion<FinancialTransaction> {
  final Value<int> id;
  final Value<int> rentalOrderId;
  final Value<String> transactionType;
  final Value<double> amount;
  final Value<DateTime> transactionDate;
  final Value<String?> paymentMethod;
  final Value<String?> reference;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  const FinancialTransactionsCompanion({
    this.id = const Value.absent(),
    this.rentalOrderId = const Value.absent(),
    this.transactionType = const Value.absent(),
    this.amount = const Value.absent(),
    this.transactionDate = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.reference = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FinancialTransactionsCompanion.insert({
    this.id = const Value.absent(),
    required int rentalOrderId,
    required String transactionType,
    required double amount,
    required DateTime transactionDate,
    this.paymentMethod = const Value.absent(),
    this.reference = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : rentalOrderId = Value(rentalOrderId),
        transactionType = Value(transactionType),
        amount = Value(amount),
        transactionDate = Value(transactionDate);
  static Insertable<FinancialTransaction> custom({
    Expression<int>? id,
    Expression<int>? rentalOrderId,
    Expression<String>? transactionType,
    Expression<double>? amount,
    Expression<DateTime>? transactionDate,
    Expression<String>? paymentMethod,
    Expression<String>? reference,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (rentalOrderId != null) 'rental_order_id': rentalOrderId,
      if (transactionType != null) 'transaction_type': transactionType,
      if (amount != null) 'amount': amount,
      if (transactionDate != null) 'transaction_date': transactionDate,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (reference != null) 'reference': reference,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FinancialTransactionsCompanion copyWith(
      {Value<int>? id,
      Value<int>? rentalOrderId,
      Value<String>? transactionType,
      Value<double>? amount,
      Value<DateTime>? transactionDate,
      Value<String?>? paymentMethod,
      Value<String?>? reference,
      Value<String?>? note,
      Value<DateTime>? createdAt}) {
    return FinancialTransactionsCompanion(
      id: id ?? this.id,
      rentalOrderId: rentalOrderId ?? this.rentalOrderId,
      transactionType: transactionType ?? this.transactionType,
      amount: amount ?? this.amount,
      transactionDate: transactionDate ?? this.transactionDate,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      reference: reference ?? this.reference,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (rentalOrderId.present) {
      map['rental_order_id'] = Variable<int>(rentalOrderId.value);
    }
    if (transactionType.present) {
      map['transaction_type'] = Variable<String>(transactionType.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (transactionDate.present) {
      map['transaction_date'] = Variable<DateTime>(transactionDate.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinancialTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('rentalOrderId: $rentalOrderId, ')
          ..write('transactionType: $transactionType, ')
          ..write('amount: $amount, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('reference: $reference, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _businessNameMeta =
      const VerificationMeta('businessName');
  @override
  late final GeneratedColumn<String> businessName = GeneratedColumn<String>(
      'business_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('BirchVault Studio'));
  static const VerificationMeta _businessPhoneMeta =
      const VerificationMeta('businessPhone');
  @override
  late final GeneratedColumn<String> businessPhone = GeneratedColumn<String>(
      'business_phone', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _businessEmailMeta =
      const VerificationMeta('businessEmail');
  @override
  late final GeneratedColumn<String> businessEmail = GeneratedColumn<String>(
      'business_email', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _currencyCodeMeta =
      const VerificationMeta('currencyCode');
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
      'currency_code', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('USD'));
  static const VerificationMeta _defaultReminderDaysMeta =
      const VerificationMeta('defaultReminderDays');
  @override
  late final GeneratedColumn<int> defaultReminderDays = GeneratedColumn<int>(
      'default_reminder_days', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _notificationEnabledMeta =
      const VerificationMeta('notificationEnabled');
  @override
  late final GeneratedColumn<bool> notificationEnabled = GeneratedColumn<bool>(
      'notification_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("notification_enabled" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _themeModeMeta =
      const VerificationMeta('themeMode');
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
      'theme_mode', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('system'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        businessName,
        businessPhone,
        businessEmail,
        currencyCode,
        defaultReminderDays,
        notificationEnabled,
        themeMode
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(Insertable<AppSetting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('business_name')) {
      context.handle(
          _businessNameMeta,
          businessName.isAcceptableOrUnknown(
              data['business_name']!, _businessNameMeta));
    }
    if (data.containsKey('business_phone')) {
      context.handle(
          _businessPhoneMeta,
          businessPhone.isAcceptableOrUnknown(
              data['business_phone']!, _businessPhoneMeta));
    }
    if (data.containsKey('business_email')) {
      context.handle(
          _businessEmailMeta,
          businessEmail.isAcceptableOrUnknown(
              data['business_email']!, _businessEmailMeta));
    }
    if (data.containsKey('currency_code')) {
      context.handle(
          _currencyCodeMeta,
          currencyCode.isAcceptableOrUnknown(
              data['currency_code']!, _currencyCodeMeta));
    }
    if (data.containsKey('default_reminder_days')) {
      context.handle(
          _defaultReminderDaysMeta,
          defaultReminderDays.isAcceptableOrUnknown(
              data['default_reminder_days']!, _defaultReminderDaysMeta));
    }
    if (data.containsKey('notification_enabled')) {
      context.handle(
          _notificationEnabledMeta,
          notificationEnabled.isAcceptableOrUnknown(
              data['notification_enabled']!, _notificationEnabledMeta));
    }
    if (data.containsKey('theme_mode')) {
      context.handle(_themeModeMeta,
          themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      businessName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}business_name'])!,
      businessPhone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}business_phone']),
      businessEmail: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}business_email']),
      currencyCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency_code'])!,
      defaultReminderDays: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}default_reminder_days'])!,
      notificationEnabled: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}notification_enabled'])!,
      themeMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}theme_mode'])!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int id;
  final String businessName;
  final String? businessPhone;
  final String? businessEmail;
  final String currencyCode;
  final int defaultReminderDays;
  final bool notificationEnabled;
  final String themeMode;
  const AppSetting(
      {required this.id,
      required this.businessName,
      this.businessPhone,
      this.businessEmail,
      required this.currencyCode,
      required this.defaultReminderDays,
      required this.notificationEnabled,
      required this.themeMode});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['business_name'] = Variable<String>(businessName);
    if (!nullToAbsent || businessPhone != null) {
      map['business_phone'] = Variable<String>(businessPhone);
    }
    if (!nullToAbsent || businessEmail != null) {
      map['business_email'] = Variable<String>(businessEmail);
    }
    map['currency_code'] = Variable<String>(currencyCode);
    map['default_reminder_days'] = Variable<int>(defaultReminderDays);
    map['notification_enabled'] = Variable<bool>(notificationEnabled);
    map['theme_mode'] = Variable<String>(themeMode);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      businessName: Value(businessName),
      businessPhone: businessPhone == null && nullToAbsent
          ? const Value.absent()
          : Value(businessPhone),
      businessEmail: businessEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(businessEmail),
      currencyCode: Value(currencyCode),
      defaultReminderDays: Value(defaultReminderDays),
      notificationEnabled: Value(notificationEnabled),
      themeMode: Value(themeMode),
    );
  }

  factory AppSetting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      businessName: serializer.fromJson<String>(json['businessName']),
      businessPhone: serializer.fromJson<String?>(json['businessPhone']),
      businessEmail: serializer.fromJson<String?>(json['businessEmail']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      defaultReminderDays:
          serializer.fromJson<int>(json['defaultReminderDays']),
      notificationEnabled:
          serializer.fromJson<bool>(json['notificationEnabled']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'businessName': serializer.toJson<String>(businessName),
      'businessPhone': serializer.toJson<String?>(businessPhone),
      'businessEmail': serializer.toJson<String?>(businessEmail),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'defaultReminderDays': serializer.toJson<int>(defaultReminderDays),
      'notificationEnabled': serializer.toJson<bool>(notificationEnabled),
      'themeMode': serializer.toJson<String>(themeMode),
    };
  }

  AppSetting copyWith(
          {int? id,
          String? businessName,
          Value<String?> businessPhone = const Value.absent(),
          Value<String?> businessEmail = const Value.absent(),
          String? currencyCode,
          int? defaultReminderDays,
          bool? notificationEnabled,
          String? themeMode}) =>
      AppSetting(
        id: id ?? this.id,
        businessName: businessName ?? this.businessName,
        businessPhone:
            businessPhone.present ? businessPhone.value : this.businessPhone,
        businessEmail:
            businessEmail.present ? businessEmail.value : this.businessEmail,
        currencyCode: currencyCode ?? this.currencyCode,
        defaultReminderDays: defaultReminderDays ?? this.defaultReminderDays,
        notificationEnabled: notificationEnabled ?? this.notificationEnabled,
        themeMode: themeMode ?? this.themeMode,
      );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      businessName: data.businessName.present
          ? data.businessName.value
          : this.businessName,
      businessPhone: data.businessPhone.present
          ? data.businessPhone.value
          : this.businessPhone,
      businessEmail: data.businessEmail.present
          ? data.businessEmail.value
          : this.businessEmail,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      defaultReminderDays: data.defaultReminderDays.present
          ? data.defaultReminderDays.value
          : this.defaultReminderDays,
      notificationEnabled: data.notificationEnabled.present
          ? data.notificationEnabled.value
          : this.notificationEnabled,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('businessName: $businessName, ')
          ..write('businessPhone: $businessPhone, ')
          ..write('businessEmail: $businessEmail, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('defaultReminderDays: $defaultReminderDays, ')
          ..write('notificationEnabled: $notificationEnabled, ')
          ..write('themeMode: $themeMode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      businessName,
      businessPhone,
      businessEmail,
      currencyCode,
      defaultReminderDays,
      notificationEnabled,
      themeMode);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.businessName == this.businessName &&
          other.businessPhone == this.businessPhone &&
          other.businessEmail == this.businessEmail &&
          other.currencyCode == this.currencyCode &&
          other.defaultReminderDays == this.defaultReminderDays &&
          other.notificationEnabled == this.notificationEnabled &&
          other.themeMode == this.themeMode);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<String> businessName;
  final Value<String?> businessPhone;
  final Value<String?> businessEmail;
  final Value<String> currencyCode;
  final Value<int> defaultReminderDays;
  final Value<bool> notificationEnabled;
  final Value<String> themeMode;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.businessName = const Value.absent(),
    this.businessPhone = const Value.absent(),
    this.businessEmail = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.defaultReminderDays = const Value.absent(),
    this.notificationEnabled = const Value.absent(),
    this.themeMode = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.businessName = const Value.absent(),
    this.businessPhone = const Value.absent(),
    this.businessEmail = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.defaultReminderDays = const Value.absent(),
    this.notificationEnabled = const Value.absent(),
    this.themeMode = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<String>? businessName,
    Expression<String>? businessPhone,
    Expression<String>? businessEmail,
    Expression<String>? currencyCode,
    Expression<int>? defaultReminderDays,
    Expression<bool>? notificationEnabled,
    Expression<String>? themeMode,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (businessName != null) 'business_name': businessName,
      if (businessPhone != null) 'business_phone': businessPhone,
      if (businessEmail != null) 'business_email': businessEmail,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (defaultReminderDays != null)
        'default_reminder_days': defaultReminderDays,
      if (notificationEnabled != null)
        'notification_enabled': notificationEnabled,
      if (themeMode != null) 'theme_mode': themeMode,
    });
  }

  AppSettingsCompanion copyWith(
      {Value<int>? id,
      Value<String>? businessName,
      Value<String?>? businessPhone,
      Value<String?>? businessEmail,
      Value<String>? currencyCode,
      Value<int>? defaultReminderDays,
      Value<bool>? notificationEnabled,
      Value<String>? themeMode}) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      businessName: businessName ?? this.businessName,
      businessPhone: businessPhone ?? this.businessPhone,
      businessEmail: businessEmail ?? this.businessEmail,
      currencyCode: currencyCode ?? this.currencyCode,
      defaultReminderDays: defaultReminderDays ?? this.defaultReminderDays,
      notificationEnabled: notificationEnabled ?? this.notificationEnabled,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (businessName.present) {
      map['business_name'] = Variable<String>(businessName.value);
    }
    if (businessPhone.present) {
      map['business_phone'] = Variable<String>(businessPhone.value);
    }
    if (businessEmail.present) {
      map['business_email'] = Variable<String>(businessEmail.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (defaultReminderDays.present) {
      map['default_reminder_days'] = Variable<int>(defaultReminderDays.value);
    }
    if (notificationEnabled.present) {
      map['notification_enabled'] = Variable<bool>(notificationEnabled.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('businessName: $businessName, ')
          ..write('businessPhone: $businessPhone, ')
          ..write('businessEmail: $businessEmail, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('defaultReminderDays: $defaultReminderDays, ')
          ..write('notificationEnabled: $notificationEnabled, ')
          ..write('themeMode: $themeMode')
          ..write(')'))
        .toString();
  }
}

abstract class _$RentalDatabase extends GeneratedDatabase {
  _$RentalDatabase(QueryExecutor e) : super(e);
  $RentalDatabaseManager get managers => $RentalDatabaseManager(this);
  late final $EquipmentCategoriesTable equipmentCategories =
      $EquipmentCategoriesTable(this);
  late final $EquipmentTable equipment = $EquipmentTable(this);
  late final $CustomersTable customers = $CustomersTable(this);
  late final $RentalOrdersTable rentalOrders = $RentalOrdersTable(this);
  late final $RentalItemsTable rentalItems = $RentalItemsTable(this);
  late final $HandoverRecordsTable handoverRecords =
      $HandoverRecordsTable(this);
  late final $ReturnRecordsTable returnRecords = $ReturnRecordsTable(this);
  late final $FinancialTransactionsTable financialTransactions =
      $FinancialTransactionsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        equipmentCategories,
        equipment,
        customers,
        rentalOrders,
        rentalItems,
        handoverRecords,
        returnRecords,
        financialTransactions,
        appSettings
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('rental_orders',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('rental_items', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('rental_orders',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('handover_records', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('rental_orders',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('return_records', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('rental_items',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('return_records', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('rental_orders',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('financial_transactions', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$EquipmentCategoriesTableCreateCompanionBuilder
    = EquipmentCategoriesCompanion Function({
  Value<int> id,
  required String name,
  Value<bool> isCustom,
  Value<DateTime> createdAt,
});
typedef $$EquipmentCategoriesTableUpdateCompanionBuilder
    = EquipmentCategoriesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<bool> isCustom,
  Value<DateTime> createdAt,
});

final class $$EquipmentCategoriesTableReferences extends BaseReferences<
    _$RentalDatabase, $EquipmentCategoriesTable, EquipmentCategory> {
  $$EquipmentCategoriesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$EquipmentTable, List<EquipmentData>>
      _equipmentRefsTable(_$RentalDatabase db) =>
          MultiTypedResultKey.fromTable(db.equipment,
              aliasName: $_aliasNameGenerator(
                  db.equipmentCategories.id, db.equipment.categoryId));

  $$EquipmentTableProcessedTableManager get equipmentRefs {
    final manager = $$EquipmentTableTableManager($_db, $_db.equipment)
        .filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_equipmentRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$EquipmentCategoriesTableFilterComposer
    extends Composer<_$RentalDatabase, $EquipmentCategoriesTable> {
  $$EquipmentCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCustom => $composableBuilder(
      column: $table.isCustom, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> equipmentRefs(
      Expression<bool> Function($$EquipmentTableFilterComposer f) f) {
    final $$EquipmentTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.equipment,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EquipmentTableFilterComposer(
              $db: $db,
              $table: $db.equipment,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EquipmentCategoriesTableOrderingComposer
    extends Composer<_$RentalDatabase, $EquipmentCategoriesTable> {
  $$EquipmentCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCustom => $composableBuilder(
      column: $table.isCustom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$EquipmentCategoriesTableAnnotationComposer
    extends Composer<_$RentalDatabase, $EquipmentCategoriesTable> {
  $$EquipmentCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> equipmentRefs<T extends Object>(
      Expression<T> Function($$EquipmentTableAnnotationComposer a) f) {
    final $$EquipmentTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.equipment,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EquipmentTableAnnotationComposer(
              $db: $db,
              $table: $db.equipment,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EquipmentCategoriesTableTableManager extends RootTableManager<
    _$RentalDatabase,
    $EquipmentCategoriesTable,
    EquipmentCategory,
    $$EquipmentCategoriesTableFilterComposer,
    $$EquipmentCategoriesTableOrderingComposer,
    $$EquipmentCategoriesTableAnnotationComposer,
    $$EquipmentCategoriesTableCreateCompanionBuilder,
    $$EquipmentCategoriesTableUpdateCompanionBuilder,
    (EquipmentCategory, $$EquipmentCategoriesTableReferences),
    EquipmentCategory,
    PrefetchHooks Function({bool equipmentRefs})> {
  $$EquipmentCategoriesTableTableManager(
      _$RentalDatabase db, $EquipmentCategoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EquipmentCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EquipmentCategoriesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EquipmentCategoriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<bool> isCustom = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              EquipmentCategoriesCompanion(
            id: id,
            name: name,
            isCustom: isCustom,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<bool> isCustom = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              EquipmentCategoriesCompanion.insert(
            id: id,
            name: name,
            isCustom: isCustom,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$EquipmentCategoriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({equipmentRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (equipmentRefs) db.equipment],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (equipmentRefs)
                    await $_getPrefetchedData<EquipmentCategory,
                            $EquipmentCategoriesTable, EquipmentData>(
                        currentTable: table,
                        referencedTable: $$EquipmentCategoriesTableReferences
                            ._equipmentRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$EquipmentCategoriesTableReferences(db, table, p0)
                                .equipmentRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.categoryId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$EquipmentCategoriesTableProcessedTableManager = ProcessedTableManager<
    _$RentalDatabase,
    $EquipmentCategoriesTable,
    EquipmentCategory,
    $$EquipmentCategoriesTableFilterComposer,
    $$EquipmentCategoriesTableOrderingComposer,
    $$EquipmentCategoriesTableAnnotationComposer,
    $$EquipmentCategoriesTableCreateCompanionBuilder,
    $$EquipmentCategoriesTableUpdateCompanionBuilder,
    (EquipmentCategory, $$EquipmentCategoriesTableReferences),
    EquipmentCategory,
    PrefetchHooks Function({bool equipmentRefs})>;
typedef $$EquipmentTableCreateCompanionBuilder = EquipmentCompanion Function({
  Value<int> id,
  required String name,
  required String assetCode,
  Value<String?> serialNumber,
  required int categoryId,
  Value<String?> brand,
  Value<String?> model,
  Value<String?> description,
  Value<int> totalQuantity,
  Value<double> rentalPrice,
  Value<String> pricingUnit,
  Value<double> depositAmount,
  Value<DateTime?> purchaseDate,
  Value<String?> storageLocation,
  Value<String> condition,
  Value<String?> photoPath,
  Value<String> status,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$EquipmentTableUpdateCompanionBuilder = EquipmentCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> assetCode,
  Value<String?> serialNumber,
  Value<int> categoryId,
  Value<String?> brand,
  Value<String?> model,
  Value<String?> description,
  Value<int> totalQuantity,
  Value<double> rentalPrice,
  Value<String> pricingUnit,
  Value<double> depositAmount,
  Value<DateTime?> purchaseDate,
  Value<String?> storageLocation,
  Value<String> condition,
  Value<String?> photoPath,
  Value<String> status,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$EquipmentTableReferences
    extends BaseReferences<_$RentalDatabase, $EquipmentTable, EquipmentData> {
  $$EquipmentTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EquipmentCategoriesTable _categoryIdTable(_$RentalDatabase db) =>
      db.equipmentCategories.createAlias($_aliasNameGenerator(
          db.equipment.categoryId, db.equipmentCategories.id));

  $$EquipmentCategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager =
        $$EquipmentCategoriesTableTableManager($_db, $_db.equipmentCategories)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$RentalItemsTable, List<RentalItem>>
      _rentalItemsRefsTable(_$RentalDatabase db) =>
          MultiTypedResultKey.fromTable(db.rentalItems,
              aliasName: $_aliasNameGenerator(
                  db.equipment.id, db.rentalItems.equipmentId));

  $$RentalItemsTableProcessedTableManager get rentalItemsRefs {
    final manager = $$RentalItemsTableTableManager($_db, $_db.rentalItems)
        .filter((f) => f.equipmentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_rentalItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$EquipmentTableFilterComposer
    extends Composer<_$RentalDatabase, $EquipmentTable> {
  $$EquipmentTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get assetCode => $composableBuilder(
      column: $table.assetCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serialNumber => $composableBuilder(
      column: $table.serialNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get brand => $composableBuilder(
      column: $table.brand, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get model => $composableBuilder(
      column: $table.model, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalQuantity => $composableBuilder(
      column: $table.totalQuantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get rentalPrice => $composableBuilder(
      column: $table.rentalPrice, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pricingUnit => $composableBuilder(
      column: $table.pricingUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get depositAmount => $composableBuilder(
      column: $table.depositAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get purchaseDate => $composableBuilder(
      column: $table.purchaseDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get storageLocation => $composableBuilder(
      column: $table.storageLocation,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get condition => $composableBuilder(
      column: $table.condition, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get photoPath => $composableBuilder(
      column: $table.photoPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$EquipmentCategoriesTableFilterComposer get categoryId {
    final $$EquipmentCategoriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.equipmentCategories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EquipmentCategoriesTableFilterComposer(
              $db: $db,
              $table: $db.equipmentCategories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> rentalItemsRefs(
      Expression<bool> Function($$RentalItemsTableFilterComposer f) f) {
    final $$RentalItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.rentalItems,
        getReferencedColumn: (t) => t.equipmentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalItemsTableFilterComposer(
              $db: $db,
              $table: $db.rentalItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EquipmentTableOrderingComposer
    extends Composer<_$RentalDatabase, $EquipmentTable> {
  $$EquipmentTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get assetCode => $composableBuilder(
      column: $table.assetCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serialNumber => $composableBuilder(
      column: $table.serialNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get brand => $composableBuilder(
      column: $table.brand, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get model => $composableBuilder(
      column: $table.model, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalQuantity => $composableBuilder(
      column: $table.totalQuantity,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get rentalPrice => $composableBuilder(
      column: $table.rentalPrice, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pricingUnit => $composableBuilder(
      column: $table.pricingUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get depositAmount => $composableBuilder(
      column: $table.depositAmount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get purchaseDate => $composableBuilder(
      column: $table.purchaseDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get storageLocation => $composableBuilder(
      column: $table.storageLocation,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get condition => $composableBuilder(
      column: $table.condition, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get photoPath => $composableBuilder(
      column: $table.photoPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$EquipmentCategoriesTableOrderingComposer get categoryId {
    final $$EquipmentCategoriesTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.categoryId,
            referencedTable: $db.equipmentCategories,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$EquipmentCategoriesTableOrderingComposer(
                  $db: $db,
                  $table: $db.equipmentCategories,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$EquipmentTableAnnotationComposer
    extends Composer<_$RentalDatabase, $EquipmentTable> {
  $$EquipmentTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get assetCode =>
      $composableBuilder(column: $table.assetCode, builder: (column) => column);

  GeneratedColumn<String> get serialNumber => $composableBuilder(
      column: $table.serialNumber, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<int> get totalQuantity => $composableBuilder(
      column: $table.totalQuantity, builder: (column) => column);

  GeneratedColumn<double> get rentalPrice => $composableBuilder(
      column: $table.rentalPrice, builder: (column) => column);

  GeneratedColumn<String> get pricingUnit => $composableBuilder(
      column: $table.pricingUnit, builder: (column) => column);

  GeneratedColumn<double> get depositAmount => $composableBuilder(
      column: $table.depositAmount, builder: (column) => column);

  GeneratedColumn<DateTime> get purchaseDate => $composableBuilder(
      column: $table.purchaseDate, builder: (column) => column);

  GeneratedColumn<String> get storageLocation => $composableBuilder(
      column: $table.storageLocation, builder: (column) => column);

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$EquipmentCategoriesTableAnnotationComposer get categoryId {
    final $$EquipmentCategoriesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.categoryId,
            referencedTable: $db.equipmentCategories,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$EquipmentCategoriesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.equipmentCategories,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<T> rentalItemsRefs<T extends Object>(
      Expression<T> Function($$RentalItemsTableAnnotationComposer a) f) {
    final $$RentalItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.rentalItems,
        getReferencedColumn: (t) => t.equipmentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.rentalItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EquipmentTableTableManager extends RootTableManager<
    _$RentalDatabase,
    $EquipmentTable,
    EquipmentData,
    $$EquipmentTableFilterComposer,
    $$EquipmentTableOrderingComposer,
    $$EquipmentTableAnnotationComposer,
    $$EquipmentTableCreateCompanionBuilder,
    $$EquipmentTableUpdateCompanionBuilder,
    (EquipmentData, $$EquipmentTableReferences),
    EquipmentData,
    PrefetchHooks Function({bool categoryId, bool rentalItemsRefs})> {
  $$EquipmentTableTableManager(_$RentalDatabase db, $EquipmentTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EquipmentTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EquipmentTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EquipmentTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> assetCode = const Value.absent(),
            Value<String?> serialNumber = const Value.absent(),
            Value<int> categoryId = const Value.absent(),
            Value<String?> brand = const Value.absent(),
            Value<String?> model = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<int> totalQuantity = const Value.absent(),
            Value<double> rentalPrice = const Value.absent(),
            Value<String> pricingUnit = const Value.absent(),
            Value<double> depositAmount = const Value.absent(),
            Value<DateTime?> purchaseDate = const Value.absent(),
            Value<String?> storageLocation = const Value.absent(),
            Value<String> condition = const Value.absent(),
            Value<String?> photoPath = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              EquipmentCompanion(
            id: id,
            name: name,
            assetCode: assetCode,
            serialNumber: serialNumber,
            categoryId: categoryId,
            brand: brand,
            model: model,
            description: description,
            totalQuantity: totalQuantity,
            rentalPrice: rentalPrice,
            pricingUnit: pricingUnit,
            depositAmount: depositAmount,
            purchaseDate: purchaseDate,
            storageLocation: storageLocation,
            condition: condition,
            photoPath: photoPath,
            status: status,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String assetCode,
            Value<String?> serialNumber = const Value.absent(),
            required int categoryId,
            Value<String?> brand = const Value.absent(),
            Value<String?> model = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<int> totalQuantity = const Value.absent(),
            Value<double> rentalPrice = const Value.absent(),
            Value<String> pricingUnit = const Value.absent(),
            Value<double> depositAmount = const Value.absent(),
            Value<DateTime?> purchaseDate = const Value.absent(),
            Value<String?> storageLocation = const Value.absent(),
            Value<String> condition = const Value.absent(),
            Value<String?> photoPath = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              EquipmentCompanion.insert(
            id: id,
            name: name,
            assetCode: assetCode,
            serialNumber: serialNumber,
            categoryId: categoryId,
            brand: brand,
            model: model,
            description: description,
            totalQuantity: totalQuantity,
            rentalPrice: rentalPrice,
            pricingUnit: pricingUnit,
            depositAmount: depositAmount,
            purchaseDate: purchaseDate,
            storageLocation: storageLocation,
            condition: condition,
            photoPath: photoPath,
            status: status,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$EquipmentTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {categoryId = false, rentalItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (rentalItemsRefs) db.rentalItems],
              addJoins: <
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
                      dynamic>>(state) {
                if (categoryId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.categoryId,
                    referencedTable:
                        $$EquipmentTableReferences._categoryIdTable(db),
                    referencedColumn:
                        $$EquipmentTableReferences._categoryIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (rentalItemsRefs)
                    await $_getPrefetchedData<EquipmentData, $EquipmentTable,
                            RentalItem>(
                        currentTable: table,
                        referencedTable: $$EquipmentTableReferences
                            ._rentalItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$EquipmentTableReferences(db, table, p0)
                                .rentalItemsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.equipmentId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$EquipmentTableProcessedTableManager = ProcessedTableManager<
    _$RentalDatabase,
    $EquipmentTable,
    EquipmentData,
    $$EquipmentTableFilterComposer,
    $$EquipmentTableOrderingComposer,
    $$EquipmentTableAnnotationComposer,
    $$EquipmentTableCreateCompanionBuilder,
    $$EquipmentTableUpdateCompanionBuilder,
    (EquipmentData, $$EquipmentTableReferences),
    EquipmentData,
    PrefetchHooks Function({bool categoryId, bool rentalItemsRefs})>;
typedef $$CustomersTableCreateCompanionBuilder = CustomersCompanion Function({
  Value<int> id,
  required String name,
  required String phoneNumber,
  Value<String?> email,
  Value<String?> address,
  Value<String?> identificationReference,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$CustomersTableUpdateCompanionBuilder = CustomersCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> phoneNumber,
  Value<String?> email,
  Value<String?> address,
  Value<String?> identificationReference,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$CustomersTableReferences
    extends BaseReferences<_$RentalDatabase, $CustomersTable, Customer> {
  $$CustomersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RentalOrdersTable, List<RentalOrder>>
      _rentalOrdersRefsTable(_$RentalDatabase db) =>
          MultiTypedResultKey.fromTable(db.rentalOrders,
              aliasName: $_aliasNameGenerator(
                  db.customers.id, db.rentalOrders.customerId));

  $$RentalOrdersTableProcessedTableManager get rentalOrdersRefs {
    final manager = $$RentalOrdersTableTableManager($_db, $_db.rentalOrders)
        .filter((f) => f.customerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_rentalOrdersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CustomersTableFilterComposer
    extends Composer<_$RentalDatabase, $CustomersTable> {
  $$CustomersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phoneNumber => $composableBuilder(
      column: $table.phoneNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get identificationReference => $composableBuilder(
      column: $table.identificationReference,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> rentalOrdersRefs(
      Expression<bool> Function($$RentalOrdersTableFilterComposer f) f) {
    final $$RentalOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.customerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableFilterComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CustomersTableOrderingComposer
    extends Composer<_$RentalDatabase, $CustomersTable> {
  $$CustomersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
      column: $table.phoneNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get identificationReference => $composableBuilder(
      column: $table.identificationReference,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CustomersTableAnnotationComposer
    extends Composer<_$RentalDatabase, $CustomersTable> {
  $$CustomersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
      column: $table.phoneNumber, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get identificationReference => $composableBuilder(
      column: $table.identificationReference, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> rentalOrdersRefs<T extends Object>(
      Expression<T> Function($$RentalOrdersTableAnnotationComposer a) f) {
    final $$RentalOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.customerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CustomersTableTableManager extends RootTableManager<
    _$RentalDatabase,
    $CustomersTable,
    Customer,
    $$CustomersTableFilterComposer,
    $$CustomersTableOrderingComposer,
    $$CustomersTableAnnotationComposer,
    $$CustomersTableCreateCompanionBuilder,
    $$CustomersTableUpdateCompanionBuilder,
    (Customer, $$CustomersTableReferences),
    Customer,
    PrefetchHooks Function({bool rentalOrdersRefs})> {
  $$CustomersTableTableManager(_$RentalDatabase db, $CustomersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> phoneNumber = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> identificationReference = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              CustomersCompanion(
            id: id,
            name: name,
            phoneNumber: phoneNumber,
            email: email,
            address: address,
            identificationReference: identificationReference,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String phoneNumber,
            Value<String?> email = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> identificationReference = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              CustomersCompanion.insert(
            id: id,
            name: name,
            phoneNumber: phoneNumber,
            email: email,
            address: address,
            identificationReference: identificationReference,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$CustomersTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({rentalOrdersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (rentalOrdersRefs) db.rentalOrders],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (rentalOrdersRefs)
                    await $_getPrefetchedData<Customer, $CustomersTable,
                            RentalOrder>(
                        currentTable: table,
                        referencedTable: $$CustomersTableReferences
                            ._rentalOrdersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CustomersTableReferences(db, table, p0)
                                .rentalOrdersRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.customerId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$CustomersTableProcessedTableManager = ProcessedTableManager<
    _$RentalDatabase,
    $CustomersTable,
    Customer,
    $$CustomersTableFilterComposer,
    $$CustomersTableOrderingComposer,
    $$CustomersTableAnnotationComposer,
    $$CustomersTableCreateCompanionBuilder,
    $$CustomersTableUpdateCompanionBuilder,
    (Customer, $$CustomersTableReferences),
    Customer,
    PrefetchHooks Function({bool rentalOrdersRefs})>;
typedef $$RentalOrdersTableCreateCompanionBuilder = RentalOrdersCompanion
    Function({
  Value<int> id,
  required String orderNumber,
  required int customerId,
  required DateTime startDate,
  required DateTime expectedReturnDate,
  Value<String> status,
  Value<double> estimatedRentalCharge,
  Value<double> totalDeposit,
  Value<double> discount,
  Value<String> currencyCode,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$RentalOrdersTableUpdateCompanionBuilder = RentalOrdersCompanion
    Function({
  Value<int> id,
  Value<String> orderNumber,
  Value<int> customerId,
  Value<DateTime> startDate,
  Value<DateTime> expectedReturnDate,
  Value<String> status,
  Value<double> estimatedRentalCharge,
  Value<double> totalDeposit,
  Value<double> discount,
  Value<String> currencyCode,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$RentalOrdersTableReferences
    extends BaseReferences<_$RentalDatabase, $RentalOrdersTable, RentalOrder> {
  $$RentalOrdersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CustomersTable _customerIdTable(_$RentalDatabase db) =>
      db.customers.createAlias(
          $_aliasNameGenerator(db.rentalOrders.customerId, db.customers.id));

  $$CustomersTableProcessedTableManager get customerId {
    final $_column = $_itemColumn<int>('customer_id')!;

    final manager = $$CustomersTableTableManager($_db, $_db.customers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$RentalItemsTable, List<RentalItem>>
      _rentalItemsRefsTable(_$RentalDatabase db) =>
          MultiTypedResultKey.fromTable(db.rentalItems,
              aliasName: $_aliasNameGenerator(
                  db.rentalOrders.id, db.rentalItems.rentalOrderId));

  $$RentalItemsTableProcessedTableManager get rentalItemsRefs {
    final manager = $$RentalItemsTableTableManager($_db, $_db.rentalItems)
        .filter((f) => f.rentalOrderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_rentalItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$HandoverRecordsTable, List<HandoverRecord>>
      _handoverRecordsRefsTable(_$RentalDatabase db) =>
          MultiTypedResultKey.fromTable(db.handoverRecords,
              aliasName: $_aliasNameGenerator(
                  db.rentalOrders.id, db.handoverRecords.rentalOrderId));

  $$HandoverRecordsTableProcessedTableManager get handoverRecordsRefs {
    final manager = $$HandoverRecordsTableTableManager(
            $_db, $_db.handoverRecords)
        .filter((f) => f.rentalOrderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_handoverRecordsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ReturnRecordsTable, List<ReturnRecord>>
      _returnRecordsRefsTable(_$RentalDatabase db) =>
          MultiTypedResultKey.fromTable(db.returnRecords,
              aliasName: $_aliasNameGenerator(
                  db.rentalOrders.id, db.returnRecords.rentalOrderId));

  $$ReturnRecordsTableProcessedTableManager get returnRecordsRefs {
    final manager = $$ReturnRecordsTableTableManager($_db, $_db.returnRecords)
        .filter((f) => f.rentalOrderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_returnRecordsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$FinancialTransactionsTable,
      List<FinancialTransaction>> _financialTransactionsRefsTable(
          _$RentalDatabase db) =>
      MultiTypedResultKey.fromTable(db.financialTransactions,
          aliasName: $_aliasNameGenerator(
              db.rentalOrders.id, db.financialTransactions.rentalOrderId));

  $$FinancialTransactionsTableProcessedTableManager
      get financialTransactionsRefs {
    final manager = $$FinancialTransactionsTableTableManager(
            $_db, $_db.financialTransactions)
        .filter((f) => f.rentalOrderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_financialTransactionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$RentalOrdersTableFilterComposer
    extends Composer<_$RentalDatabase, $RentalOrdersTable> {
  $$RentalOrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get orderNumber => $composableBuilder(
      column: $table.orderNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get expectedReturnDate => $composableBuilder(
      column: $table.expectedReturnDate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get estimatedRentalCharge => $composableBuilder(
      column: $table.estimatedRentalCharge,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalDeposit => $composableBuilder(
      column: $table.totalDeposit, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get discount => $composableBuilder(
      column: $table.discount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currencyCode => $composableBuilder(
      column: $table.currencyCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.customerId,
        referencedTable: $db.customers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CustomersTableFilterComposer(
              $db: $db,
              $table: $db.customers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> rentalItemsRefs(
      Expression<bool> Function($$RentalItemsTableFilterComposer f) f) {
    final $$RentalItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.rentalItems,
        getReferencedColumn: (t) => t.rentalOrderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalItemsTableFilterComposer(
              $db: $db,
              $table: $db.rentalItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> handoverRecordsRefs(
      Expression<bool> Function($$HandoverRecordsTableFilterComposer f) f) {
    final $$HandoverRecordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.handoverRecords,
        getReferencedColumn: (t) => t.rentalOrderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$HandoverRecordsTableFilterComposer(
              $db: $db,
              $table: $db.handoverRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> returnRecordsRefs(
      Expression<bool> Function($$ReturnRecordsTableFilterComposer f) f) {
    final $$ReturnRecordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.returnRecords,
        getReferencedColumn: (t) => t.rentalOrderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReturnRecordsTableFilterComposer(
              $db: $db,
              $table: $db.returnRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> financialTransactionsRefs(
      Expression<bool> Function($$FinancialTransactionsTableFilterComposer f)
          f) {
    final $$FinancialTransactionsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.financialTransactions,
            getReferencedColumn: (t) => t.rentalOrderId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FinancialTransactionsTableFilterComposer(
                  $db: $db,
                  $table: $db.financialTransactions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$RentalOrdersTableOrderingComposer
    extends Composer<_$RentalDatabase, $RentalOrdersTable> {
  $$RentalOrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get orderNumber => $composableBuilder(
      column: $table.orderNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get expectedReturnDate => $composableBuilder(
      column: $table.expectedReturnDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get estimatedRentalCharge => $composableBuilder(
      column: $table.estimatedRentalCharge,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalDeposit => $composableBuilder(
      column: $table.totalDeposit,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get discount => $composableBuilder(
      column: $table.discount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currencyCode => $composableBuilder(
      column: $table.currencyCode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.customerId,
        referencedTable: $db.customers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CustomersTableOrderingComposer(
              $db: $db,
              $table: $db.customers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RentalOrdersTableAnnotationComposer
    extends Composer<_$RentalDatabase, $RentalOrdersTable> {
  $$RentalOrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orderNumber => $composableBuilder(
      column: $table.orderNumber, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get expectedReturnDate => $composableBuilder(
      column: $table.expectedReturnDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get estimatedRentalCharge => $composableBuilder(
      column: $table.estimatedRentalCharge, builder: (column) => column);

  GeneratedColumn<double> get totalDeposit => $composableBuilder(
      column: $table.totalDeposit, builder: (column) => column);

  GeneratedColumn<double> get discount =>
      $composableBuilder(column: $table.discount, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
      column: $table.currencyCode, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.customerId,
        referencedTable: $db.customers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CustomersTableAnnotationComposer(
              $db: $db,
              $table: $db.customers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> rentalItemsRefs<T extends Object>(
      Expression<T> Function($$RentalItemsTableAnnotationComposer a) f) {
    final $$RentalItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.rentalItems,
        getReferencedColumn: (t) => t.rentalOrderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.rentalItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> handoverRecordsRefs<T extends Object>(
      Expression<T> Function($$HandoverRecordsTableAnnotationComposer a) f) {
    final $$HandoverRecordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.handoverRecords,
        getReferencedColumn: (t) => t.rentalOrderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$HandoverRecordsTableAnnotationComposer(
              $db: $db,
              $table: $db.handoverRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> returnRecordsRefs<T extends Object>(
      Expression<T> Function($$ReturnRecordsTableAnnotationComposer a) f) {
    final $$ReturnRecordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.returnRecords,
        getReferencedColumn: (t) => t.rentalOrderId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReturnRecordsTableAnnotationComposer(
              $db: $db,
              $table: $db.returnRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> financialTransactionsRefs<T extends Object>(
      Expression<T> Function($$FinancialTransactionsTableAnnotationComposer a)
          f) {
    final $$FinancialTransactionsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.financialTransactions,
            getReferencedColumn: (t) => t.rentalOrderId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FinancialTransactionsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.financialTransactions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$RentalOrdersTableTableManager extends RootTableManager<
    _$RentalDatabase,
    $RentalOrdersTable,
    RentalOrder,
    $$RentalOrdersTableFilterComposer,
    $$RentalOrdersTableOrderingComposer,
    $$RentalOrdersTableAnnotationComposer,
    $$RentalOrdersTableCreateCompanionBuilder,
    $$RentalOrdersTableUpdateCompanionBuilder,
    (RentalOrder, $$RentalOrdersTableReferences),
    RentalOrder,
    PrefetchHooks Function(
        {bool customerId,
        bool rentalItemsRefs,
        bool handoverRecordsRefs,
        bool returnRecordsRefs,
        bool financialTransactionsRefs})> {
  $$RentalOrdersTableTableManager(_$RentalDatabase db, $RentalOrdersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RentalOrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RentalOrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RentalOrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> orderNumber = const Value.absent(),
            Value<int> customerId = const Value.absent(),
            Value<DateTime> startDate = const Value.absent(),
            Value<DateTime> expectedReturnDate = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<double> estimatedRentalCharge = const Value.absent(),
            Value<double> totalDeposit = const Value.absent(),
            Value<double> discount = const Value.absent(),
            Value<String> currencyCode = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              RentalOrdersCompanion(
            id: id,
            orderNumber: orderNumber,
            customerId: customerId,
            startDate: startDate,
            expectedReturnDate: expectedReturnDate,
            status: status,
            estimatedRentalCharge: estimatedRentalCharge,
            totalDeposit: totalDeposit,
            discount: discount,
            currencyCode: currencyCode,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String orderNumber,
            required int customerId,
            required DateTime startDate,
            required DateTime expectedReturnDate,
            Value<String> status = const Value.absent(),
            Value<double> estimatedRentalCharge = const Value.absent(),
            Value<double> totalDeposit = const Value.absent(),
            Value<double> discount = const Value.absent(),
            Value<String> currencyCode = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              RentalOrdersCompanion.insert(
            id: id,
            orderNumber: orderNumber,
            customerId: customerId,
            startDate: startDate,
            expectedReturnDate: expectedReturnDate,
            status: status,
            estimatedRentalCharge: estimatedRentalCharge,
            totalDeposit: totalDeposit,
            discount: discount,
            currencyCode: currencyCode,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$RentalOrdersTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {customerId = false,
              rentalItemsRefs = false,
              handoverRecordsRefs = false,
              returnRecordsRefs = false,
              financialTransactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (rentalItemsRefs) db.rentalItems,
                if (handoverRecordsRefs) db.handoverRecords,
                if (returnRecordsRefs) db.returnRecords,
                if (financialTransactionsRefs) db.financialTransactions
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (customerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.customerId,
                    referencedTable:
                        $$RentalOrdersTableReferences._customerIdTable(db),
                    referencedColumn:
                        $$RentalOrdersTableReferences._customerIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (rentalItemsRefs)
                    await $_getPrefetchedData<RentalOrder, $RentalOrdersTable,
                            RentalItem>(
                        currentTable: table,
                        referencedTable: $$RentalOrdersTableReferences
                            ._rentalItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RentalOrdersTableReferences(db, table, p0)
                                .rentalItemsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.rentalOrderId == item.id),
                        typedResults: items),
                  if (handoverRecordsRefs)
                    await $_getPrefetchedData<RentalOrder, $RentalOrdersTable,
                            HandoverRecord>(
                        currentTable: table,
                        referencedTable: $$RentalOrdersTableReferences
                            ._handoverRecordsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RentalOrdersTableReferences(db, table, p0)
                                .handoverRecordsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.rentalOrderId == item.id),
                        typedResults: items),
                  if (returnRecordsRefs)
                    await $_getPrefetchedData<RentalOrder, $RentalOrdersTable,
                            ReturnRecord>(
                        currentTable: table,
                        referencedTable: $$RentalOrdersTableReferences
                            ._returnRecordsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RentalOrdersTableReferences(db, table, p0)
                                .returnRecordsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.rentalOrderId == item.id),
                        typedResults: items),
                  if (financialTransactionsRefs)
                    await $_getPrefetchedData<RentalOrder, $RentalOrdersTable,
                            FinancialTransaction>(
                        currentTable: table,
                        referencedTable: $$RentalOrdersTableReferences
                            ._financialTransactionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RentalOrdersTableReferences(db, table, p0)
                                .financialTransactionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.rentalOrderId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$RentalOrdersTableProcessedTableManager = ProcessedTableManager<
    _$RentalDatabase,
    $RentalOrdersTable,
    RentalOrder,
    $$RentalOrdersTableFilterComposer,
    $$RentalOrdersTableOrderingComposer,
    $$RentalOrdersTableAnnotationComposer,
    $$RentalOrdersTableCreateCompanionBuilder,
    $$RentalOrdersTableUpdateCompanionBuilder,
    (RentalOrder, $$RentalOrdersTableReferences),
    RentalOrder,
    PrefetchHooks Function(
        {bool customerId,
        bool rentalItemsRefs,
        bool handoverRecordsRefs,
        bool returnRecordsRefs,
        bool financialTransactionsRefs})>;
typedef $$RentalItemsTableCreateCompanionBuilder = RentalItemsCompanion
    Function({
  Value<int> id,
  required int rentalOrderId,
  required int equipmentId,
  Value<int> quantity,
  Value<int> returnedQuantity,
  required double rentalPriceSnapshot,
  required String pricingUnitSnapshot,
  required double depositSnapshot,
  Value<DateTime> createdAt,
});
typedef $$RentalItemsTableUpdateCompanionBuilder = RentalItemsCompanion
    Function({
  Value<int> id,
  Value<int> rentalOrderId,
  Value<int> equipmentId,
  Value<int> quantity,
  Value<int> returnedQuantity,
  Value<double> rentalPriceSnapshot,
  Value<String> pricingUnitSnapshot,
  Value<double> depositSnapshot,
  Value<DateTime> createdAt,
});

final class $$RentalItemsTableReferences
    extends BaseReferences<_$RentalDatabase, $RentalItemsTable, RentalItem> {
  $$RentalItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RentalOrdersTable _rentalOrderIdTable(_$RentalDatabase db) =>
      db.rentalOrders.createAlias($_aliasNameGenerator(
          db.rentalItems.rentalOrderId, db.rentalOrders.id));

  $$RentalOrdersTableProcessedTableManager get rentalOrderId {
    final $_column = $_itemColumn<int>('rental_order_id')!;

    final manager = $$RentalOrdersTableTableManager($_db, $_db.rentalOrders)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_rentalOrderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $EquipmentTable _equipmentIdTable(_$RentalDatabase db) =>
      db.equipment.createAlias(
          $_aliasNameGenerator(db.rentalItems.equipmentId, db.equipment.id));

  $$EquipmentTableProcessedTableManager get equipmentId {
    final $_column = $_itemColumn<int>('equipment_id')!;

    final manager = $$EquipmentTableTableManager($_db, $_db.equipment)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_equipmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$ReturnRecordsTable, List<ReturnRecord>>
      _returnRecordsRefsTable(_$RentalDatabase db) =>
          MultiTypedResultKey.fromTable(db.returnRecords,
              aliasName: $_aliasNameGenerator(
                  db.rentalItems.id, db.returnRecords.rentalItemId));

  $$ReturnRecordsTableProcessedTableManager get returnRecordsRefs {
    final manager = $$ReturnRecordsTableTableManager($_db, $_db.returnRecords)
        .filter((f) => f.rentalItemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_returnRecordsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$RentalItemsTableFilterComposer
    extends Composer<_$RentalDatabase, $RentalItemsTable> {
  $$RentalItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get returnedQuantity => $composableBuilder(
      column: $table.returnedQuantity,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get rentalPriceSnapshot => $composableBuilder(
      column: $table.rentalPriceSnapshot,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pricingUnitSnapshot => $composableBuilder(
      column: $table.pricingUnitSnapshot,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get depositSnapshot => $composableBuilder(
      column: $table.depositSnapshot,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$RentalOrdersTableFilterComposer get rentalOrderId {
    final $$RentalOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalOrderId,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableFilterComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$EquipmentTableFilterComposer get equipmentId {
    final $$EquipmentTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.equipmentId,
        referencedTable: $db.equipment,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EquipmentTableFilterComposer(
              $db: $db,
              $table: $db.equipment,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> returnRecordsRefs(
      Expression<bool> Function($$ReturnRecordsTableFilterComposer f) f) {
    final $$ReturnRecordsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.returnRecords,
        getReferencedColumn: (t) => t.rentalItemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReturnRecordsTableFilterComposer(
              $db: $db,
              $table: $db.returnRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$RentalItemsTableOrderingComposer
    extends Composer<_$RentalDatabase, $RentalItemsTable> {
  $$RentalItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get returnedQuantity => $composableBuilder(
      column: $table.returnedQuantity,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get rentalPriceSnapshot => $composableBuilder(
      column: $table.rentalPriceSnapshot,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pricingUnitSnapshot => $composableBuilder(
      column: $table.pricingUnitSnapshot,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get depositSnapshot => $composableBuilder(
      column: $table.depositSnapshot,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$RentalOrdersTableOrderingComposer get rentalOrderId {
    final $$RentalOrdersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalOrderId,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableOrderingComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$EquipmentTableOrderingComposer get equipmentId {
    final $$EquipmentTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.equipmentId,
        referencedTable: $db.equipment,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EquipmentTableOrderingComposer(
              $db: $db,
              $table: $db.equipment,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RentalItemsTableAnnotationComposer
    extends Composer<_$RentalDatabase, $RentalItemsTable> {
  $$RentalItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get returnedQuantity => $composableBuilder(
      column: $table.returnedQuantity, builder: (column) => column);

  GeneratedColumn<double> get rentalPriceSnapshot => $composableBuilder(
      column: $table.rentalPriceSnapshot, builder: (column) => column);

  GeneratedColumn<String> get pricingUnitSnapshot => $composableBuilder(
      column: $table.pricingUnitSnapshot, builder: (column) => column);

  GeneratedColumn<double> get depositSnapshot => $composableBuilder(
      column: $table.depositSnapshot, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$RentalOrdersTableAnnotationComposer get rentalOrderId {
    final $$RentalOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalOrderId,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$EquipmentTableAnnotationComposer get equipmentId {
    final $$EquipmentTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.equipmentId,
        referencedTable: $db.equipment,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EquipmentTableAnnotationComposer(
              $db: $db,
              $table: $db.equipment,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> returnRecordsRefs<T extends Object>(
      Expression<T> Function($$ReturnRecordsTableAnnotationComposer a) f) {
    final $$ReturnRecordsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.returnRecords,
        getReferencedColumn: (t) => t.rentalItemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReturnRecordsTableAnnotationComposer(
              $db: $db,
              $table: $db.returnRecords,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$RentalItemsTableTableManager extends RootTableManager<
    _$RentalDatabase,
    $RentalItemsTable,
    RentalItem,
    $$RentalItemsTableFilterComposer,
    $$RentalItemsTableOrderingComposer,
    $$RentalItemsTableAnnotationComposer,
    $$RentalItemsTableCreateCompanionBuilder,
    $$RentalItemsTableUpdateCompanionBuilder,
    (RentalItem, $$RentalItemsTableReferences),
    RentalItem,
    PrefetchHooks Function(
        {bool rentalOrderId, bool equipmentId, bool returnRecordsRefs})> {
  $$RentalItemsTableTableManager(_$RentalDatabase db, $RentalItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RentalItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RentalItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RentalItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> rentalOrderId = const Value.absent(),
            Value<int> equipmentId = const Value.absent(),
            Value<int> quantity = const Value.absent(),
            Value<int> returnedQuantity = const Value.absent(),
            Value<double> rentalPriceSnapshot = const Value.absent(),
            Value<String> pricingUnitSnapshot = const Value.absent(),
            Value<double> depositSnapshot = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              RentalItemsCompanion(
            id: id,
            rentalOrderId: rentalOrderId,
            equipmentId: equipmentId,
            quantity: quantity,
            returnedQuantity: returnedQuantity,
            rentalPriceSnapshot: rentalPriceSnapshot,
            pricingUnitSnapshot: pricingUnitSnapshot,
            depositSnapshot: depositSnapshot,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int rentalOrderId,
            required int equipmentId,
            Value<int> quantity = const Value.absent(),
            Value<int> returnedQuantity = const Value.absent(),
            required double rentalPriceSnapshot,
            required String pricingUnitSnapshot,
            required double depositSnapshot,
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              RentalItemsCompanion.insert(
            id: id,
            rentalOrderId: rentalOrderId,
            equipmentId: equipmentId,
            quantity: quantity,
            returnedQuantity: returnedQuantity,
            rentalPriceSnapshot: rentalPriceSnapshot,
            pricingUnitSnapshot: pricingUnitSnapshot,
            depositSnapshot: depositSnapshot,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$RentalItemsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {rentalOrderId = false,
              equipmentId = false,
              returnRecordsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (returnRecordsRefs) db.returnRecords
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (rentalOrderId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.rentalOrderId,
                    referencedTable:
                        $$RentalItemsTableReferences._rentalOrderIdTable(db),
                    referencedColumn:
                        $$RentalItemsTableReferences._rentalOrderIdTable(db).id,
                  ) as T;
                }
                if (equipmentId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.equipmentId,
                    referencedTable:
                        $$RentalItemsTableReferences._equipmentIdTable(db),
                    referencedColumn:
                        $$RentalItemsTableReferences._equipmentIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (returnRecordsRefs)
                    await $_getPrefetchedData<RentalItem, $RentalItemsTable,
                            ReturnRecord>(
                        currentTable: table,
                        referencedTable: $$RentalItemsTableReferences
                            ._returnRecordsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RentalItemsTableReferences(db, table, p0)
                                .returnRecordsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.rentalItemId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$RentalItemsTableProcessedTableManager = ProcessedTableManager<
    _$RentalDatabase,
    $RentalItemsTable,
    RentalItem,
    $$RentalItemsTableFilterComposer,
    $$RentalItemsTableOrderingComposer,
    $$RentalItemsTableAnnotationComposer,
    $$RentalItemsTableCreateCompanionBuilder,
    $$RentalItemsTableUpdateCompanionBuilder,
    (RentalItem, $$RentalItemsTableReferences),
    RentalItem,
    PrefetchHooks Function(
        {bool rentalOrderId, bool equipmentId, bool returnRecordsRefs})>;
typedef $$HandoverRecordsTableCreateCompanionBuilder = HandoverRecordsCompanion
    Function({
  Value<int> id,
  required int rentalOrderId,
  required DateTime handoverDate,
  required String condition,
  Value<String?> accessories,
  Value<String?> notes,
  Value<DateTime> createdAt,
});
typedef $$HandoverRecordsTableUpdateCompanionBuilder = HandoverRecordsCompanion
    Function({
  Value<int> id,
  Value<int> rentalOrderId,
  Value<DateTime> handoverDate,
  Value<String> condition,
  Value<String?> accessories,
  Value<String?> notes,
  Value<DateTime> createdAt,
});

final class $$HandoverRecordsTableReferences extends BaseReferences<
    _$RentalDatabase, $HandoverRecordsTable, HandoverRecord> {
  $$HandoverRecordsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $RentalOrdersTable _rentalOrderIdTable(_$RentalDatabase db) =>
      db.rentalOrders.createAlias($_aliasNameGenerator(
          db.handoverRecords.rentalOrderId, db.rentalOrders.id));

  $$RentalOrdersTableProcessedTableManager get rentalOrderId {
    final $_column = $_itemColumn<int>('rental_order_id')!;

    final manager = $$RentalOrdersTableTableManager($_db, $_db.rentalOrders)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_rentalOrderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$HandoverRecordsTableFilterComposer
    extends Composer<_$RentalDatabase, $HandoverRecordsTable> {
  $$HandoverRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get handoverDate => $composableBuilder(
      column: $table.handoverDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get condition => $composableBuilder(
      column: $table.condition, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accessories => $composableBuilder(
      column: $table.accessories, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$RentalOrdersTableFilterComposer get rentalOrderId {
    final $$RentalOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalOrderId,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableFilterComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$HandoverRecordsTableOrderingComposer
    extends Composer<_$RentalDatabase, $HandoverRecordsTable> {
  $$HandoverRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get handoverDate => $composableBuilder(
      column: $table.handoverDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get condition => $composableBuilder(
      column: $table.condition, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accessories => $composableBuilder(
      column: $table.accessories, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$RentalOrdersTableOrderingComposer get rentalOrderId {
    final $$RentalOrdersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalOrderId,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableOrderingComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$HandoverRecordsTableAnnotationComposer
    extends Composer<_$RentalDatabase, $HandoverRecordsTable> {
  $$HandoverRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get handoverDate => $composableBuilder(
      column: $table.handoverDate, builder: (column) => column);

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<String> get accessories => $composableBuilder(
      column: $table.accessories, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$RentalOrdersTableAnnotationComposer get rentalOrderId {
    final $$RentalOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalOrderId,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$HandoverRecordsTableTableManager extends RootTableManager<
    _$RentalDatabase,
    $HandoverRecordsTable,
    HandoverRecord,
    $$HandoverRecordsTableFilterComposer,
    $$HandoverRecordsTableOrderingComposer,
    $$HandoverRecordsTableAnnotationComposer,
    $$HandoverRecordsTableCreateCompanionBuilder,
    $$HandoverRecordsTableUpdateCompanionBuilder,
    (HandoverRecord, $$HandoverRecordsTableReferences),
    HandoverRecord,
    PrefetchHooks Function({bool rentalOrderId})> {
  $$HandoverRecordsTableTableManager(
      _$RentalDatabase db, $HandoverRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HandoverRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HandoverRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HandoverRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> rentalOrderId = const Value.absent(),
            Value<DateTime> handoverDate = const Value.absent(),
            Value<String> condition = const Value.absent(),
            Value<String?> accessories = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              HandoverRecordsCompanion(
            id: id,
            rentalOrderId: rentalOrderId,
            handoverDate: handoverDate,
            condition: condition,
            accessories: accessories,
            notes: notes,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int rentalOrderId,
            required DateTime handoverDate,
            required String condition,
            Value<String?> accessories = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              HandoverRecordsCompanion.insert(
            id: id,
            rentalOrderId: rentalOrderId,
            handoverDate: handoverDate,
            condition: condition,
            accessories: accessories,
            notes: notes,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$HandoverRecordsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({rentalOrderId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (rentalOrderId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.rentalOrderId,
                    referencedTable: $$HandoverRecordsTableReferences
                        ._rentalOrderIdTable(db),
                    referencedColumn: $$HandoverRecordsTableReferences
                        ._rentalOrderIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$HandoverRecordsTableProcessedTableManager = ProcessedTableManager<
    _$RentalDatabase,
    $HandoverRecordsTable,
    HandoverRecord,
    $$HandoverRecordsTableFilterComposer,
    $$HandoverRecordsTableOrderingComposer,
    $$HandoverRecordsTableAnnotationComposer,
    $$HandoverRecordsTableCreateCompanionBuilder,
    $$HandoverRecordsTableUpdateCompanionBuilder,
    (HandoverRecord, $$HandoverRecordsTableReferences),
    HandoverRecord,
    PrefetchHooks Function({bool rentalOrderId})>;
typedef $$ReturnRecordsTableCreateCompanionBuilder = ReturnRecordsCompanion
    Function({
  Value<int> id,
  required int rentalOrderId,
  required int rentalItemId,
  required int returnedQuantity,
  required DateTime returnDate,
  required String condition,
  Value<String?> damageDescription,
  Value<String?> missingAccessories,
  Value<String?> notes,
  Value<DateTime> createdAt,
});
typedef $$ReturnRecordsTableUpdateCompanionBuilder = ReturnRecordsCompanion
    Function({
  Value<int> id,
  Value<int> rentalOrderId,
  Value<int> rentalItemId,
  Value<int> returnedQuantity,
  Value<DateTime> returnDate,
  Value<String> condition,
  Value<String?> damageDescription,
  Value<String?> missingAccessories,
  Value<String?> notes,
  Value<DateTime> createdAt,
});

final class $$ReturnRecordsTableReferences extends BaseReferences<
    _$RentalDatabase, $ReturnRecordsTable, ReturnRecord> {
  $$ReturnRecordsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $RentalOrdersTable _rentalOrderIdTable(_$RentalDatabase db) =>
      db.rentalOrders.createAlias($_aliasNameGenerator(
          db.returnRecords.rentalOrderId, db.rentalOrders.id));

  $$RentalOrdersTableProcessedTableManager get rentalOrderId {
    final $_column = $_itemColumn<int>('rental_order_id')!;

    final manager = $$RentalOrdersTableTableManager($_db, $_db.rentalOrders)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_rentalOrderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $RentalItemsTable _rentalItemIdTable(_$RentalDatabase db) =>
      db.rentalItems.createAlias($_aliasNameGenerator(
          db.returnRecords.rentalItemId, db.rentalItems.id));

  $$RentalItemsTableProcessedTableManager get rentalItemId {
    final $_column = $_itemColumn<int>('rental_item_id')!;

    final manager = $$RentalItemsTableTableManager($_db, $_db.rentalItems)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_rentalItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ReturnRecordsTableFilterComposer
    extends Composer<_$RentalDatabase, $ReturnRecordsTable> {
  $$ReturnRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get returnedQuantity => $composableBuilder(
      column: $table.returnedQuantity,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get returnDate => $composableBuilder(
      column: $table.returnDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get condition => $composableBuilder(
      column: $table.condition, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get damageDescription => $composableBuilder(
      column: $table.damageDescription,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get missingAccessories => $composableBuilder(
      column: $table.missingAccessories,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$RentalOrdersTableFilterComposer get rentalOrderId {
    final $$RentalOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalOrderId,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableFilterComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RentalItemsTableFilterComposer get rentalItemId {
    final $$RentalItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalItemId,
        referencedTable: $db.rentalItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalItemsTableFilterComposer(
              $db: $db,
              $table: $db.rentalItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ReturnRecordsTableOrderingComposer
    extends Composer<_$RentalDatabase, $ReturnRecordsTable> {
  $$ReturnRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get returnedQuantity => $composableBuilder(
      column: $table.returnedQuantity,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get returnDate => $composableBuilder(
      column: $table.returnDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get condition => $composableBuilder(
      column: $table.condition, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get damageDescription => $composableBuilder(
      column: $table.damageDescription,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get missingAccessories => $composableBuilder(
      column: $table.missingAccessories,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$RentalOrdersTableOrderingComposer get rentalOrderId {
    final $$RentalOrdersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalOrderId,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableOrderingComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RentalItemsTableOrderingComposer get rentalItemId {
    final $$RentalItemsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalItemId,
        referencedTable: $db.rentalItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalItemsTableOrderingComposer(
              $db: $db,
              $table: $db.rentalItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ReturnRecordsTableAnnotationComposer
    extends Composer<_$RentalDatabase, $ReturnRecordsTable> {
  $$ReturnRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get returnedQuantity => $composableBuilder(
      column: $table.returnedQuantity, builder: (column) => column);

  GeneratedColumn<DateTime> get returnDate => $composableBuilder(
      column: $table.returnDate, builder: (column) => column);

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<String> get damageDescription => $composableBuilder(
      column: $table.damageDescription, builder: (column) => column);

  GeneratedColumn<String> get missingAccessories => $composableBuilder(
      column: $table.missingAccessories, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$RentalOrdersTableAnnotationComposer get rentalOrderId {
    final $$RentalOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalOrderId,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RentalItemsTableAnnotationComposer get rentalItemId {
    final $$RentalItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalItemId,
        referencedTable: $db.rentalItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.rentalItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ReturnRecordsTableTableManager extends RootTableManager<
    _$RentalDatabase,
    $ReturnRecordsTable,
    ReturnRecord,
    $$ReturnRecordsTableFilterComposer,
    $$ReturnRecordsTableOrderingComposer,
    $$ReturnRecordsTableAnnotationComposer,
    $$ReturnRecordsTableCreateCompanionBuilder,
    $$ReturnRecordsTableUpdateCompanionBuilder,
    (ReturnRecord, $$ReturnRecordsTableReferences),
    ReturnRecord,
    PrefetchHooks Function({bool rentalOrderId, bool rentalItemId})> {
  $$ReturnRecordsTableTableManager(
      _$RentalDatabase db, $ReturnRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReturnRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReturnRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReturnRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> rentalOrderId = const Value.absent(),
            Value<int> rentalItemId = const Value.absent(),
            Value<int> returnedQuantity = const Value.absent(),
            Value<DateTime> returnDate = const Value.absent(),
            Value<String> condition = const Value.absent(),
            Value<String?> damageDescription = const Value.absent(),
            Value<String?> missingAccessories = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              ReturnRecordsCompanion(
            id: id,
            rentalOrderId: rentalOrderId,
            rentalItemId: rentalItemId,
            returnedQuantity: returnedQuantity,
            returnDate: returnDate,
            condition: condition,
            damageDescription: damageDescription,
            missingAccessories: missingAccessories,
            notes: notes,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int rentalOrderId,
            required int rentalItemId,
            required int returnedQuantity,
            required DateTime returnDate,
            required String condition,
            Value<String?> damageDescription = const Value.absent(),
            Value<String?> missingAccessories = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              ReturnRecordsCompanion.insert(
            id: id,
            rentalOrderId: rentalOrderId,
            rentalItemId: rentalItemId,
            returnedQuantity: returnedQuantity,
            returnDate: returnDate,
            condition: condition,
            damageDescription: damageDescription,
            missingAccessories: missingAccessories,
            notes: notes,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ReturnRecordsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {rentalOrderId = false, rentalItemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (rentalOrderId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.rentalOrderId,
                    referencedTable:
                        $$ReturnRecordsTableReferences._rentalOrderIdTable(db),
                    referencedColumn: $$ReturnRecordsTableReferences
                        ._rentalOrderIdTable(db)
                        .id,
                  ) as T;
                }
                if (rentalItemId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.rentalItemId,
                    referencedTable:
                        $$ReturnRecordsTableReferences._rentalItemIdTable(db),
                    referencedColumn: $$ReturnRecordsTableReferences
                        ._rentalItemIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ReturnRecordsTableProcessedTableManager = ProcessedTableManager<
    _$RentalDatabase,
    $ReturnRecordsTable,
    ReturnRecord,
    $$ReturnRecordsTableFilterComposer,
    $$ReturnRecordsTableOrderingComposer,
    $$ReturnRecordsTableAnnotationComposer,
    $$ReturnRecordsTableCreateCompanionBuilder,
    $$ReturnRecordsTableUpdateCompanionBuilder,
    (ReturnRecord, $$ReturnRecordsTableReferences),
    ReturnRecord,
    PrefetchHooks Function({bool rentalOrderId, bool rentalItemId})>;
typedef $$FinancialTransactionsTableCreateCompanionBuilder
    = FinancialTransactionsCompanion Function({
  Value<int> id,
  required int rentalOrderId,
  required String transactionType,
  required double amount,
  required DateTime transactionDate,
  Value<String?> paymentMethod,
  Value<String?> reference,
  Value<String?> note,
  Value<DateTime> createdAt,
});
typedef $$FinancialTransactionsTableUpdateCompanionBuilder
    = FinancialTransactionsCompanion Function({
  Value<int> id,
  Value<int> rentalOrderId,
  Value<String> transactionType,
  Value<double> amount,
  Value<DateTime> transactionDate,
  Value<String?> paymentMethod,
  Value<String?> reference,
  Value<String?> note,
  Value<DateTime> createdAt,
});

final class $$FinancialTransactionsTableReferences extends BaseReferences<
    _$RentalDatabase, $FinancialTransactionsTable, FinancialTransaction> {
  $$FinancialTransactionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $RentalOrdersTable _rentalOrderIdTable(_$RentalDatabase db) =>
      db.rentalOrders.createAlias($_aliasNameGenerator(
          db.financialTransactions.rentalOrderId, db.rentalOrders.id));

  $$RentalOrdersTableProcessedTableManager get rentalOrderId {
    final $_column = $_itemColumn<int>('rental_order_id')!;

    final manager = $$RentalOrdersTableTableManager($_db, $_db.rentalOrders)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_rentalOrderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$FinancialTransactionsTableFilterComposer
    extends Composer<_$RentalDatabase, $FinancialTransactionsTable> {
  $$FinancialTransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transactionType => $composableBuilder(
      column: $table.transactionType,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get transactionDate => $composableBuilder(
      column: $table.transactionDate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reference => $composableBuilder(
      column: $table.reference, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$RentalOrdersTableFilterComposer get rentalOrderId {
    final $$RentalOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalOrderId,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableFilterComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FinancialTransactionsTableOrderingComposer
    extends Composer<_$RentalDatabase, $FinancialTransactionsTable> {
  $$FinancialTransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transactionType => $composableBuilder(
      column: $table.transactionType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get transactionDate => $composableBuilder(
      column: $table.transactionDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reference => $composableBuilder(
      column: $table.reference, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$RentalOrdersTableOrderingComposer get rentalOrderId {
    final $$RentalOrdersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalOrderId,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableOrderingComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FinancialTransactionsTableAnnotationComposer
    extends Composer<_$RentalDatabase, $FinancialTransactionsTable> {
  $$FinancialTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get transactionType => $composableBuilder(
      column: $table.transactionType, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get transactionDate => $composableBuilder(
      column: $table.transactionDate, builder: (column) => column);

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => column);

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$RentalOrdersTableAnnotationComposer get rentalOrderId {
    final $$RentalOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rentalOrderId,
        referencedTable: $db.rentalOrders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RentalOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.rentalOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FinancialTransactionsTableTableManager extends RootTableManager<
    _$RentalDatabase,
    $FinancialTransactionsTable,
    FinancialTransaction,
    $$FinancialTransactionsTableFilterComposer,
    $$FinancialTransactionsTableOrderingComposer,
    $$FinancialTransactionsTableAnnotationComposer,
    $$FinancialTransactionsTableCreateCompanionBuilder,
    $$FinancialTransactionsTableUpdateCompanionBuilder,
    (FinancialTransaction, $$FinancialTransactionsTableReferences),
    FinancialTransaction,
    PrefetchHooks Function({bool rentalOrderId})> {
  $$FinancialTransactionsTableTableManager(
      _$RentalDatabase db, $FinancialTransactionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinancialTransactionsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$FinancialTransactionsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FinancialTransactionsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> rentalOrderId = const Value.absent(),
            Value<String> transactionType = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<DateTime> transactionDate = const Value.absent(),
            Value<String?> paymentMethod = const Value.absent(),
            Value<String?> reference = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              FinancialTransactionsCompanion(
            id: id,
            rentalOrderId: rentalOrderId,
            transactionType: transactionType,
            amount: amount,
            transactionDate: transactionDate,
            paymentMethod: paymentMethod,
            reference: reference,
            note: note,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int rentalOrderId,
            required String transactionType,
            required double amount,
            required DateTime transactionDate,
            Value<String?> paymentMethod = const Value.absent(),
            Value<String?> reference = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              FinancialTransactionsCompanion.insert(
            id: id,
            rentalOrderId: rentalOrderId,
            transactionType: transactionType,
            amount: amount,
            transactionDate: transactionDate,
            paymentMethod: paymentMethod,
            reference: reference,
            note: note,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FinancialTransactionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({rentalOrderId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (rentalOrderId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.rentalOrderId,
                    referencedTable: $$FinancialTransactionsTableReferences
                        ._rentalOrderIdTable(db),
                    referencedColumn: $$FinancialTransactionsTableReferences
                        ._rentalOrderIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$FinancialTransactionsTableProcessedTableManager
    = ProcessedTableManager<
        _$RentalDatabase,
        $FinancialTransactionsTable,
        FinancialTransaction,
        $$FinancialTransactionsTableFilterComposer,
        $$FinancialTransactionsTableOrderingComposer,
        $$FinancialTransactionsTableAnnotationComposer,
        $$FinancialTransactionsTableCreateCompanionBuilder,
        $$FinancialTransactionsTableUpdateCompanionBuilder,
        (FinancialTransaction, $$FinancialTransactionsTableReferences),
        FinancialTransaction,
        PrefetchHooks Function({bool rentalOrderId})>;
typedef $$AppSettingsTableCreateCompanionBuilder = AppSettingsCompanion
    Function({
  Value<int> id,
  Value<String> businessName,
  Value<String?> businessPhone,
  Value<String?> businessEmail,
  Value<String> currencyCode,
  Value<int> defaultReminderDays,
  Value<bool> notificationEnabled,
  Value<String> themeMode,
});
typedef $$AppSettingsTableUpdateCompanionBuilder = AppSettingsCompanion
    Function({
  Value<int> id,
  Value<String> businessName,
  Value<String?> businessPhone,
  Value<String?> businessEmail,
  Value<String> currencyCode,
  Value<int> defaultReminderDays,
  Value<bool> notificationEnabled,
  Value<String> themeMode,
});

class $$AppSettingsTableFilterComposer
    extends Composer<_$RentalDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessName => $composableBuilder(
      column: $table.businessName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessPhone => $composableBuilder(
      column: $table.businessPhone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessEmail => $composableBuilder(
      column: $table.businessEmail, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currencyCode => $composableBuilder(
      column: $table.currencyCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get defaultReminderDays => $composableBuilder(
      column: $table.defaultReminderDays,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get notificationEnabled => $composableBuilder(
      column: $table.notificationEnabled,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get themeMode => $composableBuilder(
      column: $table.themeMode, builder: (column) => ColumnFilters(column));
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$RentalDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessName => $composableBuilder(
      column: $table.businessName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessPhone => $composableBuilder(
      column: $table.businessPhone,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessEmail => $composableBuilder(
      column: $table.businessEmail,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currencyCode => $composableBuilder(
      column: $table.currencyCode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get defaultReminderDays => $composableBuilder(
      column: $table.defaultReminderDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get notificationEnabled => $composableBuilder(
      column: $table.notificationEnabled,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get themeMode => $composableBuilder(
      column: $table.themeMode, builder: (column) => ColumnOrderings(column));
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$RentalDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get businessName => $composableBuilder(
      column: $table.businessName, builder: (column) => column);

  GeneratedColumn<String> get businessPhone => $composableBuilder(
      column: $table.businessPhone, builder: (column) => column);

  GeneratedColumn<String> get businessEmail => $composableBuilder(
      column: $table.businessEmail, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
      column: $table.currencyCode, builder: (column) => column);

  GeneratedColumn<int> get defaultReminderDays => $composableBuilder(
      column: $table.defaultReminderDays, builder: (column) => column);

  GeneratedColumn<bool> get notificationEnabled => $composableBuilder(
      column: $table.notificationEnabled, builder: (column) => column);

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);
}

class $$AppSettingsTableTableManager extends RootTableManager<
    _$RentalDatabase,
    $AppSettingsTable,
    AppSetting,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (
      AppSetting,
      BaseReferences<_$RentalDatabase, $AppSettingsTable, AppSetting>
    ),
    AppSetting,
    PrefetchHooks Function()> {
  $$AppSettingsTableTableManager(_$RentalDatabase db, $AppSettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> businessName = const Value.absent(),
            Value<String?> businessPhone = const Value.absent(),
            Value<String?> businessEmail = const Value.absent(),
            Value<String> currencyCode = const Value.absent(),
            Value<int> defaultReminderDays = const Value.absent(),
            Value<bool> notificationEnabled = const Value.absent(),
            Value<String> themeMode = const Value.absent(),
          }) =>
              AppSettingsCompanion(
            id: id,
            businessName: businessName,
            businessPhone: businessPhone,
            businessEmail: businessEmail,
            currencyCode: currencyCode,
            defaultReminderDays: defaultReminderDays,
            notificationEnabled: notificationEnabled,
            themeMode: themeMode,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> businessName = const Value.absent(),
            Value<String?> businessPhone = const Value.absent(),
            Value<String?> businessEmail = const Value.absent(),
            Value<String> currencyCode = const Value.absent(),
            Value<int> defaultReminderDays = const Value.absent(),
            Value<bool> notificationEnabled = const Value.absent(),
            Value<String> themeMode = const Value.absent(),
          }) =>
              AppSettingsCompanion.insert(
            id: id,
            businessName: businessName,
            businessPhone: businessPhone,
            businessEmail: businessEmail,
            currencyCode: currencyCode,
            defaultReminderDays: defaultReminderDays,
            notificationEnabled: notificationEnabled,
            themeMode: themeMode,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppSettingsTableProcessedTableManager = ProcessedTableManager<
    _$RentalDatabase,
    $AppSettingsTable,
    AppSetting,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (
      AppSetting,
      BaseReferences<_$RentalDatabase, $AppSettingsTable, AppSetting>
    ),
    AppSetting,
    PrefetchHooks Function()>;

class $RentalDatabaseManager {
  final _$RentalDatabase _db;
  $RentalDatabaseManager(this._db);
  $$EquipmentCategoriesTableTableManager get equipmentCategories =>
      $$EquipmentCategoriesTableTableManager(_db, _db.equipmentCategories);
  $$EquipmentTableTableManager get equipment =>
      $$EquipmentTableTableManager(_db, _db.equipment);
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db, _db.customers);
  $$RentalOrdersTableTableManager get rentalOrders =>
      $$RentalOrdersTableTableManager(_db, _db.rentalOrders);
  $$RentalItemsTableTableManager get rentalItems =>
      $$RentalItemsTableTableManager(_db, _db.rentalItems);
  $$HandoverRecordsTableTableManager get handoverRecords =>
      $$HandoverRecordsTableTableManager(_db, _db.handoverRecords);
  $$ReturnRecordsTableTableManager get returnRecords =>
      $$ReturnRecordsTableTableManager(_db, _db.returnRecords);
  $$FinancialTransactionsTableTableManager get financialTransactions =>
      $$FinancialTransactionsTableTableManager(_db, _db.financialTransactions);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
