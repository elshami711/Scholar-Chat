
class MessageModel {

  final String text;
  final String id;

  MessageModel(this.text, this.id);

  factory MessageModel.fromJson(jsondata){

    return MessageModel(jsondata["message"],jsondata["id"]);
  }
}