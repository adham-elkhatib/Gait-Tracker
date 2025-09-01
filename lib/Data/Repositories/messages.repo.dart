//t2 Core Packages Imports
//t2 Dependencies Imports
//t3 Services
//t3 Models
import '../../core/Providers/FB RTDB/fbrtdb_repo.dart';
import '../Model/chat/message_model.dart';

//t1 Exports

class MessagesRepo extends RTDBRepo<Message> {
  MessagesRepo(String chatRoomId)
    : super(path: 'chat Room/$chatRoomId/messages', discardKey: true);

  @override
  Message? toModel(Object? data) {
    return Message.fromMap(
      (data as Map<Object?, Object?>?)?.map(
            (key, value) => MapEntry(key.toString(), value),
          ) ??
          {},
    );
  }

  @override
  Map<String, dynamic>? fromModel(Message? item) => item?.toMap() ?? {};
}
