import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/models/profile_model.dart';

class ProfileCubit extends Cubit<UserProfile> {
  ProfileCubit()
      : super(
          UserProfile(
            name: 'John Doe',
            email: 'john.doe@example.com',
            mobile: '+91 98765 43210',
            photoUrl: 'https://via.placeholder.com/150',
          ),
        );

  void updateProfile(UserProfile updatedProfile) {
    emit(updatedProfile);
  }
}
