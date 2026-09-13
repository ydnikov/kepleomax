// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Chat {

 int get id; User get otherUser; ChannelData? get channelData; Message? get lastMessage; bool get fromCache; int get unreadCount; DateTime get createdAt; int get lastReadMessageId; int? get lastReadMessageIdOtherUser; MessageDraft? get draft; DateTime? get lastTypingActivityTime;
/// Create a copy of Chat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatCopyWith<Chat> get copyWith => _$ChatCopyWithImpl<Chat>(this as Chat, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Chat&&(identical(other.id, id) || other.id == id)&&(identical(other.otherUser, otherUser) || other.otherUser == otherUser)&&(identical(other.channelData, channelData) || other.channelData == channelData)&&(identical(other.lastMessage, lastMessage) || other.lastMessage == lastMessage)&&(identical(other.fromCache, fromCache) || other.fromCache == fromCache)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastReadMessageId, lastReadMessageId) || other.lastReadMessageId == lastReadMessageId)&&(identical(other.lastReadMessageIdOtherUser, lastReadMessageIdOtherUser) || other.lastReadMessageIdOtherUser == lastReadMessageIdOtherUser)&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.lastTypingActivityTime, lastTypingActivityTime) || other.lastTypingActivityTime == lastTypingActivityTime));
}


@override
int get hashCode => Object.hash(runtimeType,id,otherUser,channelData,lastMessage,fromCache,unreadCount,createdAt,lastReadMessageId,lastReadMessageIdOtherUser,draft,lastTypingActivityTime);

@override
String toString() {
  return 'Chat(id: $id, otherUser: $otherUser, channelData: $channelData, lastMessage: $lastMessage, fromCache: $fromCache, unreadCount: $unreadCount, createdAt: $createdAt, lastReadMessageId: $lastReadMessageId, lastReadMessageIdOtherUser: $lastReadMessageIdOtherUser, draft: $draft, lastTypingActivityTime: $lastTypingActivityTime)';
}


}

