// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vet_visit.codegen.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VetVisit {

 String get id; String get petId; String get customerId; String get title; DateTime get date; int? get heartRate; double? get weight; List<Vaccination>? get vaccinations; List<DocumentModel>? get documents; BillStatus? get billStatus;
/// Create a copy of VetVisit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VetVisitCopyWith<VetVisit> get copyWith => _$VetVisitCopyWithImpl<VetVisit>(this as VetVisit, _$identity);

  /// Serializes this VetVisit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VetVisit&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.date, date) || other.date == date)&&(identical(other.heartRate, heartRate) || other.heartRate == heartRate)&&(identical(other.weight, weight) || other.weight == weight)&&const DeepCollectionEquality().equals(other.vaccinations, vaccinations)&&const DeepCollectionEquality().equals(other.documents, documents)&&(identical(other.billStatus, billStatus) || other.billStatus == billStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,customerId,title,date,heartRate,weight,const DeepCollectionEquality().hash(vaccinations),const DeepCollectionEquality().hash(documents),billStatus);

@override
String toString() {
  return 'VetVisit(id: $id, petId: $petId, customerId: $customerId, title: $title, date: $date, heartRate: $heartRate, weight: $weight, vaccinations: $vaccinations, documents: $documents, billStatus: $billStatus)';
}


}

