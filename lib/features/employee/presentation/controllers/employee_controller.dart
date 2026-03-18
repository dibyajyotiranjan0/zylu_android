import 'package:get/get.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/employee_model.dart';
import '../../domain/usecases/get_all_employees.dart';

class EmployeeController extends GetxController {
  final GetAllEmployees getAllEmployeesUseCase;

  EmployeeController({required this.getAllEmployeesUseCase});

  final RxList<Employee> employees = <Employee>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchEmployees();
  }

  Future<void> fetchEmployees() async {
    isLoading.value = true;
    errorMessage.value = '';

    final result = await getAllEmployeesUseCase(NoParams());

    result.fold(
      (failure) {
        errorMessage.value = failure.message;
        isLoading.value = false;
      },
      (employeeList) {
        employees.value = employeeList;
        isLoading.value = false;
      },
    );
  }
}
