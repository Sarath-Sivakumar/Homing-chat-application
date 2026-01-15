///Chat room id Generator
String chatRoomIdGenerator(String currentUserId,String otherUserId){
  //construct a chatroom from current user ID and reciever Id
  List<String> ids = [currentUserId, otherUserId];
  ids.sort();
  String chatRoomId = ids.join('_');
  return chatRoomId;
}