// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// import 'storage_provider.dart';
//
// class OnboardingNotifier extends Notifier<bool> {
//   @override
//   bool build() => ref.read(storageServiceProvider).isOnboardingDone;
//
//   Future<void> complete() async {
//     await ref.read(storageServiceProvider).setOnboardingDone(value: true);
//     state = true;
//   }
// }
//
// final onboardingProvider = NotifierProvider<OnboardingNotifier, bool>(
//   OnboardingNotifier.new,
// );

import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnboardingNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void complete() => state = true;
}

final onboardingProvider = NotifierProvider<OnboardingNotifier, bool>(
  OnboardingNotifier.new,
);