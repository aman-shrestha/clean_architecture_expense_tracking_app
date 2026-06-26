import 'package:clean_architecture_expense_tracking_app/app/router/app_router.dart';
import 'package:clean_architecture_expense_tracking_app/core/di/injection_container.dart';
import 'package:flutter/material.dart';


void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await initDependencies();

  runApp(
    const MyApp(),
  );

}


class MyApp extends StatelessWidget {

  const MyApp({
    super.key,
  });


  @override
  Widget build(BuildContext context) {

    return MaterialApp.router(

      debugShowCheckedModeBanner: false,

      routerConfig: appRouter,

    );

  }
}