// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent()';
}


}

/// @nodoc
class $AuthEventCopyWith<$Res>  {
$AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}


/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LogIn value)?  logIn,TResult Function( SignUp value)?  signUp,TResult Function( ValidateToken value)?  validateToken,TResult Function( GetLocation value)?  getLocation,TResult Function( UpdateProfilePic value)?  updateProfilePic,TResult Function( AddProduct value)?  addProduct,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LogIn() when logIn != null:
return logIn(_that);case SignUp() when signUp != null:
return signUp(_that);case ValidateToken() when validateToken != null:
return validateToken(_that);case GetLocation() when getLocation != null:
return getLocation(_that);case UpdateProfilePic() when updateProfilePic != null:
return updateProfilePic(_that);case AddProduct() when addProduct != null:
return addProduct(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LogIn value)  logIn,required TResult Function( SignUp value)  signUp,required TResult Function( ValidateToken value)  validateToken,required TResult Function( GetLocation value)  getLocation,required TResult Function( UpdateProfilePic value)  updateProfilePic,required TResult Function( AddProduct value)  addProduct,}){
final _that = this;
switch (_that) {
case LogIn():
return logIn(_that);case SignUp():
return signUp(_that);case ValidateToken():
return validateToken(_that);case GetLocation():
return getLocation(_that);case UpdateProfilePic():
return updateProfilePic(_that);case AddProduct():
return addProduct(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LogIn value)?  logIn,TResult? Function( SignUp value)?  signUp,TResult? Function( ValidateToken value)?  validateToken,TResult? Function( GetLocation value)?  getLocation,TResult? Function( UpdateProfilePic value)?  updateProfilePic,TResult? Function( AddProduct value)?  addProduct,}){
final _that = this;
switch (_that) {
case LogIn() when logIn != null:
return logIn(_that);case SignUp() when signUp != null:
return signUp(_that);case ValidateToken() when validateToken != null:
return validateToken(_that);case GetLocation() when getLocation != null:
return getLocation(_that);case UpdateProfilePic() when updateProfilePic != null:
return updateProfilePic(_that);case AddProduct() when addProduct != null:
return addProduct(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String email,  String password)?  logIn,TResult Function( String name,  String email,  String password)?  signUp,TResult Function()?  validateToken,TResult Function( double longitude,  double latitude,  String cityName)?  getLocation,TResult Function( String imageUrl,  String publicId)?  updateProfilePic,TResult Function( List<XFile> images,  String name,  String category,  String description,  double price)?  addProduct,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LogIn() when logIn != null:
return logIn(_that.email,_that.password);case SignUp() when signUp != null:
return signUp(_that.name,_that.email,_that.password);case ValidateToken() when validateToken != null:
return validateToken();case GetLocation() when getLocation != null:
return getLocation(_that.longitude,_that.latitude,_that.cityName);case UpdateProfilePic() when updateProfilePic != null:
return updateProfilePic(_that.imageUrl,_that.publicId);case AddProduct() when addProduct != null:
return addProduct(_that.images,_that.name,_that.category,_that.description,_that.price);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String email,  String password)  logIn,required TResult Function( String name,  String email,  String password)  signUp,required TResult Function()  validateToken,required TResult Function( double longitude,  double latitude,  String cityName)  getLocation,required TResult Function( String imageUrl,  String publicId)  updateProfilePic,required TResult Function( List<XFile> images,  String name,  String category,  String description,  double price)  addProduct,}) {final _that = this;
switch (_that) {
case LogIn():
return logIn(_that.email,_that.password);case SignUp():
return signUp(_that.name,_that.email,_that.password);case ValidateToken():
return validateToken();case GetLocation():
return getLocation(_that.longitude,_that.latitude,_that.cityName);case UpdateProfilePic():
return updateProfilePic(_that.imageUrl,_that.publicId);case AddProduct():
return addProduct(_that.images,_that.name,_that.category,_that.description,_that.price);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String email,  String password)?  logIn,TResult? Function( String name,  String email,  String password)?  signUp,TResult? Function()?  validateToken,TResult? Function( double longitude,  double latitude,  String cityName)?  getLocation,TResult? Function( String imageUrl,  String publicId)?  updateProfilePic,TResult? Function( List<XFile> images,  String name,  String category,  String description,  double price)?  addProduct,}) {final _that = this;
switch (_that) {
case LogIn() when logIn != null:
return logIn(_that.email,_that.password);case SignUp() when signUp != null:
return signUp(_that.name,_that.email,_that.password);case ValidateToken() when validateToken != null:
return validateToken();case GetLocation() when getLocation != null:
return getLocation(_that.longitude,_that.latitude,_that.cityName);case UpdateProfilePic() when updateProfilePic != null:
return updateProfilePic(_that.imageUrl,_that.publicId);case AddProduct() when addProduct != null:
return addProduct(_that.images,_that.name,_that.category,_that.description,_that.price);case _:
  return null;

}
}

}

