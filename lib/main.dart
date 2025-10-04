import 'package:di_practice/bloc/counter_bloc.dart';
import 'package:di_practice/dependency_injection/dependency_injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_screen.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DI.init();
  runApp( const MyApp());
}

class MyApp extends StatelessWidget {
 const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(  
      create: (context) => DI.i<CounterBloc>(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const HomeScreen(),
      ),
    );
  }
}