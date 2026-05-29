import 'package:timecard_nfc/domain/entities/task.dart';
import 'package:timecard_nfc/domain/repositories/handle_database_respository.dart';

abstract class HandleTaskRepository extends HandleDatabaseRepository<Task> {}
