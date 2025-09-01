import '../../../../core/utils/SnackBar/snackbar.helper.dart';
import '../../Contexter/contexter.service.dart';
import 'error_model.dart';

class ErrorPresenter {
  static Future<void> present(AppError error) async {
    if (error.type == AppErrorType.generic) {
      //t2 Generic Error Presenting
      //
      return SnackbarHelper.showError(
        Contexter.currentContext,
        title: error.code,
        message: "A Generic error has occurred!",
        duration: const Duration(seconds: 5),
      );
      //
    } else if (error.type == AppErrorType.presentable) {
      //t2 Presentable Error Presenting
      //
      return SnackbarHelper.showError(
        Contexter.currentContext,
        title: error.code,
        message: error.msg,
        duration: const Duration(seconds: 5),
      );
      //
    }
  }
}
