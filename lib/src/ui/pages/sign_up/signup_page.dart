import 'package:entregas/src/base/views/base_view.dart';
import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/pages/sign_up/sign_up_view_model.dart';
import 'package:entregas/src/ui/pages/state_providers/loading_provider.dart';
import 'package:entregas/src/ui/widgets/back_button.dart';
import 'package:entregas/src/ui/widgets/rounded_button.dart';
import 'package:entregas/src/ui/widgets/text_form_field/custom_text_form_field.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget with BaseView {
  final SignUpViewModel _viewModel;
  SignupPage({SignUpViewModel? viewModel})
    : _viewModel = viewModel ?? DefalultSignUpViewModel();

  @override
  Widget build(BuildContext context) {
    _viewModel.initState(
      loadingStateProvider: Provider.of<LoadingStateProvider>(context),
    );
    return _viewModel.loadingState.isLoading
        ? loadingView
        : Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.white,
              leading: Builder(
                builder: (context) {
                  return backButton(context, Colors.black);
                },
              ),
            ),
            body: CustomScrollView(
              slivers: [
                SliverList(
                  delegate: SliverChildListDelegate([
                    Center(
                      child: Form(
                        key: _viewModel.formKey,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: [
                              Titulo(
                                texto: 'Create an account',
                                color: Colors.black,
                                size: 30,
                                bold: true,
                              ),
                              SizedBox(height: 20),
                              CustomTextFormField(
                                textFormFieldType:
                                    CustomTextFormFieldType.username,
                                hintText: 'Username',
                                delegate: _viewModel,
                              ),
                              CustomTextFormField(
                                textFormFieldType:
                                    CustomTextFormFieldType.email,
                                hintText: 'Email',
                                delegate: _viewModel,
                              ),
                              CustomTextFormField(
                                textFormFieldType:
                                    CustomTextFormFieldType.phone,
                                hintText: 'Phone',
                                delegate: _viewModel,
                              ),
                              GestureDetector(
                                onTap: () => _selectDate(context),
                                child: AbsorbPointer(
                                  child: CustomTextFormField(
                                    textFormFieldType:
                                        CustomTextFormFieldType.dateOfBirth,
                                    hintText: 'Date of Birth',
                                    delegate: _viewModel,
                                    controller: _viewModel.dateController,
                                  ),
                                ),
                              ),
                              CustomTextFormField(
                                textFormFieldType:
                                    CustomTextFormFieldType.password,
                                hintText: 'Password',
                                delegate: _viewModel,
                              ),
                              roundedButton(
                                color: orange,
                                label: 'Sign up',
                                radius: 30,
                                func: () {
                                  // Navigator.pushNamed(context, 'tabs');
                                },
                                // funcion: navegar,
                              ),
                              Titulo(
                                padding: EdgeInsets.symmetric(vertical: 30),
                                texto:
                                    'By clicking Sign up you agree to the following terms and Conditions whithout reservations',
                                color: Colors.black,
                                size: 13,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ]),
                ),
              ],
            ),
          );
  }
}

extension UserAction on SignupPage {
  void _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1960, 1),
      initialDate: _viewModel.selectedDate,
      lastDate: DateTime(2100),
      locale: Locale('es', ''),
    );
    if (picked != null && picked != _viewModel.selectedDate) {
      _viewModel.signUpModel?.date =
          "${picked.toLocal().day}/${picked.toLocal().month}/${picked.toLocal().year}/";
      _viewModel.dateController.text =
          "${picked.toLocal().day}/${picked.toLocal().month}/${picked.toLocal().year}/";
    }
  }
}
