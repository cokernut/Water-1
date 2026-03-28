
class Friend {
  final int userId;
  final String username;
  final String imUserId;

  Friend(this.userId,this.username,this.imUserId);

  factory Friend.fromJson(Map<String, dynamic> json) {
    return Friend(json['userId'], json['username'], json['imUserId']);
  }

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'username': username,
    'imUserId': imUserId,
  };
}