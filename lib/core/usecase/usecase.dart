/// Base Use Case interface
/// All use cases should implement this interface
abstract class UseCase<T, Params> {
  const UseCase();

  Future<T> call(Params params);
}

/// No Parameters class for use cases that don't require params
class NoParams {
  const NoParams();
}
