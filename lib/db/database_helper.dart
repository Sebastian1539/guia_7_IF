import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/user.dart';
import '../models/guide.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'first_aid_app.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        email TEXT UNIQUE,
        phone TEXT,
        password TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE guides(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        content TEXT,
        imagePath TEXT
      )
    ''');

    // Guías iniciales con imágenes
    final guides = [
      {
        'title': 'Quemaduras',
        'content': '1. Enfría el área con agua limpia durante 10 minutos.\n2. No revientes ampollas.\n3. Cubre con un paño limpio.\n4. Llama al 105 si es grave.',
        'imagePath': 'assets/images/quemadura.png'
      },
      {
        'title': 'Fracturas (Huesos rotos)',
        'content': '1. Inmoviliza el área afectada.\n2. No intentes alinear el hueso.\n3. Aplica hielo envuelto.\n4. Llama al 105.',
        'imagePath': 'assets/images/fractura.png'
      },
      {
        'title': 'Atragantamiento',
        'content': '1. Anima a toser.\n2. Si no respira, aplica maniobra de Heimlich.\n3. Llama al 105 si no mejora.',
        'imagePath': 'assets/images/atragantamiento.png'
      },
      {
        'title': 'RCP (Reanimación)',
        'content': '1. Comprueba respiración.\n2. Aplica 30 compresiones y 2 ventilaciones.\n3. Mantén el ritmo hasta que llegue ayuda.',
        'imagePath': 'assets/images/rcp.png'
      },
      {
        'title': 'Cortes y Hemorragias',
        'content': '1. Aplica presión directa con una gasa limpia.\n2. No retires objetos clavados.\n3. Llama al 105 si sangra mucho.',
        'imagePath': 'assets/images/cortes.png'
      },
      {
        'title': 'Desmayos',
        'content': '1. Acuesta a la persona y eleva sus piernas.\n2. Afloja su ropa.\n3. Si no despierta en 1 minuto, llama al 105.',
        'imagePath': 'assets/images/desmayo.png'
      },
      {
        'title': 'Picaduras y Mordeduras',
        'content': '1. Lava la zona.\n2. Aplica hielo.\n3. Si hay reacción grave, llama al 105.',
        'imagePath': 'assets/images/picadura.png'
      },
      {
        'title': 'Hipotermia',
        'content': '1. Lleva a la persona a un lugar cálido.\n2. Cubre con mantas.\n3. No apliques calor directo.\n4. Llama al 105.',
        'imagePath': 'assets/images/hipotermia.png'
      },
      {
        'title': 'Intoxicaciones',
        'content': '1. No provoques el vómito.\n2. Identifica la sustancia.\n3. Llama al 105 o acude a emergencias.',
        'imagePath': 'assets/images/intoxicacion.png'
      },
    ];

    for (var g in guides) {
      await db.insert('guides', g);
    }
  }

  // CRUD usuarios
  Future<int> insertUser(User user) async {
    final dbClient = await db;
    return await dbClient.insert('users', user.toMap());
  }

  Future<User?> getUserByEmail(String email) async {
    final dbClient = await db;
    final res = await dbClient.query('users', where: 'email = ?', whereArgs: [email]);
    if (res.isNotEmpty) return User.fromMap(res.first);
    return null;
  }

  // CRUD guías
  Future<List<Guide>> getAllGuides() async {
    final dbClient = await db;
    final res = await dbClient.query('guides', orderBy: 'id ASC');
    return res.map((e) => Guide.fromMap(e)).toList();
  }

  Future close() async {
    final dbClient = await db;
    dbClient.close();
  }
}
