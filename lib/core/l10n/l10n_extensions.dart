import 'package:flutter/material.dart';
import 'package:pokedex_field_assistant/core/l10n/gen/app_localizations.dart';

export 'package:pokedex_field_assistant/core/l10n/gen/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
