import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:nearbuy/core/error/failures.dart';
import 'package:nearbuy/core/models/user_model.dart';
import 'package:nearbuy/core/services/cloudinary_service.dart';
import 'package:nearbuy/features/auth/service/auth_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthService authService;
  AuthBloc(this.authService) : super(AuthState.initial()) {
    on<LogIn>((event, emit) async {
      emit(state.copyWith(isError: false, isLoading: true, failure: null));
      final result = await authService.loginUser(
        email: event.email,
        password: event.password,
      );
      result.fold(
        (failure) => emit(
          state.copyWith(failure: failure, isError: true, isLoading: false),
        ),
        (user) => emit(
          state.copyWith(
            failure: null,
            isError: false,
            isLoading: false,
            user: user,
          ),
        ),
      );
    });
    on<SignUp>((event, emit) async {
      emit(state.copyWith(isError: false, isLoading: true, failure: null));
      final result = await authService.signupUser(
        name: event.name,
        email: event.email,
        password: event.password,
      );
      result.fold(
        (failure) => emit(
          state.copyWith(failure: failure, isError: true, isLoading: false),
        ),
        (user) => emit(
          state.copyWith(
            failure: null,
            isError: false,
            isLoading: false,
            user: user,
          ),
        ),
      );
    });
    on<ValidateToken>((event, emit) async {
      final user = await authService.validateToken();
      if (user == null) {
        emit(state.copyWith(isTokenValid: false, isLoading: false));
      } else {
        emit(state.copyWith(user: user, isTokenValid: true, isLoading: false));
      }
    });
    on<GetLocation>((event, emit) async {
      emit(state.copyWith(isError: false, isLoading: true, failure: null));
      final result = await authService.updateUserLocation(
        latitude: event.latitude,
        longitude: event.longitude,
        locationName: event.cityName,
        userId: state.user!.id,
      );
      result.fold(
        (failure) => emit(
          state.copyWith(failure: failure, isError: true, isLoading: false),
        ),
        (user) => emit(
          state.copyWith(
            failure: null,
            isError: false,
            isLoading: false,
            user: user,
          ),
        ),
      );
    });
    on<UpdateProfilePic>((event, emit) async {
      emit(state.copyWith(isError: false, isLoading: true, failure: null));
      final result = await authService.updateUserProfilePic(
        url: event.imageUrl,
        publicId: event.publicId,
        userId: state.user!.id,
      );
      result.fold(
        (failure) => emit(
          state.copyWith(failure: failure, isError: true, isLoading: false),
        ),
        (user) => emit(
          state.copyWith(
            failure: null,
            isError: false,
            isLoading: false,
            user: user,
          ),
        ),
      );
    });
    on<AddProduct>((event, emit) async {
      emit(state.copyWith(isError: false, isLoading: true, failure: null));
      final cloudinaryService = CloudinaryService();
      final values = await cloudinaryService.uploadProductImages(event.images);
      final result = await authService.addProduct(
        userId: state.user!.id,
        latitude: state.user!.latitude!,
        longitude: state.user!.longitude!,
        name: event.name,
        imageUrls: values.map((e) => e['url']!).toList(),
        imagePublicIds: values.map((e) => e['publicId']!).toList(),
        category: event.category,
        description: event.description,
        price: event.price,
        locationName: state.user!.locationName!,
      );
      result.fold(
        (failure) => emit(
          state.copyWith(failure: failure, isError: true, isLoading: false),
        ),
        (user) => emit(
          state.copyWith(failure: null, isError: false, isLoading: false),
        ),
      );
    });
  }
}
