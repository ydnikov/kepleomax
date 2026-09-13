part of 'messenger_repository.dart';

extension _OnUnreadCountUpdateExtension on MessengerRepositoryImpl {
  Future<void> _onUnreadCountUpdate(UnreadCountUpdate update) async {
    _chatsLocal
        .updateUnreadCount(update.chatId, newUnreadCount: update.newUnreadCount)
        .ignore();

    if (_currentChatsCollection == null) return;

    final newChats = _currentChatsCollection!.chats.map((chat) {
      if (chat.id != update.chatId) return chat;

      return chat.copyWith(unreadCount: update.newUnreadCount);
    }).toList();

    _emitChatsCollection(ChatsCollection(chats: newChats));
  }
}
