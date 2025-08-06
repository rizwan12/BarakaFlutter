import 'package:baraka/main.dart';
import 'package:flutter/material.dart';

class ChangeLanguageWidget extends StatefulWidget {
  const ChangeLanguageWidget({Key? key}) : super(key: key);

  @override
  State<ChangeLanguageWidget> createState() => _LanguageToggleWidgetState();
}

class _LanguageToggleWidgetState extends State<ChangeLanguageWidget> {
  bool isEnglish = true;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.language),
      onSelected: (String value) {
        setState(() {
          isEnglish = value == 'en';
        });
        Locale newLocale = Locale(value);
        MyApp.of(context)?.setLocale(newLocale);
      },
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        const PopupMenuItem<String>(
          value: 'en',
          child: Row(
            children: [
              Text('🇺🇸'),
              SizedBox(width: 8),
              Text('English'),
            ],
          ),
        ),
        const PopupMenuItem<String>(
          value: 'ar',
          child: Row(
            children: [
              Text('🇸🇦'),
              SizedBox(width: 8),
              Text('العربية'),
            ],
          ),
        ),
      ],
    );
  }
}

