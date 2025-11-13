import 'package:injectable/injectable.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo/core/error/app_exceptions.dart';
import 'package:todo/feature/auth/data/sources/local/auth_local_data_source.dart';

@Singleton(as: AuthLocalDataSource)
class AuthLocalImplDataSource implements AuthLocalDataSource {
  @override
  Future<bool> userStayHome() async {
    try {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      final session = Supabase.instance.client.auth.currentSession;
      if (session == null) {
        preferences.setBool("stayHome", false);
        return false;
      }
      final refreshToken = session.refreshToken;
      if (session.isExpired) {
        await Supabase.instance.client.auth.refreshSession(refreshToken);
      }
      preferences.setBool("stayHome", true);
      return true;
    } catch (e) {
      throw LocalException(e.toString());
    }
  }
}
