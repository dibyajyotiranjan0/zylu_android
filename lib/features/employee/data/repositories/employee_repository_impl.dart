import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/employee_model.dart';
import '../../data/models/employee_details_model.dart';
import '../../domain/repositories/employee_repository.dart';
import '../datasources/employee_remote_data_source.dart';

class EmployeeRepositoryImpl implements EmployeeRepository {
  final EmployeeRemoteDataSource remoteDataSource;

  EmployeeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Employee>>> getAllEmployees() async {
    try {
      final remoteEmployees = await remoteDataSource.getAllEmployees();
      return Right(remoteEmployees);
    } on ServerException {
      return Left(ServerFailure('Server Failure: Unable to fetch employees.'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, EmployeeDetails>> getEmployeeDetails(int id) async {
    try {
      final remoteEmployee = await remoteDataSource.getEmployeeDetails(id);
      return Right(remoteEmployee);
    } on ServerException {
      return Left(
        ServerFailure('Server Failure: Unable to fetch employee details.'),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