/// @nodoc


class LogIn implements AuthEvent {
  const LogIn({required this.email, required this.password});
  

 final  String email;
 final  String password;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogInCopyWith<LogIn> get copyWith => _$LogInCopyWithImpl<LogIn>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogIn&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,email,password);

@override
String toString() {
  return 'AuthEvent.logIn(email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class $LogInCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $LogInCopyWith(LogIn value, $Res Function(LogIn) _then) = _$LogInCopyWithImpl;
@useResult
$Res call({
 String email, String password
});




}
/// @nodoc
class _$LogInCopyWithImpl<$Res>
    implements $LogInCopyWith<$Res> {
  _$LogInCopyWithImpl(this._self, this._then);

  final LogIn _self;
  final $Res Function(LogIn) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,}) {
  return _then(LogIn(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SignUp implements AuthEvent {
  const SignUp({required this.name, required this.email, required this.password});
  

 final  String name;
 final  String email;
 final  String password;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpCopyWith<SignUp> get copyWith => _$SignUpCopyWithImpl<SignUp>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUp&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,name,email,password);

@override
String toString() {
  return 'AuthEvent.signUp(name: $name, email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class $SignUpCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $SignUpCopyWith(SignUp value, $Res Function(SignUp) _then) = _$SignUpCopyWithImpl;
@useResult
$Res call({
 String name, String email, String password
});




}
/// @nodoc
class _$SignUpCopyWithImpl<$Res>
    implements $SignUpCopyWith<$Res> {
  _$SignUpCopyWithImpl(this._self, this._then);

  final SignUp _self;
  final $Res Function(SignUp) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,Object? password = null,}) {
  return _then(SignUp(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ValidateToken implements AuthEvent {
  const ValidateToken();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidateToken);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.validateToken()';
}


}




/// @nodoc


class GetLocation implements AuthEvent {
  const GetLocation({required this.longitude, required this.latitude, required this.cityName});
  

 final  double longitude;
 final  double latitude;
 final  String cityName;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetLocationCopyWith<GetLocation> get copyWith => _$GetLocationCopyWithImpl<GetLocation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetLocation&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.cityName, cityName) || other.cityName == cityName));
}


@override
int get hashCode => Object.hash(runtimeType,longitude,latitude,cityName);

@override
String toString() {
  return 'AuthEvent.getLocation(longitude: $longitude, latitude: $latitude, cityName: $cityName)';
}


}

/// @nodoc
abstract mixin class $GetLocationCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $GetLocationCopyWith(GetLocation value, $Res Function(GetLocation) _then) = _$GetLocationCopyWithImpl;
@useResult
$Res call({
 double longitude, double latitude, String cityName
});




}
/// @nodoc
class _$GetLocationCopyWithImpl<$Res>
    implements $GetLocationCopyWith<$Res> {
  _$GetLocationCopyWithImpl(this._self, this._then);

  final GetLocation _self;
  final $Res Function(GetLocation) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? longitude = null,Object? latitude = null,Object? cityName = null,}) {
  return _then(GetLocation(
longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,cityName: null == cityName ? _self.cityName : cityName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateProfilePic implements AuthEvent {
  const UpdateProfilePic({required this.imageUrl, required this.publicId});
  

 final  String imageUrl;
 final  String publicId;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProfilePicCopyWith<UpdateProfilePic> get copyWith => _$UpdateProfilePicCopyWithImpl<UpdateProfilePic>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProfilePic&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.publicId, publicId) || other.publicId == publicId));
}


@override
int get hashCode => Object.hash(runtimeType,imageUrl,publicId);

@override
String toString() {
  return 'AuthEvent.updateProfilePic(imageUrl: $imageUrl, publicId: $publicId)';
}


}

