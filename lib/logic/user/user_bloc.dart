import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:luma_2/data/models/user_profile.dart';
import 'package:luma_2/data/repositories/user_repository.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository userRepository;

  UserBloc(this.userRepository) : super(UserInitial()) {
    on<LoadUser>((event, emit) async {
      emit(UserLoading());
      try {
        final user = await userRepository.getUserProfile(event.uid);
        if (user == null) {
          emit(UserError("Профиль не найден"));
        } else {
          emit(UserLoaded(user));
        }
      } catch (e) {
        emit(UserError(e.toString()));
      }
    });

    on<ClearUser>((event, emit) {
      emit(UserInitial());
    });

    on<SetUserProfile>((event, emit) {
      emit(UserLoaded(event.profile));
    });
  }
}
