import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kepleomax/core/network/apis/chats/chats_dtos.dart';
import 'package:kepleomax/core/network/common/user_dto.dart';

part 'channel_dtos.g.dart';

@JsonSerializable(createFactory: false, includeIfNull: false)
class ChannelRequestDto {
  const ChannelRequestDto({
    required this.name,
    required this.image,
    required this.description,
    required this.tag,
  });

  final String name;
  @JsonKey(name: 'image')
  final String? image;
  final String description;
  final String tag;

  Map<String, dynamic> toJson() => _$ChannelRequestDtoToJson(this);
}

@JsonSerializable(createToJson: false)
class CreateNewChannelResponseDto {
  const CreateNewChannelResponseDto({required this.data, required this.message});

  factory CreateNewChannelResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CreateNewChannelResponseDtoFromJson(json);

  final ChatDto? data;
  final String? message;
}

@JsonSerializable(createToJson: false)
class GetSubscribersCountResponseDto {
  const GetSubscribersCountResponseDto({required this.count, required this.message});

  factory GetSubscribersCountResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GetSubscribersCountResponseDtoFromJson(json);

  final int? count;
  final String? message;
}

@JsonSerializable(createToJson: false)
class GetSubscribersResponseDto {
  GetSubscribersResponseDto({
    required this.data,
    required this.totalCount,
    required this.offset,
    required this.cursor,
    required this.message,
  });

  factory GetSubscribersResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GetSubscribersResponseDtoFromJson(json);

  final List<UserDto>? data;
  @JsonKey(name: 'total_count')
  final int? totalCount;
  final int? offset;
  final int? cursor;
  final String? message;
}

@JsonSerializable()
class ChannelDataDto {
  const ChannelDataDto({
    required this.id,
    required this.channelName,
    required this.description,
    required this.image,
    required this.isOfficial,
    required this.userChannelRole,
    required this.tag,
    required this.subsCount,
    required this.createdAt,
  });

  factory ChannelDataDto.fromJson(Map<String, dynamic> json) =>
      _$ChannelDataDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ChannelDataDtoToJson(this);

  final int id;
  @JsonKey(name: 'channel_name')
  final String channelName;
  final String description;
  final String? image;
  @JsonKey(name: 'is_official')
  final bool isOfficial;
  @JsonKey(name: 'role')
  final UserChannelRoleDto userChannelRole;
  final String tag;
  @JsonKey(name: 'subs_count')
  final int subsCount;
  @JsonKey(name: 'channel_created_at')
  final int createdAt;
}

@JsonEnum()
enum UserChannelRoleDto {
  owner,
  subscriber,
  none,
  @JsonValue('keep_current')
  keepCurrent,
}
