import 'package:demo/feature/Tasks/data/model/Priority.dart';
import 'package:demo/feature/quotes/data/model/repository/quote_repository.dart';
import 'package:demo/feature/quotes/data/model/service/quote_service.dart';
import 'package:demo/feature/quotes/view/screen/qoute_screen.dart';
import 'package:demo/feature/quotes/view_model/quote_bloc/quote_cubit.dart';
import 'package:demo/utils/api/dio_consumer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'feature/Tasks/data/model/Task.dart';
import 'feature/Tasks/data/repo/task_repo.dart';
import 'feature/Tasks/presentation/screens/home_screen/home_screen.dart';
import 'feature/Tasks/view_model/bloc/task_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(PriorityAdapter());
  Hive.registerAdapter(TaskAdapter());

  final taskBox = await Hive.openBox<Task>("tasks");

  runApp(MyApp(taskBox: taskBox));
}

class MyApp extends StatelessWidget {
  final Box<Task> taskBox;
  const MyApp({super.key, required this.taskBox});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => TaskBloc(TaskRepo(taskBox))),
        BlocProvider(
          create:
              (context) =>
                  QuoteCubit(QuoteRepository(QuoteService(DioConsumer()))),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(scaffoldBackgroundColor: Colors.white),
        title: 'Flutter Demo',
        home: QouteScreen(),
      ),
    );
  }
}
