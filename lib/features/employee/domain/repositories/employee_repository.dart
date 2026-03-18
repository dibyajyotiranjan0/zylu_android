import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/employee_model.dart';
import '../../data/models/employee_details_model.dart';

abstract class EmployeeRepository {
  Future<Either<Failure, List<Employee>>> getAllEmployees();
  Future<Either<Failure, EmployeeDetails>> getEmployeeDetails(int id);
}