/// @nodoc
abstract mixin class $ChatCopyWith<$Res>  {
  factory $ChatCopyWith(Chat value, $Res Function(Chat) _then) = _$ChatCopyWithImpl;
@useResult
$Res call({
 int id, User otherUser, ChannelData? channelData, Message? lastMessage, bool fromCache, int unreadCount, DateTime createdAt, int lastReadMessageId, int? lastReadMessageIdOtherUser, MessageDraft? draft, DateTime? lastTypingActivityTime
});


$UserCopyWith<$Res> get otherUser;$ChannelDataCopyWith<$Res>? get channelData;$MessageCopyWith<$Res>? get lastMessage;$MessageDraftCopyWith<$Res>? get draft;

}
/// @nodoc
class _$ChatCopyWithImpl<$Res>
    implements $ChatCopyWith<$Res> {
  _$ChatCopyWithImpl(this._self, this._then);

  final Chat _self;
  final $Res Function(Chat) _then;

/// Create a copy of Chat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? otherUser = null,Object? channelData = freezed,Object? lastMessage = freezed,Object? fromCache = null,Object? unreadCount = null,Object? createdAt = null,Object? lastReadMessageId = null,Object? lastReadMessageIdOtherUser = freezed,Object? draft = freezed,Object? lastTypingActivityTime = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,otherUser: null == otherUser ? _self.otherUser : otherUser // ignore: cast_nullable_to_non_nullable
as User,channelData: freezed == channelData ? _self.channelData : channelData // ignore: cast_nullable_to_non_nullable
as ChannelData?,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as Message?,fromCache: null == fromCache ? _self.fromCache : fromCache // ignore: cast_nullable_to_non_nullable
as bool,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastReadMessageId: null == lastReadMessageId ? _self.lastReadMessageId : lastReadMessageId // ignore: cast_nullable_to_non_nullable
as int,lastReadMessageIdOtherUser: freezed == lastReadMessageIdOtherUser ? _self.lastReadMessageIdOtherUser : lastReadMessageIdOtherUser // ignore: cast_nullable_to_non_nullable
as int?,draft: freezed == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as MessageDraft?,lastTypingActivityTime: freezed == lastTypingActivityTime ? _self.lastTypingActivityTime : lastTypingActivityTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of Chat
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get otherUser {
  
  return $UserCopyWith<$Res>(_self.otherUser, (value) {
    return _then(_self.copyWith(otherUser: value));
  });
}/// Create a copy of Chat
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelDataCopyWith<$Res>? get channelData {
    if (_self.channelData == null) {
    return null;
  }

  return $ChannelDataCopyWith<$Res>(_self.channelData!, (value) {
    return _then(_self.copyWith(channelData: value));
  });
}/// Create a copy of Chat
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageCopyWith<$Res>? get lastMessage {
    if (_self.lastMessage == null) {
    return null;
  }

  return $MessageCopyWith<$Res>(_self.lastMessage!, (value) {
    return _then(_self.copyWith(lastMessage: value));
  });
}/// Create a copy of Chat
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageDraftCopyWith<$Res>? get draft {
    if (_self.draft == null) {
    return null;
  }

  return $MessageDraftCopyWith<$Res>(_self.draft!, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}


/// Adds pattern-matching-related methods to [Chat].
extension ChatPatterns on Chat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Chat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Chat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Chat value)  $default,){
final _that = this;
switch (_that) {
case _Chat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Chat value)?  $default,){
final _that = this;
switch (_that) {
case _Chat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  User otherUser,  ChannelData? channelData,  Message? lastMessage,  bool fromCache,  int unreadCount,  DateTime createdAt,  int lastReadMessageId,  int? lastReadMessageIdOtherUser,  MessageDraft? draft,  DateTime? lastTypingActivityTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Chat() when $default != null:
return $default(_that.id,_that.otherUser,_that.channelData,_that.lastMessage,_that.fromCache,_that.unreadCount,_that.createdAt,_that.lastReadMessageId,_that.lastReadMessageIdOtherUser,_that.draft,_that.lastTypingActivityTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  User otherUser,  ChannelData? channelData,  Message? lastMessage,  bool fromCache,  int unreadCount,  DateTime createdAt,  int lastReadMessageId,  int? lastReadMessageIdOtherUser,  MessageDraft? draft,  DateTime? lastTypingActivityTime)  $default,) {final _that = this;
switch (_that) {
case _Chat():
return $default(_that.id,_that.otherUser,_that.channelData,_that.lastMessage,_that.fromCache,_that.unreadCount,_that.createdAt,_that.lastReadMessageId,_that.lastReadMessageIdOtherUser,_that.draft,_that.lastTypingActivityTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  User otherUser,  ChannelData? channelData,  Message? lastMessage,  bool fromCache,  int unreadCount,  DateTime createdAt,  int lastReadMessageId,  int? lastReadMessageIdOtherUser,  MessageDraft? draft,  DateTime? lastTypingActivityTime)?  $default,) {final _that = this;
switch (_that) {
case _Chat() when $default != null:
return $default(_that.id,_that.otherUser,_that.channelData,_that.lastMessage,_that.fromCache,_that.unreadCount,_that.createdAt,_that.lastReadMessageId,_that.lastReadMessageIdOtherUser,_that.draft,_that.lastTypingActivityTime);case _:
  return null;

}
}

}

/// @nodoc


class _Chat extends Chat {
  const _Chat({required this.id, required this.otherUser, required this.channelData, required this.lastMessage, required this.fromCache, required this.unreadCount, required this.createdAt, required this.lastReadMessageId, required this.lastReadMessageIdOtherUser, this.draft, this.lastTypingActivityTime}): super._();
  

@override final  int id;
@override final  User otherUser;
@override final  ChannelData? channelData;
@override final  Message? lastMessage;
@override final  bool fromCache;
@override final  int unreadCount;
@override final  DateTime createdAt;
@override final  int lastReadMessageId;
@override final  int? lastReadMessageIdOtherUser;
@override final  MessageDraft? draft;
@override final  DateTime? lastTypingActivityTime;

/// Create a copy of Chat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatCopyWith<_Chat> get copyWith => __$ChatCopyWithImpl<_Chat>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Chat&&(identical(other.id, id) || other.id == id)&&(identical(other.otherUser, otherUser) || other.otherUser == otherUser)&&(identical(other.channelData, channelData) || other.channelData == channelData)&&(identical(other.lastMessage, lastMessage) || other.lastMessage == lastMessage)&&(identical(other.fromCache, fromCache) || other.fromCache == fromCache)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastReadMessageId, lastReadMessageId) || other.lastReadMessageId == lastReadMessageId)&&(identical(other.lastReadMessageIdOtherUser, lastReadMessageIdOtherUser) || other.lastReadMessageIdOtherUser == lastReadMessageIdOtherUser)&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.lastTypingActivityTime, lastTypingActivityTime) || other.lastTypingActivityTime == lastTypingActivityTime));
}


@override
int get hashCode => Object.hash(runtimeType,id,otherUser,channelData,lastMessage,fromCache,unreadCount,createdAt,lastReadMessageId,lastReadMessageIdOtherUser,draft,lastTypingActivityTime);

@override
String toString() {
  return 'Chat(id: $id, otherUser: $otherUser, channelData: $channelData, lastMessage: $lastMessage, fromCache: $fromCache, unreadCount: $unreadCount, createdAt: $createdAt, lastReadMessageId: $lastReadMessageId, lastReadMessageIdOtherUser: $lastReadMessageIdOtherUser, draft: $draft, lastTypingActivityTime: $lastTypingActivityTime)';
}


}

