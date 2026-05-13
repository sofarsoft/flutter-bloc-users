// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_list_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserListEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserListEvent()';
}


}

/// @nodoc
class $UserListEventCopyWith<$Res>  {
$UserListEventCopyWith(UserListEvent _, $Res Function(UserListEvent) __);
}


/// Adds pattern-matching-related methods to [UserListEvent].
extension UserListEventPatterns on UserListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UserListFetchUsersEvent value)?  fetchUsers,TResult Function( UserListShowUserDetailsEvent value)?  showDetails,TResult Function( UserListHideUserDetailsEvent value)?  hideDetails,TResult Function( UserListStartEditingDetailsEvent value)?  startEditingDetails,TResult Function( UserListDiscardEditChangesEvent value)?  discardEditChanges,TResult Function( UserListSaveEditChangesEvent value)?  saveEditChanges,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UserListFetchUsersEvent() when fetchUsers != null:
return fetchUsers(_that);case UserListShowUserDetailsEvent() when showDetails != null:
return showDetails(_that);case UserListHideUserDetailsEvent() when hideDetails != null:
return hideDetails(_that);case UserListStartEditingDetailsEvent() when startEditingDetails != null:
return startEditingDetails(_that);case UserListDiscardEditChangesEvent() when discardEditChanges != null:
return discardEditChanges(_that);case UserListSaveEditChangesEvent() when saveEditChanges != null:
return saveEditChanges(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UserListFetchUsersEvent value)  fetchUsers,required TResult Function( UserListShowUserDetailsEvent value)  showDetails,required TResult Function( UserListHideUserDetailsEvent value)  hideDetails,required TResult Function( UserListStartEditingDetailsEvent value)  startEditingDetails,required TResult Function( UserListDiscardEditChangesEvent value)  discardEditChanges,required TResult Function( UserListSaveEditChangesEvent value)  saveEditChanges,}){
final _that = this;
switch (_that) {
case UserListFetchUsersEvent():
return fetchUsers(_that);case UserListShowUserDetailsEvent():
return showDetails(_that);case UserListHideUserDetailsEvent():
return hideDetails(_that);case UserListStartEditingDetailsEvent():
return startEditingDetails(_that);case UserListDiscardEditChangesEvent():
return discardEditChanges(_that);case UserListSaveEditChangesEvent():
return saveEditChanges(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UserListFetchUsersEvent value)?  fetchUsers,TResult? Function( UserListShowUserDetailsEvent value)?  showDetails,TResult? Function( UserListHideUserDetailsEvent value)?  hideDetails,TResult? Function( UserListStartEditingDetailsEvent value)?  startEditingDetails,TResult? Function( UserListDiscardEditChangesEvent value)?  discardEditChanges,TResult? Function( UserListSaveEditChangesEvent value)?  saveEditChanges,}){
final _that = this;
switch (_that) {
case UserListFetchUsersEvent() when fetchUsers != null:
return fetchUsers(_that);case UserListShowUserDetailsEvent() when showDetails != null:
return showDetails(_that);case UserListHideUserDetailsEvent() when hideDetails != null:
return hideDetails(_that);case UserListStartEditingDetailsEvent() when startEditingDetails != null:
return startEditingDetails(_that);case UserListDiscardEditChangesEvent() when discardEditChanges != null:
return discardEditChanges(_that);case UserListSaveEditChangesEvent() when saveEditChanges != null:
return saveEditChanges(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetchUsers,TResult Function( String selectedUserId)?  showDetails,TResult Function()?  hideDetails,TResult Function()?  startEditingDetails,TResult Function()?  discardEditChanges,TResult Function( User updatedUser)?  saveEditChanges,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UserListFetchUsersEvent() when fetchUsers != null:
return fetchUsers();case UserListShowUserDetailsEvent() when showDetails != null:
return showDetails(_that.selectedUserId);case UserListHideUserDetailsEvent() when hideDetails != null:
return hideDetails();case UserListStartEditingDetailsEvent() when startEditingDetails != null:
return startEditingDetails();case UserListDiscardEditChangesEvent() when discardEditChanges != null:
return discardEditChanges();case UserListSaveEditChangesEvent() when saveEditChanges != null:
return saveEditChanges(_that.updatedUser);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetchUsers,required TResult Function( String selectedUserId)  showDetails,required TResult Function()  hideDetails,required TResult Function()  startEditingDetails,required TResult Function()  discardEditChanges,required TResult Function( User updatedUser)  saveEditChanges,}) {final _that = this;
switch (_that) {
case UserListFetchUsersEvent():
return fetchUsers();case UserListShowUserDetailsEvent():
return showDetails(_that.selectedUserId);case UserListHideUserDetailsEvent():
return hideDetails();case UserListStartEditingDetailsEvent():
return startEditingDetails();case UserListDiscardEditChangesEvent():
return discardEditChanges();case UserListSaveEditChangesEvent():
return saveEditChanges(_that.updatedUser);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetchUsers,TResult? Function( String selectedUserId)?  showDetails,TResult? Function()?  hideDetails,TResult? Function()?  startEditingDetails,TResult? Function()?  discardEditChanges,TResult? Function( User updatedUser)?  saveEditChanges,}) {final _that = this;
switch (_that) {
case UserListFetchUsersEvent() when fetchUsers != null:
return fetchUsers();case UserListShowUserDetailsEvent() when showDetails != null:
return showDetails(_that.selectedUserId);case UserListHideUserDetailsEvent() when hideDetails != null:
return hideDetails();case UserListStartEditingDetailsEvent() when startEditingDetails != null:
return startEditingDetails();case UserListDiscardEditChangesEvent() when discardEditChanges != null:
return discardEditChanges();case UserListSaveEditChangesEvent() when saveEditChanges != null:
return saveEditChanges(_that.updatedUser);case _:
  return null;

}
}

}

