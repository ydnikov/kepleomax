// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$ChannelRequestDtoToJson(ChannelRequestDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'image': ?instance.image,
      'description': instance.description,
      'tag': instance.tag,
    };

CreateNewChannelResponseDto _$CreateNewChannelResponseDtoFromJson(
  Map<String, dynamic> json,
) => CreateNewChannelResponseDto(
  data: json['data'] == null
      ? null
      : ChatDto.fromJson(json['data'] as Map<String, dynamic>),
  message: json['message'] as String?,
);

GetSubscribersCountResponseDto _$GetSubscribersCountResponseDtoFromJson(
  Map<String, dynamic> json,
) => GetSubscribersCountResponseDto(
  count: (json['count'] as num?)?.toInt(),
  message: json['message'] as String?,
);

GetSubscribersResponseDto _$GetSubscribersResponseDtoFromJson(
  Map<String, dynamic> json,
) => GetSubscribersResponseDto(
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => UserDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalCount: (json['total_count'] as num?)?.toInt(),
  offset: (json['offset'] as num?)?.toInt(),
  cursor: (json['cursor'] as num?)?.toInt(),
  message: json['message'] as String?,
);

ChannelDataDto _$ChannelDataDtoFromJson(Map<String, dynamic> json) =>
    ChannelDataDto(
      id: (json['id'] as num).toInt(),
      channelName: json['channel_name'] as String,
      description: json['description'] as String,
      image: json['image'] as String?,
      isOfficial: json['is_official'] as bool,
      userChannelRole: $enumDecode(_$UserChannelRoleDtoEnumMap, json['role']),
      tag: json['tag'] as String,
      subsCount: (json['subs_count'] as num).toInt(),
      createdAt: (json['channel_created_at'] as num).toInt(),
    );

Map<String, dynamic> _$ChannelDataDtoToJson(ChannelDataDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'channel_name': instance.channelName,
      'description': instance.description,
      'image': instance.image,
      'is_official': instance.isOfficial,
      'role': _$UserChannelRoleDtoEnumMap[instance.userChannelRole]!,
      'tag': instance.tag,
      'subs_count': instance.subsCount,
      'channel_created_at': instance.createdAt,
    };

const _$UserChannelRoleDtoEnumMap = {
  UserChannelRoleDto.owner: 'owner',
  UserChannelRoleDto.subscriber: 'subscriber',
  UserChannelRoleDto.none: 'none',
  UserChannelRoleDto.keepCurrent: 'keep_current',
};
