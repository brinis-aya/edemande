import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/main.dart'; // For MyApp.setLocale

class LanguageSelector extends StatefulWidget {
  const LanguageSelector({super.key});

  @override
  State<LanguageSelector> createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends State<LanguageSelector> {
  late String _selectedLang;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Read CURRENT app locale (loaded from SharedPreferences)
    _selectedLang = Localizations.localeOf(context).languageCode;
  }

  void _changeLanguage(String code) {
    setState(() => _selectedLang = code);
    MyApp.setLocale(context, Locale(code));
  }

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = MediaQuery.of(context).size.width > 800;

    return Material(
      color: Colors.transparent,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: isDesktop ? 10 : 6),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.icons, width: 1.2),
          borderRadius: BorderRadius.circular(40),
          color: AppColors.backgroundLight,
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: _selectedLang,
            icon: const Icon(
              Icons.keyboard_arrow_down,
              color: AppColors.icons,
              size: 20,
            ),
            style: TextStyle(
              color: AppColors.contentText,
              fontWeight: FontWeight.bold,
              fontSize: isDesktop ? 13 : 10,
            ),
            dropdownColor: AppColors.backgroundLight,
            isDense: true,
            borderRadius: BorderRadius.circular(12),
            items: [
              DropdownMenuItem(
                value: 'fr',
                child: Text(AppLocalizations.of(context)!.french),
              ),
              DropdownMenuItem(
                value: 'en',
                child: Text(AppLocalizations.of(context)!.english),
              ),
            ],
            onChanged: (value) {
              if (value != null) _changeLanguage(value);
            },
          ),
        ),
      ),
    );
  }
}
