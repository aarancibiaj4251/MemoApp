abstract class FutureUseCaseWithoutParams<T> {
  const FutureUseCaseWithoutParams();
  Future<T> call();
}

abstract class FutureUseCaseWithParams<T, Params> {
  const FutureUseCaseWithParams();
  Future<T> call(Params params);
}
