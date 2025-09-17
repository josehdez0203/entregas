import 'package:entregas/src/base/api_service/app_error.dart';
import 'package:entregas/src/ui/widgets/error_alert_view.dart';
import 'package:flutter/material.dart';

mixin ErrorStateProviderDelegate {
  void setFailure({required BuildContext context, required Failure value});
}

class ErrorStateProvider extends ChangeNotifier
    with ErrorStateProviderDelegate {
  late Failure _failure;

  @override
  void setFailure({required BuildContext context, required Failure value}) {
    _failure = value;
    showAlert(context: context, message: _failure.toString());
    notifyListeners();
  }

  void showAlert({required BuildContext context, required String message}) {
    ErrorAlertView.showErrorAlertDialog(
      context: context,
      subtitle: message,
      ctaButtonAction: () {
        Navigator.pop(context);
      },
    );
  }
}
