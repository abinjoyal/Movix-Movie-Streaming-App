import '../entities/user_profile.dart';
import '../repositories/profile_repository.dart';

class UpdateProfileUseCase {
  final ProfileRepository _repository;

  UpdateProfileUseCase(this._repository);

  Future<UserProfile> call(UserProfile profile) {
    return _repository.updateProfile(profile);
  }
}

