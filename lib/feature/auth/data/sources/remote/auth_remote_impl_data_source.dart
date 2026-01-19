import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo/core/error/app_exceptions.dart';
import 'package:todo/core/models/user_model.dart';
import 'package:todo/feature/auth/data/sources/remote/auth_remote_data_source.dart';

@Singleton(as: AuthRemoteDataSource)
class AuthRemoteImplDataSource implements AuthRemoteDataSource {
 @override
Future<UserModel> login(
  String email,
  String password, {
  bool rememberMe = true,
}) async {
  try {
    final emailLower = email.toLowerCase().trim();

    // FIRST: Authenticate the user
    print('Attempting to sign in...');
    await Supabase.instance.client.auth.signInWithPassword(
      email: emailLower,
      password: password,
    );
    print('Sign in successful!');

    // Get current user from auth
    final authUser = Supabase.instance.client.auth.currentUser;
    print('Auth user: ${authUser?.id}, ${authUser?.email}');

    // AFTER successful auth, fetch or create user profile
    print('Fetching user from public.users...');
    var userResponse = await Supabase.instance.client
        .from('users')
        .select('id,email,name,provider')
        .eq('email', emailLower)
        .maybeSingle();
    
    print('User response: $userResponse');

    // If user exists, check provider
    if (userResponse != null) {
      final provider = userResponse['provider'] as String?;
      
      if (provider == 'google') {
        await Supabase.instance.client.auth.signOut();
        throw RemoteException(
          "This account was created using Google Sign-In. "
          "Please use 'Continue with Google' to log in.",
        );
      }
    } else {
      // User doesn't exist in public.users - create it
      print('User not found in public.users, creating...');
      
      if (authUser == null) {
        throw RemoteException("Authentication succeeded but no user session found");
      }

      try {
        print('Inserting user: id=${authUser.id}, email=${authUser.email}');
        
        final insertResult = await Supabase.instance.client.from('users').insert({
          'id': authUser.id,
          'email': authUser.email,
          'name': authUser.userMetadata?['name'] ?? 
                  authUser.email?.split('@')[0] ?? 
                  'User',
          'provider': 'email',
        }).select();
        
        print('Insert result: $insertResult');
        
        // Fetch the newly created user
        userResponse = await Supabase.instance.client
            .from('users')
            .select('id,email,name')
            .eq('email', emailLower)
            .maybeSingle();
            
        print('After insert, fetched user: $userResponse');
        
      } catch (insertError) {
        print('Insert error: $insertError');
        
        // If insert fails, try fetching again (maybe trigger fired in the meantime)
        userResponse = await Supabase.instance.client
            .from('users')
            .select('id,email,name')
            .eq('email', emailLower)
            .maybeSingle();
            
        print('After insert error, fetched user: $userResponse');
        
        if (userResponse == null) {
          throw RemoteException("Failed to create user: $insertError");
        }
      }
    }

    if (userResponse == null) {
      throw RemoteException(
        "Failed to create or fetch user profile. Auth user ID: ${authUser?.id}"
      );
    }

    final userModel = UserModel.fromSupabase(userResponse);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('user', [userModel.name, userModel.email]);
    await prefs.setBool('stayHome', rememberMe);
    
    return userModel;
    
  } on AuthException catch (e) {
    final message = e.message.toLowerCase();

    if (message.contains('invalid login credentials') ||
        message.contains('invalid email or password')) {
      throw RemoteException(
        "Invalid email or password. Please check your credentials.",
      );
    }

    if (message.contains('email not confirmed')) {
      throw RemoteException(
        "Please verify your email address. Check your inbox for the confirmation link.",
      );
    }

    if (message.contains('user not found')) {
      throw RemoteException("No account found. Please sign up first.");
    }

    if (e.statusCode == '429') {
      throw RemoteException(
        "Too many attempts. Please wait before trying again.",
      );
    }

    throw RemoteException(
      e.message.isNotEmpty ? e.message : "Login failed. Please try again.",
    );
  } on PostgrestException catch (e) {
    print('PostgrestException: ${e.code} - ${e.message}');
    throw RemoteException(
      "Database error (${e.code}): ${e.message}",
    );
  } on RemoteException {
    rethrow;
  } catch (e, stackTrace) {
    print('Unexpected error: $e');
    print('Stack trace: $stackTrace');
    throw RemoteException(
      "Login failed: ${e.toString()}",
    );
  }
}

