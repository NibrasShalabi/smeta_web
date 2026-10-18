import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'supported_locales.dart';

part 'locale_provider.g.dart';

@riverpod
class LocaleController extends _$LocaleController {
  @override
  Locale build() => SupportedLocales.ar;

  void toggle() {
    state = state == SupportedLocales.ar ? SupportedLocales.en : SupportedLocales.ar;
  }
}