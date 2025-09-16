import 'package:google_sign_in/google_sign_in.dart' as gsign;
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/auth/login_usecase.dart';
import '../../../domain/usecases/auth/logout_usecase.dart';
import '../../../domain/usecases/auth/register_usecase.dart';
import '../../../domain/entities/user.dart' as app_user;
import '../../../core/errors/failures.dart';
import 'auth_event.dart';
import 'auth_state.dart';

/// BLoC for handling authentication state
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final LogoutUseCase logoutUseCase;
  final RegisterUseCase registerUseCase;

  AuthBloc({
    required this.loginUseCase,
    required this.logoutUseCase,
    required this.registerUseCase,
  }) : super(const AuthInitial()) {
    on<LoginEvent>(_onLogin);
    on<RegisterEvent>(_onRegister);
    on<LogoutEvent>(_onLogout);
    on<CheckAuthStatusEvent>(_onCheckAuthStatus);
    on<GetCurrentUserEvent>(_onGetCurrentUser);
    on<GuestLoginEvent>(_onGuestLogin);
    on<GoogleLoginEvent>(_onGoogleLogin);
  }

  /// Handle Google login event
  Future<void> _onGoogleLogin(
      GoogleLoginEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    try {
      final googleSignIn = gsign.GoogleSignIn(
        serverClientId: "783091376144-kdh0rslmvhov881ankqir1vfj7s6fkca.apps.googleusercontent.com",
      );


      var googleUser = await googleSignIn.signInSilently();
      googleUser ??= await googleSignIn.signIn();

      if (googleUser == null) {
        emit(const AuthError(message: 'Google Sign-In cancelled.'));
        return;
      }

      final googleAuth = await googleUser.authentication;
      final credential = firebase_auth.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await firebase_auth.FirebaseAuth.instance
          .signInWithCredential(credential);

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        emit(const AuthError(message: 'Google Sign-In failed: No user.'));
        return;
      }

      // Parse displayName into firstName and lastName
      String firstName = '';
      String lastName = '';
      if (firebaseUser.displayName != null &&
          firebaseUser.displayName!.isNotEmpty) {
        final parts = firebaseUser.displayName!.split(' ');
        firstName = parts.first;
        lastName = parts.length > 1 ? parts.sublist(1).join(' ') : '';
      }

      final appUser = app_user.User(
        id: -2, // constant for Google users
        email: firebaseUser.email ?? '',
        username: firebaseUser.displayName ?? '',
        firstName: firstName,
        lastName: lastName,
        image: firebaseUser.photoURL,
        token: await firebaseUser.getIdToken(),
      );

      emit(AuthAuthenticated(user: appUser));
    } catch (e) {
      emit(AuthError(message: 'Google Sign-In failed: $e'));
    }
  }

  /// Handle login event
  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());

    final result = await loginUseCase(
      username: event.username,
      password: event.password,
    );

    // Debug
    final firebaseUser = firebase_auth.FirebaseAuth.instance.currentUser;
    print(
        'DEBUG: FirebaseAuth currentUser: ${firebaseUser?.uid}, email: ${firebaseUser?.email}');

    result.fold(
          (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
          (user) => emit(AuthAuthenticated(user: user)),
    );
  }

  /// Handle register event
  Future<void> _onRegister(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());

    final result = await registerUseCase(
      username: event.username,
      email: event.email,
      password: event.password,
      firstName: event.firstName,
      lastName: event.lastName,
    );

    result.fold(
          (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
          (user) => emit(AuthAuthenticated(user: user)),
    );
  }

  /// Handle logout event
  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());

    final result = await logoutUseCase();

    result.fold(
          (failure) => emit(AuthError(message: _mapFailureToMessage(failure))),
          (_) => emit(const AuthUnauthenticated()),
    );
  }

  /// Handle check auth status event
  Future<void> _onCheckAuthStatus(
      CheckAuthStatusEvent event, Emitter<AuthState> emit) async {
    // For now, always unauthenticated
    emit(const AuthUnauthenticated());
  }

  /// Handle get current user event
  Future<void> _onGetCurrentUser(
      GetCurrentUserEvent event, Emitter<AuthState> emit) async {
    emit(const AuthUnauthenticated());
  }

  /// Handle guest login
  Future<void> _onGuestLogin(
      GuestLoginEvent event, Emitter<AuthState> emit) async {
    final guestUser = app_user.User(
      id: -1,
      username: 'guest',
      email: 'guest@example.com',
      firstName: 'Guest',
      lastName: 'User',
    );

    emit(AuthAuthenticated(user: guestUser));
  }

  /// Map failure to user-friendly message
  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case NetworkFailure:
        return 'No internet connection. Please check your network.';
      case ServerFailure:
        return failure.message;
      case AuthFailure:
        return failure.message;
      case ValidationFailure:
        return failure.message;
      case CacheFailure:
        return 'Failed to save data locally.';
      default:
        return 'An unexpected error occurred.';
    }
  }
}