/// @nodoc
abstract mixin class _$ChatCopyWith<$Res> implements $ChatCopyWith<$Res> {
  factory _$ChatCopyWith(_Chat value, $Res Function(_Chat) _then) = __$ChatCopyWithImpl;
@override @useResult
$Res call({
 int id, User otherUser, ChannelData? channelData, Message? lastMessage, bool fromCache, int unreadCount, DateTime createdAt, int lastReadMessageId, int? lastReadMessageIdOtherUser, MessageDraft? draft, DateTime? lastTypingActivityTime
});


@override $UserCopyWith<$Res> get otherUser;@override $ChannelDataCopyWith<$Res>? get channelData;@override $MessageCopyWith<$Res>? get lastMessage;@override $MessageDraftCopyWith<$Res>? get draft;

}
/// @nodoc
class __$ChatCopyWithImpl<$Res>
    implements _$ChatCopyWith<$Res> {
  __$ChatCopyWithImpl(this._self, this._then);

  final _Chat _self;
  final $Res Function(_Chat) _then;

/// Create a copy of Chat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? otherUser = null,Object? channelData = freezed,Object? lastMessage = freezed,Object? fromCache = null,Object? unreadCount = null,Object? createdAt = null,Object? lastReadMessageId = null,Object? lastReadMessageIdOtherUser = freezed,Object? draft = freezed,Object? lastTypingActivityTime = freezed,}) {
  return _then(_Chat(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,otherUser: null == otherUser ? _self.otherUser : otherUser // ignore: cast_nullable_to_non_nullable
as User,channelData: freezed == channelData ? _self.channelData : channelData // ignore: cast_nullable_to_non_nullable
as ChannelData?,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as Message?,fromCache: null == fromCache ? _self.fromCache : fromCache // ignore: cast_nullable_to_non_nullable
as bool,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastReadMessageId: null == lastReadMessageId ? _self.lastReadMessageId : lastReadMessageId // ignore: cast_nullable_to_non_nullable
as int,lastReadMessageIdOtherUser: freezed == lastReadMessageIdOtherUser ? _self.lastReadMessageIdOtherUser : lastReadMessageIdOtherUser // ignore: cast_nullable_to_non_nullable
as int?,draft: freezed == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as MessageDraft?,lastTypingActivityTime: freezed == lastTypingActivityTime ? _self.lastTypingActivityTime : lastTypingActivityTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of Chat
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get otherUser {
  
  return $UserCopyWith<$Res>(_self.otherUser, (value) {
    return _then(_self.copyWith(otherUser: value));
  });
}/// Create a copy of Chat
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelDataCopyWith<$Res>? get channelData {
    if (_self.channelData == null) {
    return null;
  }

  return $ChannelDataCopyWith<$Res>(_self.channelData!, (value) {
    return _then(_self.copyWith(channelData: value));
  });
}/// Create a copy of Chat
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageCopyWith<$Res>? get lastMessage {
    if (_self.lastMessage == null) {
    return null;
  }

  return $MessageCopyWith<$Res>(_self.lastMessage!, (value) {
    return _then(_self.copyWith(lastMessage: value));
  });
}/// Create a copy of Chat
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageDraftCopyWith<$Res>? get draft {
    if (_self.draft == null) {
    return null;
  }

  return $MessageDraftCopyWith<$Res>(_self.draft!, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc
mixin _$ChannelData {

 int get id;// equals to chat_id
 String get name; String get description; String get tag; String? get image; bool get isOfficial; UserChannelRole get userRole; int get subsCount; DateTime get createdAt;
/// Create a copy of ChannelData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelDataCopyWith<ChannelData> get copyWith => _$ChannelDataCopyWithImpl<ChannelData>(this as ChannelData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.image, image) || other.image == image)&&(identical(other.isOfficial, isOfficial) || other.isOfficial == isOfficial)&&(identical(other.userRole, userRole) || other.userRole == userRole)&&(identical(other.subsCount, subsCount) || other.subsCount == subsCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,tag,image,isOfficial,userRole,subsCount,createdAt);

@override
String toString() {
  return 'ChannelData(id: $id, name: $name, description: $description, tag: $tag, image: $image, isOfficial: $isOfficial, userRole: $userRole, subsCount: $subsCount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ChannelDataCopyWith<$Res>  {
  factory $ChannelDataCopyWith(ChannelData value, $Res Function(ChannelData) _then) = _$ChannelDataCopyWithImpl;
@useResult
$Res call({
 int id, String name, String description, String tag, String? image, bool isOfficial, UserChannelRole userRole, int subsCount, DateTime createdAt
});




}
/// @nodoc
class _$ChannelDataCopyWithImpl<$Res>
    implements $ChannelDataCopyWith<$Res> {
  _$ChannelDataCopyWithImpl(this._self, this._then);

  final ChannelData _self;
  final $Res Function(ChannelData) _then;

/// Create a copy of ChannelData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? tag = null,Object? image = freezed,Object? isOfficial = null,Object? userRole = null,Object? subsCount = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,isOfficial: null == isOfficial ? _self.isOfficial : isOfficial // ignore: cast_nullable_to_non_nullable
as bool,userRole: null == userRole ? _self.userRole : userRole // ignore: cast_nullable_to_non_nullable
as UserChannelRole,subsCount: null == subsCount ? _self.subsCount : subsCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelData].
extension ChannelDataPatterns on ChannelData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelData value)  $default,){
final _that = this;
switch (_that) {
case _ChannelData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelData value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String description,  String tag,  String? image,  bool isOfficial,  UserChannelRole userRole,  int subsCount,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelData() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.tag,_that.image,_that.isOfficial,_that.userRole,_that.subsCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String description,  String tag,  String? image,  bool isOfficial,  UserChannelRole userRole,  int subsCount,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _ChannelData():
return $default(_that.id,_that.name,_that.description,_that.tag,_that.image,_that.isOfficial,_that.userRole,_that.subsCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String description,  String tag,  String? image,  bool isOfficial,  UserChannelRole userRole,  int subsCount,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ChannelData() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.tag,_that.image,_that.isOfficial,_that.userRole,_that.subsCount,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelData extends ChannelData {
  const _ChannelData({required this.id, required this.name, required this.description, required this.tag, required this.image, required this.isOfficial, required this.userRole, required this.subsCount, required this.createdAt}): super._();
  

@override final  int id;
// equals to chat_id
@override final  String name;
@override final  String description;
@override final  String tag;
@override final  String? image;
@override final  bool isOfficial;
@override final  UserChannelRole userRole;
@override final  int subsCount;
@override final  DateTime createdAt;

/// Create a copy of ChannelData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelDataCopyWith<_ChannelData> get copyWith => __$ChannelDataCopyWithImpl<_ChannelData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.image, image) || other.image == image)&&(identical(other.isOfficial, isOfficial) || other.isOfficial == isOfficial)&&(identical(other.userRole, userRole) || other.userRole == userRole)&&(identical(other.subsCount, subsCount) || other.subsCount == subsCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,tag,image,isOfficial,userRole,subsCount,createdAt);

@override
String toString() {
  return 'ChannelData(id: $id, name: $name, description: $description, tag: $tag, image: $image, isOfficial: $isOfficial, userRole: $userRole, subsCount: $subsCount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ChannelDataCopyWith<$Res> implements $ChannelDataCopyWith<$Res> {
  factory _$ChannelDataCopyWith(_ChannelData value, $Res Function(_ChannelData) _then) = __$ChannelDataCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String description, String tag, String? image, bool isOfficial, UserChannelRole userRole, int subsCount, DateTime createdAt
});




}
/// @nodoc
class __$ChannelDataCopyWithImpl<$Res>
    implements _$ChannelDataCopyWith<$Res> {
  __$ChannelDataCopyWithImpl(this._self, this._then);

  final _ChannelData _self;
  final $Res Function(_ChannelData) _then;

/// Create a copy of ChannelData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? tag = null,Object? image = freezed,Object? isOfficial = null,Object? userRole = null,Object? subsCount = null,Object? createdAt = null,}) {
  return _then(_ChannelData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,isOfficial: null == isOfficial ? _self.isOfficial : isOfficial // ignore: cast_nullable_to_non_nullable
as bool,userRole: null == userRole ? _self.userRole : userRole // ignore: cast_nullable_to_non_nullable
as UserChannelRole,subsCount: null == subsCount ? _self.subsCount : subsCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
