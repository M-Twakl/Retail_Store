import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../data/repositories/profile_repository_impl.dart';

class ProfileState extends Equatable {
  final UserEntity? user;
  final bool notificationsEnabled;
  final bool isLoading;

  const ProfileState({
    this.user,
    this.notificationsEnabled = true,
    this.isLoading = false,
  });

  ProfileState copyWith({
    UserEntity? user,
    bool? notificationsEnabled,
    bool? isLoading,
  }) {
    return ProfileState(
      user: user ?? this.user,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [user, notificationsEnabled, isLoading];
}

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository _repository;

  ProfileCubit(this._repository)
      : super(
          ProfileState(
            notificationsEnabled: _repository.getNotificationsEnabled(),
          ),
        );

  Future<void> loadProfile() async {
    emit(state.copyWith(isLoading: true));
    final user = await _repository.loadProfile();
    emit(state.copyWith(user: user, isLoading: false));
  }

  Future<void> updateProfile({
    required String firstName,
    required String lastName,
    required String email,
  }) async {
    final current = state.user;
    if (current == null) return;
    emit(state.copyWith(isLoading: true));
    final updated = await _repository.updateProfile(
      current: current,
      firstName: firstName,
      lastName: lastName,
      email: email,
    );
    emit(state.copyWith(user: updated, isLoading: false));
  }

  Future<void> toggleNotifications(bool enabled) async {
    await _repository.setNotificationsEnabled(enabled);
    emit(state.copyWith(notificationsEnabled: enabled));
  }
}
