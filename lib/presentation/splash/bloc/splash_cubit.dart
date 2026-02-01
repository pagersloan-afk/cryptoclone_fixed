import 'package:ecommerce_app/domain/auth/usecases/is_logged_in.dart';
import 'package:ecommerce_app/firebase_options.dart';
import 'package:ecommerce_app/service_locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(DisplaySplash());

  Future<void> appStarted() async {
    try {
      emit(DisplaySplash());

      // Initialize Firebase
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      // Initialize Supabase (moved from main.dart)
      await Supabase.initialize(
        url: 'https://nnvqhheovplpyggfhobt.supabase.co',
        anonKey:
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5udnFoaGVvdnBscHlnZ2Zob2J0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk1MzY5NDMsImV4cCI6MjA4NTExMjk0M30.BNnfqs2JSA_AZfzqkvEcX0I9spssid1Fi_PJeHa_3CQ',
      );

      // Initialize service locator
      await initializeDependencies();

      // Keep splash visible for UX
      await Future.delayed(const Duration(seconds: 2));

      // Check login state
      var isLoggedIn = await sl<IsLoggedInUseCase>().call();
      if (isLoggedIn) {
        emit(Authenticated());
      } else {
        emit(UnAuthenticated());
      }
    } catch (e) {
      emit(SplashError(e.toString()));
    }
  }
}

// States
abstract class SplashState {}

class DisplaySplash extends SplashState {}

class Authenticated extends SplashState {}

class UnAuthenticated extends SplashState {}

class SplashError extends SplashState {
  final String message;
  SplashError(this.message);
}
