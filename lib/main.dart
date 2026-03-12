import 'package:file_explorer/bloc/explorer_bloc.dart';
import 'package:file_explorer/views/screens/explorer_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ExplorerBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "File Explorer",
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
        home: const ExplorerScreen(),
      ),
    );
    MaterialApp();
  }
}
