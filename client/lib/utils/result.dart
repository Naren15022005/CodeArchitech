class Result<T> {
  final T? data;
  final Object? error;
  bool get isSuccess => error == null;
  Result._(this.data, this.error);
  factory Result.ok(T data) => Result._(data, null);
  factory Result.fail(Object error) => Result._(null, error);
}
