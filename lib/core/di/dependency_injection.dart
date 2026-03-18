import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../network/api_client.dart';
import '../../features/employee/data/datasources/employee_remote_data_source.dart';
import '../../features/employee/data/repositories/employee_repository_impl.dart';
import '../../features/employee/domain/repositories/employee_repository.dart';
import '../../features/employee/domain/usecases/get_all_employees.dart';
import '../../features/employee/domain/usecases/get_employee_details.dart';

class DependencyInjection {
  static Future<void> init() async {
    // Core Network Layer
    Get.lazyPut(() => http.Client(), fenix: true);
    Get.lazyPut(() => ApiClient(client: Get.find()), fenix: true);

    // Data Sources
    Get.lazyPut<EmployeeRemoteDataSource>(
      () => EmployeeRemoteDataSourceImpl(apiClient: Get.find()),
      fenix: true,
    );

    // Repositories
    Get.lazyPut<EmployeeRepository>(
      () => EmployeeRepositoryImpl(remoteDataSource: Get.find()),
      fenix: true,
    );

    // Use Cases
    Get.lazyPut(() => GetAllEmployees(Get.find()), fenix: true);
    Get.lazyPut(() => GetEmployeeDetails(Get.find()), fenix: true);
  }
}