/// @nodoc
abstract mixin class $VetVisitCopyWith<$Res>  {
  factory $VetVisitCopyWith(VetVisit value, $Res Function(VetVisit) _then) = _$VetVisitCopyWithImpl;
@useResult
$Res call({
 String id, String petId, String customerId, String title, DateTime date, int? heartRate, double? weight, List<Vaccination>? vaccinations, List<DocumentModel>? documents, BillStatus? billStatus
});




}
/// @nodoc
class _$VetVisitCopyWithImpl<$Res>
    implements $VetVisitCopyWith<$Res> {
  _$VetVisitCopyWithImpl(this._self, this._then);

  final VetVisit _self;
  final $Res Function(VetVisit) _then;

/// Create a copy of VetVisit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? petId = null,Object? customerId = null,Object? title = null,Object? date = null,Object? heartRate = freezed,Object? weight = freezed,Object? vaccinations = freezed,Object? documents = freezed,Object? billStatus = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,heartRate: freezed == heartRate ? _self.heartRate : heartRate // ignore: cast_nullable_to_non_nullable
as int?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,vaccinations: freezed == vaccinations ? _self.vaccinations : vaccinations // ignore: cast_nullable_to_non_nullable
as List<Vaccination>?,documents: freezed == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<DocumentModel>?,billStatus: freezed == billStatus ? _self.billStatus : billStatus // ignore: cast_nullable_to_non_nullable
as BillStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [VetVisit].
extension VetVisitPatterns on VetVisit {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VetVisit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VetVisit() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VetVisit value)  $default,){
final _that = this;
switch (_that) {
case _VetVisit():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VetVisit value)?  $default,){
final _that = this;
switch (_that) {
case _VetVisit() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String petId,  String customerId,  String title,  DateTime date,  int? heartRate,  double? weight,  List<Vaccination>? vaccinations,  List<DocumentModel>? documents,  BillStatus? billStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VetVisit() when $default != null:
return $default(_that.id,_that.petId,_that.customerId,_that.title,_that.date,_that.heartRate,_that.weight,_that.vaccinations,_that.documents,_that.billStatus);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String petId,  String customerId,  String title,  DateTime date,  int? heartRate,  double? weight,  List<Vaccination>? vaccinations,  List<DocumentModel>? documents,  BillStatus? billStatus)  $default,) {final _that = this;
switch (_that) {
case _VetVisit():
return $default(_that.id,_that.petId,_that.customerId,_that.title,_that.date,_that.heartRate,_that.weight,_that.vaccinations,_that.documents,_that.billStatus);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String petId,  String customerId,  String title,  DateTime date,  int? heartRate,  double? weight,  List<Vaccination>? vaccinations,  List<DocumentModel>? documents,  BillStatus? billStatus)?  $default,) {final _that = this;
switch (_that) {
case _VetVisit() when $default != null:
return $default(_that.id,_that.petId,_that.customerId,_that.title,_that.date,_that.heartRate,_that.weight,_that.vaccinations,_that.documents,_that.billStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VetVisit implements VetVisit {
  const _VetVisit({required this.id, required this.petId, required this.customerId, required this.title, required this.date, this.heartRate, this.weight, final  List<Vaccination>? vaccinations, final  List<DocumentModel>? documents, this.billStatus}): _vaccinations = vaccinations,_documents = documents;
  factory _VetVisit.fromJson(Map<String, dynamic> json) => _$VetVisitFromJson(json);

@override final  String id;
@override final  String petId;
@override final  String customerId;
@override final  String title;
@override final  DateTime date;
@override final  int? heartRate;
@override final  double? weight;
 final  List<Vaccination>? _vaccinations;
@override List<Vaccination>? get vaccinations {
  final value = _vaccinations;
  if (value == null) return null;
  if (_vaccinations is EqualUnmodifiableListView) return _vaccinations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<DocumentModel>? _documents;
@override List<DocumentModel>? get documents {
  final value = _documents;
  if (value == null) return null;
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  BillStatus? billStatus;

/// Create a copy of VetVisit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VetVisitCopyWith<_VetVisit> get copyWith => __$VetVisitCopyWithImpl<_VetVisit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VetVisitToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VetVisit&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.date, date) || other.date == date)&&(identical(other.heartRate, heartRate) || other.heartRate == heartRate)&&(identical(other.weight, weight) || other.weight == weight)&&const DeepCollectionEquality().equals(other._vaccinations, _vaccinations)&&const DeepCollectionEquality().equals(other._documents, _documents)&&(identical(other.billStatus, billStatus) || other.billStatus == billStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,customerId,title,date,heartRate,weight,const DeepCollectionEquality().hash(_vaccinations),const DeepCollectionEquality().hash(_documents),billStatus);

@override
String toString() {
  return 'VetVisit(id: $id, petId: $petId, customerId: $customerId, title: $title, date: $date, heartRate: $heartRate, weight: $weight, vaccinations: $vaccinations, documents: $documents, billStatus: $billStatus)';
}


}

/// @nodoc
abstract mixin class _$VetVisitCopyWith<$Res> implements $VetVisitCopyWith<$Res> {
  factory _$VetVisitCopyWith(_VetVisit value, $Res Function(_VetVisit) _then) = __$VetVisitCopyWithImpl;
@override @useResult
$Res call({
 String id, String petId, String customerId, String title, DateTime date, int? heartRate, double? weight, List<Vaccination>? vaccinations, List<DocumentModel>? documents, BillStatus? billStatus
});




}
/// @nodoc
class __$VetVisitCopyWithImpl<$Res>
    implements _$VetVisitCopyWith<$Res> {
  __$VetVisitCopyWithImpl(this._self, this._then);

  final _VetVisit _self;
  final $Res Function(_VetVisit) _then;

/// Create a copy of VetVisit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? petId = null,Object? customerId = null,Object? title = null,Object? date = null,Object? heartRate = freezed,Object? weight = freezed,Object? vaccinations = freezed,Object? documents = freezed,Object? billStatus = freezed,}) {
  return _then(_VetVisit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,heartRate: freezed == heartRate ? _self.heartRate : heartRate // ignore: cast_nullable_to_non_nullable
as int?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,vaccinations: freezed == vaccinations ? _self._vaccinations : vaccinations // ignore: cast_nullable_to_non_nullable
as List<Vaccination>?,documents: freezed == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<DocumentModel>?,billStatus: freezed == billStatus ? _self.billStatus : billStatus // ignore: cast_nullable_to_non_nullable
as BillStatus?,
  ));
}


}

// dart format on
