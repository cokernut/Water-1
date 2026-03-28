
class Session {
  final String callId;
  final String targetId;
  final String roomId;

  Session(this.callId,this.targetId,this.roomId);

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(json['callId'], json['targetId'], json['roomId']);
  }

  Map<String, dynamic> toJson() => {
    'callId': callId,
    'targetId': targetId,
    'roomId': roomId,
  };
}