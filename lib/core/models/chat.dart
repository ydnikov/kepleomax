import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kepleomax/core/app_constants.dart';
import 'package:kepleomax/core/flavor.dart';
import 'package:kepleomax/core/models/message.dart';
import 'package:kepleomax/core/models/message_draft.dart';
import 'package:kepleomax/core/models/user.dart';
import 'package:kepleomax/core/network/apis/channels/channel_dtos.dart';
import 'package:kepleomax/core/network/apis/chats/chats_dtos.dart';

part 'chat.freezed.dart';

@freezed
abstract class Chat with _$Chat {
  const factory Chat({
    required int id,
    required User otherUser,
    required ChannelData? channelData,
    required Message? lastMessage,
    required bool fromCache,
    required int unreadCount,
    required DateTime createdAt,
    required int lastReadMessageId,
    required int? lastReadMessageIdOtherUser,
    MessageDraft? draft,
    DateTime? lastTypingActivityTime,
  }) = _Chat;

  const Chat._();

  factory Chat.fromDto(ChatDto dto, {bool fromCache = false}) => Chat(
    id: dto.id,
    otherUser: User.fromDto(dto.otherUser),
    lastMessage: dto.lastMessage == null ? null : Message.fromDto(dto.lastMessage!),
    draft: dto.draft,
    fromCache: fromCache,
    unreadCount: dto.unreadCount,
    createdAt: DateTime.fromMillisecondsSinceEpoch(dto.createdAt),
    lastReadMessageId: dto.lastReadMessageId,
    lastReadMessageIdOtherUser: dto.lastReadMessageIdOtherUser,
    channelData: dto.channelData == null
        ? null
        : ChannelData.fromDto(dto.channelData!),
  );

  factory Chat.emptyWithId(int id) => Chat(
    id: id,
    otherUser: User.loading(),
    fromCache: false,
    lastMessage: Message.loading(),
    unreadCount: 0,
    createdAt: DateTime(1970),
    lastReadMessageId: -1,
    lastReadMessageIdOtherUser: -1,
    channelData: null,
  );

  static bool isEmptyWithId(Chat chat) =>
      chat.id >= 0 &&
      chat.otherUser.id == User.loading().id &&
      chat.lastMessage?.id == Message.loading().id;

  static const int _loadingChatId = -1;

  factory Chat.loading() => Chat(
    id: _loadingChatId,
    otherUser: User.loading(),
    fromCache: false,
    lastMessage: Message.loading(),
    unreadCount: 0,
    createdAt: DateTime(1970),
    lastReadMessageId: -1,
    lastReadMessageIdOtherUser: -1,
    channelData: null,
  );

  bool get isTypingRightNow =>
      lastTypingActivityTime != null &&
      lastTypingActivityTime!.millisecondsSinceEpoch +
              AppConstants.showTypingAfterActivity.inMilliseconds >
          DateTime.now().millisecondsSinceEpoch;

  bool get isLoadingChat => id == _loadingChatId;

  bool get isChannel => channelData != null;
}

@freezed
abstract class ChannelData with _$ChannelData {
  const factory ChannelData({
    required int id, // equals to chat_id
    required String name,
    required String description,
    required String tag,
    required String? image,
    required bool isOfficial,
    required UserChannelRole userRole,
    required int subsCount,
    required DateTime createdAt,
  }) = _ChannelData;

  const ChannelData._();

  factory ChannelData.fromDto(ChannelDataDto dto) => ChannelData(
    id: dto.id,
    name: dto.channelName,
    description: dto.description,
    tag: dto.tag,
    image: dto.image,
    isOfficial: dto.isOfficial,
    userRole: UserChannelRole.fromDto(dto.userChannelRole),
    subsCount: dto.subsCount,
    createdAt: DateTime.fromMillisecondsSinceEpoch(dto.createdAt),
  );

  ChannelData keepRoleIfNeeded(UserChannelRole originalRole) {
    if (userRole == UserChannelRole.keepCurrent) {
      return copyWith(userRole: originalRole);
    }
    return this;
  }

  String get fullTag => '${flavor.baseUrl}/$tag';
}

enum UserChannelRole {
  owner,
  subscriber,
  none,
  keepCurrent;

  factory UserChannelRole.fromDto(UserChannelRoleDto dto) {
    switch (dto) {
      case UserChannelRoleDto.owner:
        return owner;
      case UserChannelRoleDto.subscriber:
        return subscriber;
      case UserChannelRoleDto.none:
        return none;
      case UserChannelRoleDto.keepCurrent:
        return keepCurrent;
    }
  }

  bool get isOwner => this == owner;

  bool get isSubscriber => this == subscriber;

  bool get isNone => this == none;
}
