import 'package:get_it/get_it.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive/hive.dart';

import '../../domain/repositories/product_repository.dart';
import '../../domain/repositories/search_repository.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../data/repositories/manual_search_repository_impl.dart';
import '../../data/models/product_model.dart';
import '../../presentation/cubits/cart/cart_cubit.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../presentation/cubits/auth/auth_cubit.dart';
import '../../data/repositories/sales_repository.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - POS
  // Bloc
  sl.registerFactory(() => CartCubit(salesRepository: sl()));
  sl.registerFactory(() => AuthCubit(authRepository: sl()));

  // External
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseStorage.instance);
  
  // Hive
  final productBox = await Hive.openBox<ProductModel>('products');
  sl.registerSingleton<Box<ProductModel>>(productBox);

  // Repositories
  sl.registerLazySingleton<IProductRepository>(
    () => ProductRepositoryImpl(
      firestore: sl(),
      productBox: sl(),
    ),
  );
  sl.registerLazySingleton<ISearchRepository>(
    () => ManualSearchRepositoryImpl(),
  );
  sl.registerLazySingleton<IAuthRepository>(
    () => AuthRepositoryImpl(firebaseAuth: sl()),
  );
  sl.registerLazySingleton<ISalesRepository>(
    () => SalesRepositoryImpl(firestore: sl()),
  );
}
