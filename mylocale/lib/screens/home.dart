import 'package:flutter/material.dart';
import 'package:mylocale/l10n/app_localizations.dart';
import 'package:mylocale/providers/locale_provider.dart';
import 'package:mylocale/providers/theme_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(lang.hello)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(lang.welcome, style: const TextStyle(fontSize: 24)),

            const SizedBox(height: 30),

            Consumer<ThemeProvider>(
              builder: (_, provider, _) {
                return SwitchListTile(
                  title: const Text('Dark Mode'),
                  value: provider.isDark,
                  onChanged: (value) {
                    provider.setTheme(value ? ThemeMode.dark : ThemeMode.light);
                  },
                );
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                context.read<LanguageProvider>().setLocale(const Locale('en'));
              },
              child: const Text('English'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                context.read<LanguageProvider>().setLocale(const Locale('my'));
              },
              child: const Text('Myanmar'),
            ),
          ],
        ),
      ),
    );
  }
}
