import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class TableInfo {
  // Table Names
  static const String PERSON_TABLE = 'person_table';
  static const String TRANSACTION_TABLE = 'transaction_table';

  // Person Table Columns
  static const String PERSON_ID = 'person_id';
  static const String PERSON_NAME = 'person_name';
  static const String PERSON_ADDRESS = 'person_address';
  static const String PERSON_STRING_NUMBER = 'person_number';

  // Transaction Table Columns
  static const String TRANSACTION_ID = 'transaction_id';
  static const String TRANSACTION_BALANCE = 'transaction_balance';
  static const String TRANSACTION_DATE = 'transaction_date';
  static const String TRANSACTION_CREDIT = 'transaction_credit';
  static const String TRANSACTION_DEBIT = 'transaction_debit';
  static const String TRANSACTION_PERSON_NAME = 'transaction_person_name';
  static const String TRANSACTION_NOTE = 'transaction_note';
  static const String TIMESTAMP = 'timestamp';
}

class DatabaseHelper {
  static const _databaseName = "AccountManager.db";
  static const _databaseVersion = 10;

  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
  static Database? _database;

  DatabaseHelper._privateConstructor();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // Initialize database safely
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onOpen: _onOpen,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    const personTable = '''
      CREATE TABLE ${TableInfo.PERSON_TABLE}(
        ${TableInfo.PERSON_ID} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${TableInfo.PERSON_NAME} TEXT NOT NULL UNIQUE,
        ${TableInfo.PERSON_ADDRESS} TEXT,
        ${TableInfo.PERSON_STRING_NUMBER} TEXT
      )
    ''';

    const transactionTable = '''
      CREATE TABLE ${TableInfo.TRANSACTION_TABLE}(
        ${TableInfo.TRANSACTION_ID} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${TableInfo.TRANSACTION_BALANCE} REAL NOT NULL,
        ${TableInfo.TRANSACTION_DATE} TEXT NOT NULL,
        ${TableInfo.TRANSACTION_CREDIT} REAL,
        ${TableInfo.TRANSACTION_DEBIT} REAL,
        ${TableInfo.TRANSACTION_PERSON_NAME} TEXT NOT NULL,
        ${TableInfo.TRANSACTION_NOTE} TEXT,
        ${TableInfo.TIMESTAMP} TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (${TableInfo.TRANSACTION_PERSON_NAME})
          REFERENCES ${TableInfo.PERSON_TABLE}(${TableInfo.PERSON_NAME})
          ON UPDATE CASCADE
          ON DELETE CASCADE
      )
    ''';

    await db.execute(personTable);
    await db.execute(transactionTable);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // ⚠️ Avoid dropping tables directly to prevent data loss
    // Add migration logic if schema changes in the future.
    // For now, this ensures safe upgrade without deleting data.
  }

  Future<void> _onOpen(Database db) async {
    // Enable foreign key constraints
    await db.execute('PRAGMA foreign_keys = ON');
  }
}