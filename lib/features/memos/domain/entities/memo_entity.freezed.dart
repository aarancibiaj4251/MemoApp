// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'memo_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MemoEntity {

 String get id; String get name; DateTime get createdAt; DateTime get updatedAt; Uint8List get image; List<String> get sentences; Color get color;



@override
bool operator ==(Object other) {
  final _this = this as MemoEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemoEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&const DeepCollectionEquality().equals(other.image, _this.image)&&const DeepCollectionEquality().equals(other.sentences, _this.sentences)&&(identical(other.color, _this.color) || other.color == _this.color));
}


@override
int get hashCode {
  final _this = this as MemoEntity;
  return Object.hash(runtimeType,_this.id,_this.name,_this.createdAt,_this.updatedAt,const DeepCollectionEquality().hash(_this.image),const DeepCollectionEquality().hash(_this.sentences),_this.color);
}

@override
String toString() {
  final _this = this as MemoEntity;
  return 'MemoEntity(id: ${_this.id}, name: ${_this.name}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, image: ${_this.image}, sentences: ${_this.sentences}, color: ${_this.color})';
}


}




/// Adds pattern-matching-related methods to [MemoEntity].
extension MemoEntityPatterns on MemoEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemoEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemoEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemoEntity value)  $default,){
final _that = this;
switch (_that) {
case _MemoEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemoEntity value)?  $default,){
final _that = this;
switch (_that) {
case _MemoEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  DateTime createdAt,  DateTime updatedAt,  Uint8List image,  List<String> sentences,  Color color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemoEntity() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.image,_that.sentences,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  DateTime createdAt,  DateTime updatedAt,  Uint8List image,  List<String> sentences,  Color color)  $default,) {final _that = this;
switch (_that) {
case _MemoEntity():
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.image,_that.sentences,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  DateTime createdAt,  DateTime updatedAt,  Uint8List image,  List<String> sentences,  Color color)?  $default,) {final _that = this;
switch (_that) {
case _MemoEntity() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.image,_that.sentences,_that.color);case _:
  return null;

}
}

}

/// @nodoc


class _MemoEntity implements MemoEntity {
   _MemoEntity({required this.id, required this.name, required this.createdAt, required this.updatedAt, required this.image, required this.sentences, required this.color});
  

@override final  String id;
@override final  String name;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  Uint8List image;
@override final  List<String> sentences;
@override final  Color color;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemoEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.image, image)&&const DeepCollectionEquality().equals(other.sentences, sentences)&&(identical(other.color, color) || other.color == color));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,createdAt,updatedAt,const DeepCollectionEquality().hash(image),const DeepCollectionEquality().hash(sentences),color);
}

@override
String toString() {
    return 'MemoEntity(id: $id, name: $name, createdAt: $createdAt, updatedAt: $updatedAt, image: $image, sentences: $sentences, color: $color)';
}


}




// dart format on
