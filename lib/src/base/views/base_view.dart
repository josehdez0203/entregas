import 'package:entregas/src/base/views/loading_view.dart';
import 'package:entregas/src/ui/pages/state_providers/error_state_provider.dart';
import 'package:flutter/widgets.dart';

mixin BaseView {
  final Widget loadingView = LoadingView();
  final ErrorStateProvider errorStateProvider = ErrorStateProvider();
}
