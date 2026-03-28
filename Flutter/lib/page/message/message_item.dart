import 'package:flutter/material.dart';
import '../../model/message.dart';

class MessageItem extends StatelessWidget {
  final Message message;
  const MessageItem(this.message, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontSize: 16.0,
      color: message.isMe ? Colors.white : Colors.black,
    );

    final messageBubble = Container(
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: message.isMe ? Colors.blue : Colors.grey[300],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.0),
          topRight: Radius.circular(12.0),
          bottomLeft: message.isMe ? Radius.circular(12.0) : Radius.circular(0.0),
          bottomRight: message.isMe ? Radius.circular(0.0) : Radius.circular(12.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 10.0,
          horizontal: 16.0,
        ),
        child: getMessageContent(),
      ),
    );

    return Row(
      mainAxisAlignment:
      message.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        messageBubble,
      ],
    );
  }

  Widget getMessageContent(){
    return Text(
      message.text,
      style: TextStyle(fontSize: 16.0),
    );
    // switch (message.type) {
    //   case MessageType.text:
    //     return Text(
    //       message.text,
    //       style: TextStyle(fontSize: 16.0),
    //     );
    //   case MessageType.image:
    //     return Image.network(
    //       message.imageUrl!,
    //       height: 200.0,
    //       width: 200.0,
    //       fit: BoxFit.cover,
    //     );
    //   default:
    //     return SizedBox();
    // }
  }
}
