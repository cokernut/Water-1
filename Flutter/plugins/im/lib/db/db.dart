import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../model/im_message.dart';

class DB {
  static final DB _instance = DB._internal();
  factory DB() => _instance;
  DB._internal() {
    init();
  }

  late Database database;

  Future<void> init() async {
    database = await openDatabase(
      // Set the path to the database. Note: Using the `join` function from the
      // `path` package is best practice to ensure the path is correctly
      // constructed for each platform.
      join(await getDatabasesPath(), 'zin_im.db'),
      // When the database is first created, create a table to store dogs.
      onCreate: (db, version) {
        return db.execute(
          """
          create table `message` (
  `id` int(10) primary key autoincrement,
  `message_id` varchar(20) not null,
  `send_id` varchar(20) not null
  `target_id` varchar(20) not null,
  `content` varchar(1000) not null,
  `extend` varchar(500) ,
  `message_type` tinyint default '0' ,
  `time` varchar(20),
  `state` tinyint default '0',
  unique key `idx_message_id` (`message_id`) using btree
);
          """,
        );
      },
    // Set the version. This executes the onCreate function and provides a
    // path to perform database upgrades and downgrades.
      version: 1,
    );
  }

  void close() {
    database.close();
  }

  Future<void> insertMessage(IMMessage message) async {
    // Get a reference to the database.
    final Database db = await database;

    // Insert the Dog into the correct table. Also specify the
    // `conflictAlgorithm`. In this case, if the same dog is inserted
    // multiple times, it replaces the previous data.
    await db.insert(
      'message',
      message.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<IMMessage>> messages() async {
    // Get a reference to the database.
    final Database db = await database;

    // Query the table for all The Dogs.
    final List<Map<String, dynamic>> maps = await db.query('dogs');

    // Convert the List<Map<String, dynamic> into a List<Dog>.
    return List.generate(maps.length, (i) {
      return IMMessage.fromJson(maps[i]);
    });
  }

  Future<void> updateMessage(IMMessage message) async {
    // Get a reference to the database.
    final db = await database;

    // Update the given Dog.
    await db.update(
      'message',
      message.toJson(),
      // Ensure that the Dog has a matching id.
      where: "message_id = ?",
      // Pass the Dog's id as a whereArg to prevent SQL injection.
      whereArgs: [message.messageId],
    );
  }

  Future<void> deleteMessage(String messageId) async {
    // Get a reference to the database.
    final db = await database;

    // Remove the Dog from the database.
    await db.delete(
      'message',
      // Use a `where` clause to delete a specific dog.
      where: "message_id = ?",
      // Pass the Dog's id as a whereArg to prevent SQL injection.
      whereArgs: [messageId],
    );
  }

}