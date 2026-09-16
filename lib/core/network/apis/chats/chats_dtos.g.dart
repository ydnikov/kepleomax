// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chats_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatResponse _$ChatResponseFromJson(Map<String, dynamic> json) => ChatResponse(
  data: json['data'] == null
      ? null
      : ChatDto.fromJson(json['data'] as Map<String, dynamic>),
  message: json['message'] as String?,
);

ChatsResponse _$ChatsResponseFromJson(Map<String, dynamic> json) =>
    ChatsResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ChatDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
    );
