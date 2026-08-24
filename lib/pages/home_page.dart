import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/bloc');
              },
              child: Text(
                'Bloc',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/task');
              },
              child: Text(
                'Task',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/cubit');
              },
              child: Text(
                'Cubit',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/json_placeholder/posts');
                },
                child: Text(
                  'Json Placeholder - Posts',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/json_placeholder/user');
                  },
                  child: Text(
                    'Json Placeholder - User',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/products');
                  },
                  child: Text(
                    'Products Page',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/cart');
                  },
                  child: Text(
                    'Cart Page',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/login');
                  },
                  child: Text(
                    'Login Page',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/form');
                  },
                  child: Text(
                    'Form Page',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/search_posts');
                  },
                  child: Text(
                    'Search Post Page',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/theme');
                  },
                  child: Text(
                    'Theme Page',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
