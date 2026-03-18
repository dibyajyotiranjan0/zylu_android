import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';
import '../models/employee_model.dart';
import '../models/employee_details_model.dart';

abstract class EmployeeRemoteDataSource {
  Future<List<Employee>> getAllEmployees();
  Future<EmployeeDetails> getEmployeeDetails(int id);
}

class EmployeeRemoteDataSourceImpl implements EmployeeRemoteDataSource {
  final ApiClient apiClient;

  EmployeeRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<Employee>> getAllEmployees() async {
    final decodedJson = await apiClient.get(ApiConstants.allEmployees);
    final List<dynamic> data = decodedJson['data'] ?? [];
    return data.map((json) => Employee.fromJson(json)).toList();
  }

  @override
  Future<EmployeeDetails> getEmployeeDetails(int id) async {
    final decodedJson = await apiClient.post(
      ApiConstants.employeeDetails,
      body: {'id': id.toString()},
    );
    final dynamic data = decodedJson['data'] ?? decodedJson;
    return EmployeeDetails.fromJson(data);
  }
}
