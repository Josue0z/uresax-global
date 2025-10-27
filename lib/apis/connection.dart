

import 'package:postgres_pool/postgres_pool.dart';
import 'package:uresaxapp/utils/extra.dart';

final connection = PgPool(
  PgEndpoint(
    host:hostName!,
    port:dbPort!,
    database:dbName!,
    username:dbUsername,
    password: dbSecret,
    requireSsl: false,
    
  ),
  settings: PgPoolSettings()
    ..maxConnectionAge = const Duration(days: 365 * 1000)
    ..concurrency = 1000,
 
);

