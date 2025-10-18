import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../Invoices/dao/invoice_items_dao.dart';
import '../Invoices/dao/invoices_dao.dart';
import 'tables/invoice_items_table.dart';
import 'tables/invoices_table.dart';

part 'app_database.g.dart';

@LazySingleton()
@DriftDatabase(
  tables: [InvoicesTable, InvoiceItemsTable],
  daos: [InvoicesDao, InvoiceItemsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      final file = await _getDatabaseFile();
      return NativeDatabase.createInBackground(file);
    });
  }

  static Future<File> _getDatabaseFile() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    return File(p.join(dbFolder.path, 'appdb.sqlite'));
  }

  Future<int> getSize() async {
    final file = await _getDatabaseFile();
    return file.length();
  }

}

