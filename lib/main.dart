import 'package:e_commerce/core/helper_function/on_generate_route.dart';
import 'package:e_commerce/core/services/custom_bloc_observer.dart';
import 'package:e_commerce/core/services/get_it_service.dart';
import 'package:e_commerce/core/services/shared_prefrences_singlton.dart';
import 'package:e_commerce/core/utlis/app_color.dart';
import 'package:e_commerce/feature/splash/presentation/views/splash_view.dart';
import 'package:e_commerce/l10n/app_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = CustomBlocObserver();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

 await SharedPrefrencesSinglton.init();
 setupGetit();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme:ThemeData(
        fontFamily: "'Cairo",
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColor.primaryColor)
      ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      
      // theme: ThemeData(
     
      //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      // ),
      onGenerateRoute:onGenerateRoute ,
      initialRoute: SplashView.routeName,
    );
  }
}