/// @nodoc


class UserListFetchUsersEvent implements UserListEvent {
  const UserListFetchUsersEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserListFetchUsersEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserListEvent.fetchUsers()';
}


}




/// @nodoc


class UserListShowUserDetailsEvent implements UserListEvent {
  const UserListShowUserDetailsEvent({required this.selectedUserId});
  

 final  String selectedUserId;

/// Create a copy of UserListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserListShowUserDetailsEventCopyWith<UserListShowUserDetailsEvent> get copyWith => _$UserListShowUserDetailsEventCopyWithImpl<UserListShowUserDetailsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserListShowUserDetailsEvent&&(identical(other.selectedUserId, selectedUserId) || other.selectedUserId == selectedUserId));
}


@override
int get hashCode => Object.hash(runtimeType,selectedUserId);

@override
String toString() {
  return 'UserListEvent.showDetails(selectedUserId: $selectedUserId)';
}


}

/// @nodoc
abstract mixin class $UserListShowUserDetailsEventCopyWith<$Res> implements $UserListEventCopyWith<$Res> {
  factory $UserListShowUserDetailsEventCopyWith(UserListShowUserDetailsEvent value, $Res Function(UserListShowUserDetailsEvent) _then) = _$UserListShowUserDetailsEventCopyWithImpl;
@useResult
$Res call({
 String selectedUserId
});




}
/// @nodoc
class _$UserListShowUserDetailsEventCopyWithImpl<$Res>
    implements $UserListShowUserDetailsEventCopyWith<$Res> {
  _$UserListShowUserDetailsEventCopyWithImpl(this._self, this._then);

  final UserListShowUserDetailsEvent _self;
  final $Res Function(UserListShowUserDetailsEvent) _then;

/// Create a copy of UserListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? selectedUserId = null,}) {
  return _then(UserListShowUserDetailsEvent(
selectedUserId: null == selectedUserId ? _self.selectedUserId : selectedUserId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UserListHideUserDetailsEvent implements UserListEvent {
  const UserListHideUserDetailsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserListHideUserDetailsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserListEvent.hideDetails()';
}


}




/// @nodoc


class UserListStartEditingDetailsEvent implements UserListEvent {
  const UserListStartEditingDetailsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserListStartEditingDetailsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserListEvent.startEditingDetails()';
}


}




/// @nodoc


class UserListDiscardEditChangesEvent implements UserListEvent {
  const UserListDiscardEditChangesEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserListDiscardEditChangesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserListEvent.discardEditChanges()';
}


}




/// @nodoc


class UserListSaveEditChangesEvent implements UserListEvent {
  const UserListSaveEditChangesEvent({required this.updatedUser});
  

 final  User updatedUser;

/// Create a copy of UserListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserListSaveEditChangesEventCopyWith<UserListSaveEditChangesEvent> get copyWith => _$UserListSaveEditChangesEventCopyWithImpl<UserListSaveEditChangesEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserListSaveEditChangesEvent&&(identical(other.updatedUser, updatedUser) || other.updatedUser == updatedUser));
}


@override
int get hashCode => Object.hash(runtimeType,updatedUser);

@override
String toString() {
  return 'UserListEvent.saveEditChanges(updatedUser: $updatedUser)';
}


}

/// @nodoc
abstract mixin class $UserListSaveEditChangesEventCopyWith<$Res> implements $UserListEventCopyWith<$Res> {
  factory $UserListSaveEditChangesEventCopyWith(UserListSaveEditChangesEvent value, $Res Function(UserListSaveEditChangesEvent) _then) = _$UserListSaveEditChangesEventCopyWithImpl;
@useResult
$Res call({
 User updatedUser
});


$UserCopyWith<$Res> get updatedUser;

}
/// @nodoc
class _$UserListSaveEditChangesEventCopyWithImpl<$Res>
    implements $UserListSaveEditChangesEventCopyWith<$Res> {
  _$UserListSaveEditChangesEventCopyWithImpl(this._self, this._then);

  final UserListSaveEditChangesEvent _self;
  final $Res Function(UserListSaveEditChangesEvent) _then;

/// Create a copy of UserListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? updatedUser = null,}) {
  return _then(UserListSaveEditChangesEvent(
updatedUser: null == updatedUser ? _self.updatedUser : updatedUser // ignore: cast_nullable_to_non_nullable
as User,
  ));
}

/// Create a copy of UserListEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get updatedUser {
  
  return $UserCopyWith<$Res>(_self.updatedUser, (value) {
    return _then(_self.copyWith(updatedUser: value));
  });
}
}

// dart format on
