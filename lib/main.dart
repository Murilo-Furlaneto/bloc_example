import 'package:bloc_example/bloc/cart_bloc.dart';
import 'package:bloc_example/bloc/cart_event.dart';
import 'package:bloc_example/bloc/counter_bloc.dart';
import 'package:bloc_example/bloc/form_bloc.dart';
import 'package:bloc_example/bloc/json_placeholder_bloc.dart';
import 'package:bloc_example/bloc/json_placeholder_event.dart';
import 'package:bloc_example/bloc/products_bloc.dart';
import 'package:bloc_example/bloc/products_event.dart';
import 'package:bloc_example/bloc/task_bloc.dart';
import 'package:bloc_example/bloc/task_event.dart';
import 'package:bloc_example/bloc/theme_bloc.dart';
import 'package:bloc_example/bloc/user_bloc.dart';
import 'package:bloc_example/cubit/counter_cubit.dart' hide CounterInitialState;
import 'package:bloc_example/pages/cart_page.dart';
import 'package:bloc_example/pages/counter_bloc_page.dart';
import 'package:bloc_example/pages/counter_cubit_page.dart';
import 'package:bloc_example/pages/form_page.dart';
import 'package:bloc_example/pages/home_page.dart';
import 'package:bloc_example/pages/json_placeholder_posts_page.dart';
import 'package:bloc_example/pages/json_placeholder_posts_search_page.dart';
import 'package:bloc_example/pages/json_placeholder_user_page.dart';
import 'package:bloc_example/pages/login_page.dart';
import 'package:bloc_example/pages/product_page.dart';
import 'package:bloc_example/pages/task_page.dart';
import 'package:bloc_example/pages/theme_page.dart';
import 'package:bloc_example/repository/auth_repository.dart';
import 'package:bloc_example/repository/json_placeholder_repository.dart';
import 'package:bloc_example/repository/product_repository.dart';
import 'package:bloc_example/repository/task_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(
      (await getApplicationDocumentsDirectory()).path,
    ),
  );


  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<JsonPlaceholderRepository>(
          create: (_) => JsonPlaceholderRepository(),
        ),
        RepositoryProvider<ProductRepository>(
          create: (_) => ProductRepository(),
        ),
        RepositoryProvider<TaskRepository>(create: (_) => TaskRepository()),
        RepositoryProvider<AuthRepository>(create: (_) => AuthRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => CartBloc()..add(const CartEventLoadCart()),
          ),
          BlocProvider(
            create: (context) =>
                UserBloc(authRepository: context.read<AuthRepository>()),
          ),
          BlocProvider(
            create: (_) => ThemeBloc(),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.select(
      (ThemeBloc bloc) => bloc.state.isDarkMode,
    );
    return MaterialApp(
      title: 'Flutter Bloc',
      home: HomePage(),
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      routes: {
            '/bloc': (_) => BlocProvider(
              create: (_) => CounterBloc(CounterInitialState()),
              lazy: true,
              child: CounterBlocPage(),
            ),

            '/cubit': (_) => BlocProvider(
              create: (_) => CounterCubit(),
              lazy: true,
              child: const CounterCubitPage(),
            ),

            '/task': (_) => BlocProvider(
              create: (context) =>
                  TaskBloc(repo: context.read<TaskRepository>())..add(const TaskEvent.loadTasks()),
              lazy: true,
              child: TaskPage(),
            ),

            '/json_placeholder/posts': (_) => BlocProvider(
              create: (context) => JsonPlaceholderBloc(
                repository: context.read<JsonPlaceholderRepository>(),
              )..add(const JsonPlaceholderEvent.fetchPosts()),
              lazy: true,
              child: const JsonPlaceholderPostsPage(),
            ),

            '/json_placeholder/user': (_) => BlocProvider(
              create: (context) => JsonPlaceholderBloc(
                repository: context.read<JsonPlaceholderRepository>(),
              )..add(const JsonPlaceholderEvent.fetchUsers()),
              lazy: true,
              child: const JsonPlaceholderUserPage(),
            ),

            '/products': (_) => BlocProvider(
              create: (context) =>
                  ProductsBloc(repository: context.read<ProductRepository>())
                    ..add(const ProductsEvent.fetchProducts()),
              lazy: true,
              child: ProductsPage(),
            ),
            '/cart': (_) => const CartPage(),
            '/login': (_) => const LoginPage(),
            '/form': (_) => BlocProvider(
              lazy: true,
              create: (_) => FormBloc(),
              child: const FormPage(),
            ),
            '/search_posts': (_) => BlocProvider(
              create: (context) => JsonPlaceholderBloc(
                repository: context.read<JsonPlaceholderRepository>(),
              ),
              lazy: true,
              child: const JsonPlaceholderPostsSearchPage(),
            ),
            '/theme': (_) => const ThemePage(),
          },
        );
  }
}