  @override
  Future<void> register(String email, String name, String password) async {
    try {
      final emailLower = email.toLowerCase().trim();
      final nameTrimmed = name.trim();

      // Check for existing email
      final existingUser = await Supabase.instance.client
          .from('users')
          .select('id, provider')
          .eq('email', emailLower)
          .maybeSingle();

      if (existingUser != null) {
        final provider = existingUser['provider'] as String?;

        if (provider == 'google') {
          throw RemoteException(
            "This email is already linked to a Google account. "
            "Please use 'Continue with Google' to sign in.",
          );
        } else {
          throw RemoteException(
            "This email is already registered. Please try logging in.",
          );
        }
      }

      // Check for existing name (case-insensitive)
      final existingName = await Supabase.instance.client
          .from('users')
          .select('id')
          .ilike('name', nameTrimmed)
          .maybeSingle();

      if (existingName != null) {
        throw RemoteException(
          "This name is already taken. Please choose a different name.",
        );
      }

      // Sign up the user (database insertion happens via trigger after email confirmation)
      final response = await Supabase.instance.client.auth.signUp(
        email: emailLower,
        password: password,
        data: {'name': nameTrimmed},
      );

      final user = response.user;

      if (user == null) {
        throw RemoteException(
          "Unable to create account. This email may already be registered.",
        );
      }

    } on AuthException catch (e) {
      final message = e.message.toLowerCase();
      final code = e.statusCode;

      if (message.contains('user already registered')) {
        try {
          final check = await Supabase.instance.client
              .from('users')
              .select('id, provider')
              .eq('email', email.toLowerCase().trim())
              .maybeSingle();

          if (check != null) {
            final provider = check['provider'] as String?;
            if (provider == 'google') {
              throw RemoteException(
                "This email is linked to Google. Please use 'Continue with Google'.",
              );
            }
            throw RemoteException(
              "This email is already registered. Please try logging in.",
            );
          } else {
            throw RemoteException(
              "You already started registration. Please check your email for the confirmation link.",
            );
          }
        } catch (e) {
          if (e is RemoteException) rethrow;
        }

        throw RemoteException(
          "This email is already registered. Please try logging in.",
        );
      }

      if (code == '422' || code == '400') {
        if (message.contains('confirm') || message.contains('verify')) {
          throw RemoteException(
            "A confirmation email has already been sent. Please check your inbox.",
          );
        }

        if (message.contains('email')) {
          throw RemoteException(
            "This email is already in use. Please try logging in.",
          );
        }
      }

      if (code == '429') {
        throw RemoteException("Too many attempts. Please wait a few minutes.");
      }

      if (message.contains('password')) {
        throw RemoteException("Password must be at least 6 characters long.");
      }

      if (message.contains('invalid') && message.contains('email')) {
        throw RemoteException("Please enter a valid email address.");
      }

      throw RemoteException(
        e.message.isNotEmpty
            ? e.message
            : "Registration failed. Please try again.",
      );
    } on PostgrestException catch (e) {
      if (e.code == '23505') {
        if (e.message.contains('name')) {
          throw RemoteException("This name is already taken.");
        }
        throw RemoteException("An account with this email already exists.");
      }

      if (e.code == '42703') {
        throw RemoteException("Database schema error. Please contact support.");
      }

      throw RemoteException("Database error occurred. Please try again later.");
    } on RemoteException {
      rethrow;
    } catch (e) {
      throw RemoteException(
        "Registration failed. Please check your internet connection.",
      );
    }
  }

   @override
Future<void> logout() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
    await prefs.remove('stayHome');
    await prefs.clear(); 
    
