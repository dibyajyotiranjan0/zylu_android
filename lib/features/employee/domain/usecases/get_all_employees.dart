import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/employee_model.dart';
import '../repositories/employee_repository.dart';

class GetAllEmployees implements UseCase<List<Employee>, NoParams> {
  final EmployeeRepository repository;

  GetAllEmployees(this.repository);

  @override
  Future<Either<Failure, List<Employee>>> call(NoParams params) async {
    return await repository.getAllEmployees();
  }
}
