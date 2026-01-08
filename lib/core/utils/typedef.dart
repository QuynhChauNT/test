import 'package:dartz/dartz.dart';
import '../error/failures.dart';

/// Type definitions for common patterns
typedef ResultFuture<T> = Future<Either<Failure, T>>;
typedef ResultVoid = Future<Either<Failure, void>>;
typedef DataMap = Map<String, dynamic>;
