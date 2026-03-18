import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/employee_details_model.dart';
import '../repositories/employee_repository.dart';

class GetEmployeeDetails implements UseCase<EmployeeDetails, Params> {
  final EmployeeRepository repository;

  GetEmployeeDetails(this.repository);

  @override
  Future<Either<Failure, EmployeeDetails>> call(Params params) async {
    return await repository.getEmployeeDetails(params.id);
  }
}

class Params extends Equatable {
  final int id;

  const Params({required this.id});

  @override
  List<Object> get props => [id];
}