    await Supabase.instance.client.auth.signOut();
    
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn.instance;
      await googleSignIn.signOut();
    } catch (e) {
    }
    
  } on AuthException catch (e) {
    throw RemoteException(
      e.message.isNotEmpty ? e.message : "Failed to log out",
    );
  } on PostgrestException catch (e) {
    throw RemoteException(
      e.message.isNotEmpty ? e.message : "Failed to log out",
    );
  } catch (e) {
    throw RemoteException(
      "Logout failed. Please check your internet connection.",
    );
  }
}

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      final webClientId = '${dotenv.env['WEBClIENTID']}';

      final iosClientId = '${dotenv.env['IOSCLIENTID']}';

      final androidClientId =
          '${dotenv.env['ANDROIDCLIENTID']}';

      final GoogleSignIn signIn = GoogleSignIn.instance;

      String? clientId;
      if (Platform.isIOS) {
        clientId = iosClientId;
      } else if (Platform.isAndroid) {
        clientId = androidClientId;
      }

      await signIn.initialize(clientId: clientId, serverClientId: webClientId);

      final googleAccount = await signIn.authenticate();

      final googleAuthorization = await googleAccount.authorizationClient
          .authorizationForScopes(['email']);
      final googleAuthentication = googleAccount.authentication;

      final idToken = googleAuthentication.idToken;
      final accessToken = googleAuthorization?.accessToken;

      if (idToken == null) {
        throw RemoteException('No ID Token found');
      }

      final authResponse = await Supabase.instance.client.auth
          .signInWithIdToken(
            provider: OAuthProvider.google,
            idToken: idToken,
            accessToken: accessToken,
          );

      final user = authResponse.user;
      if (user == null) {
        throw RemoteException("Failed to authenticate with Google");
      }

      // Check if user already exists
      final existingUser = await Supabase.instance.client
          .from('users')
          .select('id,email,name,provider')
          .eq('id', user.id)
          .maybeSingle();

      if (existingUser == null) {
        await Supabase.instance.client.from('users').insert({
          'id': user.id,
          'email': user.email,
          'name':
              user.userMetadata?['full_name'] ??
              user.userMetadata?['name'] ??
              user.email?.split('@')[0] ??
              'User',
          'provider': 'google',
        });

        final newUser = await Supabase.instance.client
            .from('users')
            .select('id,email,name')
            .eq('id', user.id)
            .single();

        return UserModel.fromSupabase(newUser);
      }

      return UserModel.fromSupabase(existingUser);
    } catch (exception) {
      String? message;
      if (exception is PostgrestException || exception is AuthException) {
        message = (exception as dynamic).message;
      } else if (exception is RemoteException) {
        message = exception.message;
      }
      throw RemoteException(message ?? "Failed to sign in with Google");
    }
  }

  @override
  Future<void> requestResetToken(String email) async {
    try {
      final emailLower = email.toLowerCase().trim();

      final existingUser = await Supabase.instance.client
          .from('users')
          .select('id, email, provider')
          .eq('email', emailLower)
          .maybeSingle();

      if (existingUser == null) {
        throw RemoteException(
          "No account found with this email address. Please sign up first.",
        );
      }

      final provider = existingUser['provider'] as String?;

      if (provider == 'google') {
        throw RemoteException(
          "This account was created using Google Sign-In. "
          "Password reset is not available for Google accounts. "
          "Please use 'Continue with Google' to log in.",
        );
      }

      await Supabase.instance.client.auth.resetPasswordForEmail(emailLower);
    } on AuthException catch (e) {
      final message = e.message.toLowerCase();

      // Handle user not found from Supabase
      if (message.contains('user not found') || message.contains('no user')) {
        throw RemoteException(
          "No account found with this email. Please check and try again.",
        );
      }

      // Handle rate limiting
      if (e.statusCode == '429') {
        throw RemoteException(
          "Too many reset requests. Please wait a few minutes before trying again.",
        );
      }

      // Handle invalid email
      if (message.contains('invalid') && message.contains('email')) {
        throw RemoteException("Please enter a valid email address.");
      }

      // Handle email sending failure
      if (message.contains('email') && message.contains('send')) {
        throw RemoteException(
          "Failed to send reset email. Please try again later.",
        );
      }

      // Generic error
      throw RemoteException(
        e.message.isNotEmpty
            ? e.message
            : "Failed to send password reset email. Please try again.",
      );
    } on PostgrestException catch (e) {
      // Handle database errors
      if (e.code == '42703') {
        throw RemoteException(
          "Database configuration error. Please contact support.",
        );
      }

      throw RemoteException(
        "Failed to verify account. Please try again later.",
      );
    } on RemoteException {
      rethrow;
    } catch (e) {
      throw RemoteException(
        "Failed to send reset email. Please check your internet connection.",
      );
    }
  }

  @override
  Future<void> updateUser(String email, String otp, String password) async {
    try {
      final emailLower = email.toLowerCase().trim();

      // Verify OTP and update password (no currentUser check needed)
      await Supabase.instance.client.auth.verifyOTP(
        type: OtpType.recovery,
        token: otp,
        email: emailLower,
      );

      // After OTP verification, update the password
      await Supabase.instance.client.auth.updateUser(
        UserAttributes(password: password),
      );
    } on AuthException catch (e) {
      final message = e.message.toLowerCase();

      if (message.contains('invalid') && message.contains('token')) {
        throw RemoteException(
          "Invalid or expired OTP. Please request a new one.",
        );
      }

      if (message.contains('password')) {
        throw RemoteException("Password must be at least 6 characters long.");
      }

      if (e.statusCode == '429') {
        throw RemoteException(
          "Too many attempts. Please wait before trying again.",
        );
      }

      throw RemoteException(
        e.message.isNotEmpty
            ? e.message
            : "Failed to reset password. Please try again.",
      );
    } on RemoteException {
      rethrow;
    } catch (e) {
      throw RemoteException(
        "Password reset failed. Please check your internet connection.",
      );
    }
  }
}
