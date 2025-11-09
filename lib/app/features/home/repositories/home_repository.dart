import '../../../services/local_database/database_query.dart';

class HomeRepository{
  final _databaseQuery = DatabaseQuery();
  Future<double> getTotalCredit() async{
    return await _databaseQuery.getTotalCredit();
  }

  Future<double> getTotalDebit() async{
    return await _databaseQuery.getTotalDebit();
  }
}