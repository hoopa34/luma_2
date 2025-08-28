part of 'user_bloc.dart';

abstract class UserEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadUser extends UserEvent {
  final String uid;
  LoadUser(this.uid);

  @override
  List<Object?> get props => [uid];
}

class SetUserProfile extends UserEvent {
  final UserProfile profile;
  SetUserProfile(this.profile);

  @override
  List<Object?> get props => [profile];
}


class ClearUser extends UserEvent {}
