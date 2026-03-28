// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "appName": MessageLookupByLibrary.simpleMessage("Water"),
        "cancel": MessageLookupByLibrary.simpleMessage("取消"),
        "close": MessageLookupByLibrary.simpleMessage("关闭"),
        "confirm": MessageLookupByLibrary.simpleMessage("确定"),
        "fail": MessageLookupByLibrary.simpleMessage("失败"),
        "loading": MessageLookupByLibrary.simpleMessage("正在加载"),
        "message": MessageLookupByLibrary.simpleMessage("消息"),
        "next": MessageLookupByLibrary.simpleMessage("下一步"),
        "server_error": MessageLookupByLibrary.simpleMessage("服务器异常"),
        "success": MessageLookupByLibrary.simpleMessage("成功"),
        "tips": MessageLookupByLibrary.simpleMessage("提示"),
        "unknown_user": MessageLookupByLibrary.simpleMessage("未知用户")
      };
}
