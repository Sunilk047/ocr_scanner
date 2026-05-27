class ScanResult<T> {
  final T? data;
  final String? error;

  const ScanResult.success(this.data) : error = null;
  const ScanResult.failure(this.error) : data = null;

  bool get isSuccess => error == null;
  bool get isFailure => error != null;

  R when<R>({required R Function(T? data) success, required R Function(String error) failure}) {
    if (isSuccess) return success(data);
    return failure(error!);
  }
}
