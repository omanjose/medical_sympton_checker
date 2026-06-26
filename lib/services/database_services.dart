import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../constants/app_constants.dart';

class DatabaseProvider extends GetxService {
  static Database? _database;

  Future<DatabaseProvider> init() async {
    await _initDatabase();
    return this;
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), AppConstants.dbName);

    return await openDatabase(
      path,
      version: AppConstants.dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE ${AppConstants.usersTable} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL,
        full_name TEXT NOT NULL,
        age INTEGER NOT NULL,
        gender TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE ${AppConstants.symptomsTable} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        category TEXT NOT NULL,
        description TEXT,
        related_terms TEXT,
        body_system TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE ${AppConstants.conditionsTable} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT,
        common_symptoms TEXT,
        severity TEXT,
        recommended_action TEXT,
        additional_info TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE ${AppConstants.recordsTable} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        symptoms TEXT NOT NULL,
        results TEXT NOT NULL,
        risk_level TEXT NOT NULL,
        user_notes TEXT,
        timestamp TEXT NOT NULL,
        FOREIGN KEY (user_id) REFERENCES ${AppConstants.usersTable} (id)
      )
    ''');

    await _insertSampleData(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
  }

  Future<void> _insertSampleData(Database db) async {
    final symptoms = [
      {'name': 'Fever', 'category': 'General', 'description': 'Elevated body temperature',
        'related_terms': 'high temperature,pyrexia,hot', 'body_system': 'Systemic'},
      {'name': 'Headache', 'category': 'Neurological', 'description': 'Pain in head region',
        'related_terms': 'head pain,cephalgia,migraine', 'body_system': 'Nervous'},
      {'name': 'Cough', 'category': 'Respiratory', 'description': 'Sudden expulsion of air',
        'related_terms': 'coughing,tussis,hacking', 'body_system': 'Respiratory'},
      {'name': 'Fatigue', 'category': 'General', 'description': 'Extreme tiredness',
        'related_terms': 'tiredness,exhaustion,weakness', 'body_system': 'Systemic'},
      {'name': 'Nausea', 'category': 'Digestive', 'description': 'Feeling of sickness',
        'related_terms': 'sick feeling,queasiness,upset stomach', 'body_system': 'Digestive'},
      {'name': 'Sore Throat', 'category': 'Respiratory', 'description': 'Pain in throat',
        'related_terms': 'throat pain,pharyngitis', 'body_system': 'Respiratory'},
      {'name': 'Runny Nose', 'category': 'Respiratory', 'description': 'Nasal discharge',
        'related_terms': 'nasal congestion,rhinorrhea', 'body_system': 'Respiratory'},
      {'name': 'Body Aches', 'category': 'Musculoskeletal', 'description': 'Muscle pain',
        'related_terms': 'muscle pain,myalgia,aching', 'body_system': 'Musculoskeletal'},
      {'name': 'Dizziness', 'category': 'Neurological', 'description': 'Feeling of imbalance',
        'related_terms': 'vertigo,lightheadedness', 'body_system': 'Nervous'},
      {'name': 'Chest Pain', 'category': 'Cardiovascular', 'description': 'Pain in chest area',
        'related_terms': 'chest discomfort,angina', 'body_system': 'Cardiovascular'},
      {'name': 'Shortness of Breath', 'category': 'Respiratory', 'description': 'Difficulty breathing',
        'related_terms': 'dyspnea,breathlessness', 'body_system': 'Respiratory'},
      {'name': 'Vomiting', 'category': 'Digestive', 'description': 'Forceful expulsion of stomach contents',
        'related_terms': 'throwing up,emesis', 'body_system': 'Digestive'},
      {'name': 'Diarrhea', 'category': 'Digestive', 'description': 'Loose watery stools',
        'related_terms': 'loose stool,gastroenteritis', 'body_system': 'Digestive'},
      {'name': 'Abdominal Pain', 'category': 'Digestive', 'description': 'Pain in stomach area',
        'related_terms': 'stomach pain,belly ache', 'body_system': 'Digestive'},
      {'name': 'Rash', 'category': 'Dermatological', 'description': 'Skin irritation or eruption',
        'related_terms': 'skin rash,eruption', 'body_system': 'Integumentary'},
    ];

    for (var symptom in symptoms) {
      await db.insert(AppConstants.symptomsTable, symptom);
    }

    final conditions = [
      {
        'name': 'Common Cold',
        'description': 'Viral infection of upper respiratory tract causing mild illness',
        'common_symptoms': 'Cough,Runny Nose,Sore Throat,Fatigue,Headache',
        'severity': 'LOW',
        'recommended_action': 'Rest, stay hydrated, over-the-counter cold medications. Consult doctor if symptoms persist beyond 10 days or worsen.',
        'additional_info': 'Usually resolves within 7-10 days. Highly contagious through droplets.'
      },
      {
        'name': 'Influenza (Flu)',
        'description': 'Viral infection causing respiratory illness with systemic symptoms',
        'common_symptoms': 'Fever,Cough,Headache,Fatigue,Body Aches,Sore Throat',
        'severity': 'MEDIUM',
        'recommended_action': 'Rest, fluids, antiviral medications if prescribed within 48 hours. See doctor for severe symptoms or high-risk individuals.',
        'additional_info': 'More severe than common cold. Vaccination recommended annually. Can lead to complications like pneumonia.'
      },
      {
        'name': 'Gastroenteritis',
        'description': 'Inflammation of digestive tract, commonly called stomach flu',
        'common_symptoms': 'Nausea,Vomiting,Diarrhea,Fever,Abdominal Pain',
        'severity': 'MEDIUM',
        'recommended_action': 'Stay hydrated with electrolyte solutions. Seek medical attention if severe dehydration, bloody stools, or symptoms persist beyond 48 hours.',
        'additional_info': 'Usually viral, can be bacterial. Highly contagious. Watch for dehydration signs.'
      },
      {
        'name': 'Tension Headache',
        'description': 'Common type of headache often related to stress or muscle tension',
        'common_symptoms': 'Headache,Fatigue,Dizziness',
        'severity': 'LOW',
        'recommended_action': 'Rest in quiet, dark room. Over-the-counter pain relievers may help. Stress management techniques. Consult doctor if frequent or severe.',
        'additional_info': 'Most common type of headache. Usually bilateral, pressure-like pain.'
      },
      {
        'name': 'Acute Bronchitis',
        'description': 'Inflammation of bronchial tubes, usually following respiratory infection',
        'common_symptoms': 'Cough,Chest Pain,Fatigue,Fever,Shortness of Breath',
        'severity': 'MEDIUM',
        'recommended_action': 'Rest, fluids, humidifier use. See doctor if symptoms persist beyond 3 weeks, high fever, or breathing difficulties.',
        'additional_info': 'Usually viral. Cough may persist for several weeks after other symptoms resolve.'
      },
    ];

    for (var condition in conditions) {
      await db.insert(AppConstants.conditionsTable, condition);
    }
  }

  Future<void> closeDatabase() async {
    final db = await database;
    await db.close();
  }
}