class Messages{
  String Message,sender;
  Messages(this.Message,this.sender);
  factory Messages.fromJson(json) {
    return Messages(
      json['message'],
      json['sender'],
    );
  }
}