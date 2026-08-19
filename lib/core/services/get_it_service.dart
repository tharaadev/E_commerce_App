import 'package:e_commerce/core/repo/order_repo/order_repo+impl.dart';
import 'package:e_commerce/core/repo/order_repo/order_repo.dart';
import 'package:e_commerce/core/repo/products_repo/producte_repo.dart';
import 'package:e_commerce/core/repo/products_repo/products_repo_impl.dart';
import 'package:e_commerce/core/services/data_service.dart';
import 'package:e_commerce/core/services/firebase_auth_service.dart';
import 'package:e_commerce/core/services/firestore_service.dart';
import 'package:e_commerce/feature/auth/data/repos/auth_repo_impl.dart';
import 'package:e_commerce/feature/auth/domain/repos/auth_repo.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupGetit() {
  getIt.registerSingleton<FirebaseAuthService>(FirebaseAuthService());
  getIt.registerSingleton<DatabaseService>(FireStoreService());
  getIt.registerSingleton<AuthRepo>(
    AuthRepoImpl(
      firebaseAuthService: getIt<FirebaseAuthService>(),
      databaseService: getIt<DatabaseService>(),
    ),
  );

  getIt.registerSingleton<ProducteRepo>(
    ProductsRepoImpl(databaseService: getIt<DatabaseService>()),
  );

  getIt.registerSingleton<OrderRepo>(
    OrderRepoimpl(fireStoreService: getIt<DatabaseService>()),
  );
}
