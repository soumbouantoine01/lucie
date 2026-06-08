import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucie/features/auth/data/repositories/aut_repository_impl.dart';
import 'package:lucie/features/auth/data/service/firebase_auth_service.dart';
import 'package:lucie/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:lucie/features/auth/presentation/bloc/auth_event.dart';
import 'package:lucie/firebase_options.dart';
import 'package:lucie/router/app_router.dart' show appRouter;

 Future <void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final authRepository = AutRepositoryImpl(FirebaseAuthService());

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_)=> AuthBloc(authRepository)..add(AuthInitialEvent() as AuthEvent)),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
        
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
       routerConfig: appRouter,
      ),
    );
  }
}