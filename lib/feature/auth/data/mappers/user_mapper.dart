

import 'package:todo/core/models/user_model.dart';
import 'package:todo/feature/auth/domain/entities/user_entity.dart';

extension UserMapper on UserModel {
  UserEntity toEntity() => UserEntity(
    name: name,
    email: email,
    
  );
}
