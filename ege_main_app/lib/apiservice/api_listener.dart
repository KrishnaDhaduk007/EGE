import 'package:ege_main_app/utils/constant.dart';

abstract class ApiResponseListener<T> {
  void onSuccess(T data);
  void onError(String message, int? statusCode);
}
class CommonApiResponseListener<T> implements ApiResponseListener<T> {
  final void Function(T) onSuccessCallback;
  final String? successMessage;
  final void Function(String, int?)? onErrorCallback;

  CommonApiResponseListener({
    required this.onSuccessCallback,
     this.onErrorCallback,
    this.successMessage,
  });

  @override
  void onSuccess(T data) {
    print("data: $data");

    if (successMessage != null && successMessage!.isNotEmpty) {
      Constant().showCommonSnackBar(message: successMessage!, isError: false);
    }
    onSuccessCallback(data);
  }

  @override
  void onError(String message, int? statusCode) {
    print("Error: $message ($statusCode)");

    if (onErrorCallback!=null) {
      onErrorCallback!(message, statusCode);
    }
    Constant().showCommonSnackBar( message: message,isError: true);
  }
}
