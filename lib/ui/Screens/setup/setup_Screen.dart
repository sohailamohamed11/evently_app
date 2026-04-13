import 'package:event_app/ui/Screens/info/info_Screen.dart';
import 'package:event_app/ui/Widgets/Theme_switch.dart';
import 'package:event_app/ui/Widgets/language_swicth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/provider/app_config_provider.dart';
import '../../../l10n/generated/app_localizations.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});
  static const String routeName = "SetupScreen";

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    var localizations = AppLocalizations.of(context);
    if (localizations == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/image/Group_4.png',
                  width: MediaQuery.sizeOf(context).width * 0.4,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported),
                ),
              ),
              Expanded(
                child: Image.asset(
                  provider.isDark()
                      ? "assets/image/Group.png"
                      : "assets/image/being-creative.png",
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image),
                ),
              ),

              Text(
                localizations.personalizeYourExperience,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                localizations.setupMessage,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    localizations.language,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Spacer(),
                  const LanguageSwicth(),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    localizations.theme,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Spacer(),
                  const ThemeSwitch(),
                ],
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, InfoScreen.routeName);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      localizations.letsGo,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
