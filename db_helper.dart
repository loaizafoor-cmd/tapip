import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static final DBHelper instance = DBHelper._();
  DBHelper._();

  Database? _db;

  Future<Database> get db async {
    _db ??= await _init();
    return _db!;
  }

  Future<Database> _init() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'tabibi.db');

    return openDatabase(
      path,
      version: 2,
      onCreate: (Database db, int version) async {
        await _createAllTables(db);
        await _seedDoctorsIfEmpty(db);
      },
      onUpgrade: (Database db, int oldVersion, int newVersion) async {
        // Upgrade من v1 إلى v2
        if (oldVersion < 2) {
          await _createAllTables(db);
          await _seedDoctorsIfEmpty(db);
        }
      },
    );
  }

  Future<void> _createAllTables(Database db) async {
    // USERS
    await db.execute('''
      CREATE TABLE IF NOT EXISTS users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        fullName TEXT NOT NULL,
        phone TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        userType TEXT NOT NULL,          -- 'patient' | 'doctor'
        doctorId INTEGER                -- لو المستخدم طبيب نخزن هنا رقم الطبيب في جدول doctors
      )
    ''');

    // DOCTORS 
    await db.execute('''
      CREATE TABLE IF NOT EXISTS doctors(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        specialty TEXT NOT NULL,
        experienceYears INTEGER NOT NULL,
        rating REAL NOT NULL,
        price REAL NOT NULL,
        city TEXT NOT NULL
      )
    ''');

    // DOCTOR TIMES 
    await db.execute('''
      CREATE TABLE IF NOT EXISTS doctor_times(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        doctorId INTEGER NOT NULL,
        day TEXT NOT NULL,
        time TEXT NOT NULL,
        isBooked INTEGER NOT NULL DEFAULT 0
      )
    ''');

    // BOOKINGS 
    await db.execute('''
      CREATE TABLE IF NOT EXISTS bookings(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        patientUserId INTEGER NOT NULL,
        doctorId INTEGER NOT NULL,
        doctorTimeId INTEGER NOT NULL,
        doctorName TEXT NOT NULL,
        specialty TEXT NOT NULL,
        day TEXT NOT NULL,
        time TEXT NOT NULL,
        price REAL NOT NULL,
        status TEXT NOT NULL             -- pending | accepted | rejected
      )
    ''');

    // PAYMENTS 
    await db.execute('''
      CREATE TABLE IF NOT EXISTS payments(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        bookingId INTEGER NOT NULL,
        method TEXT NOT NULL,
        amount REAL NOT NULL,
        paidAt TEXT NOT NULL
      )
    ''');
  }

  Future<void> _seedDoctorsIfEmpty(Database db) async {
    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM doctors'),
    ) ?? 0;

    if (count > 0) return;

    await db.insert('doctors', {
      'name': 'د. أحمد محمد',
      'specialty': 'باطنية',
      'experienceYears': 10,
      'rating': 4.6,
      'price': 200,
      'city': 'الرياض',
    });
    await db.insert('doctors', {
      'name': 'د. سارة محمود',
      'specialty': 'أطفال',
      'experienceYears': 8,
      'rating': 4.4,
      'price': 150,
      'city': 'الرياض',
    });
    await db.insert('doctors', {
      'name': 'د. خالد ياسين',
      'specialty': 'عيون',
      'experienceYears': 15,
      'rating': 4.8,
      'price': 250,
      'city': 'الرياض',
    });
  }

  // ===================== USERS =====================

  Future<int> createUser({
    required String fullName,
    required String phone,
    required String password,
    required String userType,
  }) async {
    final database = await db;
    return database.insert('users', {
      'fullName': fullName,
      'phone': phone,
      'password': password,
      'userType': userType,
      'doctorId': null,
    });
  }

  Future<Map<String, dynamic>?> getUserByPhoneAndPassword({
    required String phone,
    required String password,
  }) async {
    final database = await db;
    final rows = await database.query(
      'users',
      where: 'phone=? AND password=?',
      whereArgs: [phone, password],
      limit: 1,
    );
    return rows.isEmpty ? null : rows.first;
  }

  Future<Map<String, dynamic>?> getUserById(int id) async {
    final database = await db;
    final rows = await database.query(
      'users',
      where: 'id=?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isEmpty ? null : rows.first;
  }

  Future<void> setUserDoctorId({
    required int userId,
    required int doctorId,
  }) async {
    final database = await db;
    await database.update(
      'users',
      {'doctorId': doctorId},
      where: 'id=?',
      whereArgs: [userId],
    );
  }

  // ===================== DOCTORS =====================

  Future<int> addDoctorProfile({
    required String name,
    String specialty = 'عام',
    int experienceYears = 0,
    double rating = 4.5,
    double price = 0,
    String city = 'غير محدد',
  }) async {
    final database = await db;
    return database.insert('doctors', {
      'name': name,
      'specialty': specialty,
      'experienceYears': experienceYears,
      'rating': rating,
      'price': price,
      'city': city,
    });
  }

  Future<List<Map<String, dynamic>>> getDoctors({String? specialty, String? q}) async {
    final database = await db;

    final where = <String>[];
    final args = <Object?>[];

    if (specialty != null && specialty != 'الكل') {
      where.add('specialty = ?');
      args.add(specialty);
    }

    if (q != null && q.trim().isNotEmpty) {
      where.add('name LIKE ?');
      args.add('%${q.trim()}%');
    }

    return database.query(
      'doctors',
      where: where.isEmpty ? null : where.join(' AND '),
      whereArgs: args.isEmpty ? null : args,
      orderBy: 'rating DESC',
    );
  }

  Future<Map<String, dynamic>?> getDoctorById(int id) async {
    final database = await db;
    final rows = await database.query('doctors', where: 'id=?', whereArgs: [id], limit: 1);
    return rows.isEmpty ? null : rows.first;
  }

  // ===================== DOCTOR TIMES =====================

  Future<void> addDoctorTime(Map<String, dynamic> data) async {
    final database = await db;
    await database.insert('doctor_times', data);
  }

  Future<void> deleteDoctorTime(int id) async {
    final database = await db;
    await database.delete('doctor_times', where: 'id=?', whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getDoctorTimes(int doctorId) async {
    final database = await db;
    return database.query(
      'doctor_times',
      where: 'doctorId=?',
      whereArgs: [doctorId],
      orderBy: 'id DESC',
    );
  }

  Future<void> updateDoctorTimeBooked(int timeId, bool booked) async {
    final database = await db;
    await database.update(
      'doctor_times',
      {'isBooked': booked ? 1 : 0},
      where: 'id=?',
      whereArgs: [timeId],
    );
  }

  // ===================== BOOKINGS =====================

  Future<int> addBooking(Map<String, dynamic> booking) async {
    final database = await db;
    return database.insert('bookings', booking);
  }

  Future<List<Map<String, dynamic>>> getBookings() async {
    final database = await db;
    return database.query('bookings', orderBy: 'id DESC');
  }

  Future<int> updateBookingStatus(int bookingId, String status) async {
    final database = await db;
    return database.update(
      'bookings',
      {'status': status},
      where: 'id=?',
      whereArgs: [bookingId],
    );
  }

  // ===================== PAYMENTS =====================

  Future<int> addPayment(Map<String, dynamic> payment) async {
    final database = await db;
    return database.insert('payments', payment);
  }
}
