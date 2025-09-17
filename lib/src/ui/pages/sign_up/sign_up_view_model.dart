import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/base/constants/local_storage_keys.dart';
import 'package:entregas/src/domain/use_cases/auth/signup/signup_parameters.dart';
import 'package:entregas/src/domain/use_cases/auth/signup/signup_usecase.dart';
import 'package:entregas/src/domain/use_cases/local_storage/local_storage_use_case_parameters.dart';
import 'package:entregas/src/domain/use_cases/local_storage/save_local_storage_use_case.dart';
import 'package:entregas/src/ui/pages/sign_up/sign_up_model.dart';
import 'package:entregas/src/ui/pages/state_providers/loading_provider.dart';
import 'package:entregas/src/ui/utils/helpers/result_type.dart';
import 'package:entregas/src/ui/widgets/text_form_field/custom_text_form_field.dart';
import 'package:flutter/material.dart';

abstract class SignUpViewModelInput {
  late LoadingStateProvider loadingState;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController dateController;
  late DateTime selectedDate;
  SignUpModel? signUpModel = SignUpModel();

  void initState({required LoadingStateProvider loadingStateProvider});
  Future<Result<bool, Failure>> signUp();
  bool isFormValidate();
}

abstract class SignUpViewModel extends SignUpViewModelInput
    with TextFormFieldDelegate {}

class DefalultSignUpViewModel extends SignUpViewModel {
  final SignUpUseCase _signUpUsecase;
  final SaveLocalStorageUseCase _saveLocalStorageUseCase;

  DefalultSignUpViewModel({
    SignUpUseCase? signupUseCase,
    SaveLocalStorageUseCase? saveLocalStorageUseCase,
  }) : _signUpUsecase = signupUseCase ?? DefaultSignUpUsecase(),
       _saveLocalStorageUseCase =
           saveLocalStorageUseCase ?? DefaultSaveLocalStorageUseCase();
  @override
  void initState({required LoadingStateProvider loadingStateProvider}) {
    loadingStateProvider = loadingStateProvider;
    dateController = TextEditingController();
    selectedDate = DateTime.now();
  }

  @override
  bool isFormValidate() {
    return f<F7>ormKey.currentState?.validate() ?? false;
  }

  @override
  Future<Result<bool, Failure>> signUp() {
    loadingState.setLoadingState(isLoading: true);
    return _signUpUsecase
        .execute(
          params: SignupUseCaseParameters(
            username: signUpModel?.username ?? "",
            email: signUpModel?.email ?? "",
            password: signUpModel?.password ?? "",
            phone: signUpModel?.phone ?? "",
            date: signUpModel?.date ?? "",
          ),
        )
        .then((result) {
          switch (result.status) {
            case ResultStatus.success:
              _saveLocalStorageUseCase.execute(
                params: SaveLocalStorageParameters(
                  key: LocalStorageKeys.idToken,
                  value: result.value?.idToken ?? "",
                ),
              );
              loadingState.setLoadingState(isLoading: false);
              return Result.success(true);
            case ResultStatus.error:
              loadingState.setLoadingState(isLoading: false);
              return Result.failure(result.error);
          }
        });
  }

  @override
  onChanged({
    required String newValue,
    required CustomTextFormFieldType customTextFormFieldType,
  }) {
    switch (customTextFormFieldType) {
      case CustomTextFormFieldType.email:
        signUpModel?.email = newValue;
        break;
      case CustomTextFormFieldType.password:
        signUpModel?.password = newValue;
        break;
      case CustomTextFormFieldType.username:
        signUpModel?.username = newValue;
        break;
      case CustomTextFormFieldType.phone:
        signUpModel?.phone = newValue;
        break;
      case CustomTextFormFieldType.dateOfBirth:
        signUpModel?.date = newValue;
        break;
    }
  }
}