/// @nodoc
abstract mixin class $UpdateProfilePicCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $UpdateProfilePicCopyWith(UpdateProfilePic value, $Res Function(UpdateProfilePic) _then) = _$UpdateProfilePicCopyWithImpl;
@useResult
$Res call({
 String imageUrl, String publicId
});




}
/// @nodoc
class _$UpdateProfilePicCopyWithImpl<$Res>
    implements $UpdateProfilePicCopyWith<$Res> {
  _$UpdateProfilePicCopyWithImpl(this._self, this._then);

  final UpdateProfilePic _self;
  final $Res Function(UpdateProfilePic) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? imageUrl = null,Object? publicId = null,}) {
  return _then(UpdateProfilePic(
imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,publicId: null == publicId ? _self.publicId : publicId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AddProduct implements AuthEvent {
  const AddProduct({required final  List<XFile> images, required this.name, required this.category, required this.description, required this.price}): _images = images;
  

 final  List<XFile> _images;
 List<XFile> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

 final  String name;
 final  String category;
 final  String description;
 final  double price;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddProductCopyWith<AddProduct> get copyWith => _$AddProductCopyWithImpl<AddProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddProduct&&const DeepCollectionEquality().equals(other._images, _images)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_images),name,category,description,price);

@override
String toString() {
  return 'AuthEvent.addProduct(images: $images, name: $name, category: $category, description: $description, price: $price)';
}


}

/// @nodoc
abstract mixin class $AddProductCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $AddProductCopyWith(AddProduct value, $Res Function(AddProduct) _then) = _$AddProductCopyWithImpl;
@useResult
$Res call({
 List<XFile> images, String name, String category, String description, double price
});




}
/// @nodoc
class _$AddProductCopyWithImpl<$Res>
    implements $AddProductCopyWith<$Res> {
  _$AddProductCopyWithImpl(this._self, this._then);

  final AddProduct _self;
  final $Res Function(AddProduct) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? images = null,Object? name = null,Object? category = null,Object? description = null,Object? price = null,}) {
  return _then(AddProduct(
images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<XFile>,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$AuthState {

 bool get isLoading; bool get isError; UserModel? get user; Failure? get failure; bool get isTokenValid;
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStateCopyWith<AuthState> get copyWith => _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isError, isError) || other.isError == isError)&&(identical(other.user, user) || other.user == user)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.isTokenValid, isTokenValid) || other.isTokenValid == isTokenValid));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isError,user,failure,isTokenValid);

@override
String toString() {
  return 'AuthState(isLoading: $isLoading, isError: $isError, user: $user, failure: $failure, isTokenValid: $isTokenValid)';
}


}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res>  {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) = _$AuthStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isError, UserModel? user, Failure? failure, bool isTokenValid
});


$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$AuthStateCopyWithImpl<$Res>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isError = null,Object? user = freezed,Object? failure = freezed,Object? isTokenValid = null,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isError: null == isError ? _self.isError : isError // ignore: cast_nullable_to_non_nullable
as bool,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,isTokenValid: null == isTokenValid ? _self.isTokenValid : isTokenValid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthState value)  $default,){
final _that = this;
switch (_that) {
case _AuthState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool isError,  UserModel? user,  Failure? failure,  bool isTokenValid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.isLoading,_that.isError,_that.user,_that.failure,_that.isTokenValid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool isError,  UserModel? user,  Failure? failure,  bool isTokenValid)  $default,) {final _that = this;
switch (_that) {
case _AuthState():
return $default(_that.isLoading,_that.isError,_that.user,_that.failure,_that.isTokenValid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool isError,  UserModel? user,  Failure? failure,  bool isTokenValid)?  $default,) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.isLoading,_that.isError,_that.user,_that.failure,_that.isTokenValid);case _:
  return null;

}
}

}

/// @nodoc


class _AuthState implements AuthState {
  const _AuthState({required this.isLoading, required this.isError, this.user, this.failure, required this.isTokenValid});
  

@override final  bool isLoading;
@override final  bool isError;
@override final  UserModel? user;
@override final  Failure? failure;
@override final  bool isTokenValid;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthStateCopyWith<_AuthState> get copyWith => __$AuthStateCopyWithImpl<_AuthState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isError, isError) || other.isError == isError)&&(identical(other.user, user) || other.user == user)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.isTokenValid, isTokenValid) || other.isTokenValid == isTokenValid));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isError,user,failure,isTokenValid);

@override
String toString() {
  return 'AuthState(isLoading: $isLoading, isError: $isError, user: $user, failure: $failure, isTokenValid: $isTokenValid)';
}


}

/// @nodoc
abstract mixin class _$AuthStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthStateCopyWith(_AuthState value, $Res Function(_AuthState) _then) = __$AuthStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isError, UserModel? user, Failure? failure, bool isTokenValid
});


@override $FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$AuthStateCopyWithImpl<$Res>
    implements _$AuthStateCopyWith<$Res> {
  __$AuthStateCopyWithImpl(this._self, this._then);

  final _AuthState _self;
  final $Res Function(_AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isError = null,Object? user = freezed,Object? failure = freezed,Object? isTokenValid = null,}) {
  return _then(_AuthState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isError: null == isError ? _self.isError : isError // ignore: cast_nullable_to_non_nullable
as bool,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,isTokenValid: null == isTokenValid ? _self.isTokenValid : isTokenValid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
