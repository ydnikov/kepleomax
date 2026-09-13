class UnreadCountUpdate {
  const UnreadCountUpdate({
    required this.chatId,
    required this.newUnreadCount,
  });

  factory UnreadCountUpdate.fromJson(Map<String, dynamic> json) =>
      UnreadCountUpdate(
        chatId: json['chat_id'] as int,
        newUnreadCount: json['new_unread_count'] as int,
      );

  final int chatId;
  final int newUnreadCount;
}
