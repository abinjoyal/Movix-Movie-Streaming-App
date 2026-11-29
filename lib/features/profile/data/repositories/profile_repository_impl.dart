import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';
import '../models/profile_model.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource _remoteDataSource;

  ProfileRepositoryImpl(this._remoteDataSource);

  @override
  Future<UserProfile> getProfile() async {
    return _remoteDataSource.getProfile();
  }

  @override
  Future<UserProfile> updateProfile(UserProfile profile) async {
    final model = ProfileModel.fromEntity(profile);
    return _remoteDataSource.updateProfile(model);
  }

  @override
  Future<String> uploadAvatar(String imagePath) async {
    return _remoteDataSource.uploadAvatar(imagePath);
  }
}

