
import 'package:get_it/get_it.dart';
import 'package:hospital_app/common/di/get_it_init.config.dart';
import 'package:injectable/injectable.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit()
Future<void> configureInjection() async => getIt.init();