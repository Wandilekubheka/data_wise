class DatabaseExeption extends FormatException {
  final DatabasePossibleExeptions errorCode;

  DatabaseExeption({this.errorCode = DatabasePossibleExeptions.UNKNOWNERROR});
  @override
  // TODO: implement message
  String get message => throw UnimplementedError();
}

enum DatabasePossibleExeptions {
  FAILEDTOADD,
  FAILEDTOGET,
  FAILEDTOUPDATE,
  UNKNOWNERROR,
}
