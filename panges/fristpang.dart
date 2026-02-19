import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lab7_049/providers/counter_notifier.dart';
import 'package:lab7_049/providers/theme_notifier.dart';

class Firstpage extends ConsumerWidget {
  const Firstpage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counter = ref.watch(counterProvider);
    final theme = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("First Page"),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(themeProvider.notifier).toggleTheme();
            },
            icon: Icon(
              theme == ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode_outlined,
            ),
          ),
        ],
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                ref.read(counterProvider.notifier).decrement();
              },
              icon: const Icon(Icons.remove_circle),
            ),
            Text(
              counter.toString(),
              style: const TextStyle(fontSize: 24),
            ),
            IconButton(
              onPressed: () {
                ref.read(counterProvider.notifier).increment();
              },
              icon: const Icon(Icons.add_circle),
            ),
          ],
        ),
      ),
    );
  }
}