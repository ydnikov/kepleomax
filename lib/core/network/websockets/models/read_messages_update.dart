class ReadMessagesUpdate {
  const ReadMessagesUpdate({
    required this.chatId,
    required this.toMessageId,
    required this.userId,
  });

  factory ReadMessagesUpdate.fromJson(Map<String, dynamic> json) =>
      ReadMessagesUpdate(
        chatId: json['chat_id'] as int,
        toMessageId: json['to_message_id'] as int,
        userId: json['user_id'] as int,
      );

  final int chatId;
  final int toMessageId;
  final int userId;
}
