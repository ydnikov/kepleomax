part of 'messenger_repository.dart';

extension _OnReadMessagesExtension on MessengerRepositoryImpl {
  Future<void> _onReadMessages(ReadMessagesUpdate update) async {
    final fromCurrentUser = update.userId == AuthController.currentUserId;

    _chatsLocal
        .readMessages(
          update.chatId,
          newLastId: fromCurrentUser ? update.toMessageId : null,
          newLastIdOtherUser: fromCurrentUser ? null : update.toMessageId,
        )
        .ignore();
    NotificationService.instance
        .closeNotifications(update.toMessageId, toMessageId: update.toMessageId)
        .ignore();

    if (_currentChatsCollection != null) {
      final newList = _currentChatsCollection!.chats.map((chat) {
        if (chat.id != update.chatId) return chat;

        if (fromCurrentUser) {
          return chat.copyWith(lastReadMessageId: update.toMessageId);
        } else {
          return chat.copyWith(lastReadMessageIdOtherUser: update.toMessageId);
        }
      });
      _emitChatsCollection(ChatsCollection(chats: newList.toList()));
    }
  }
}
