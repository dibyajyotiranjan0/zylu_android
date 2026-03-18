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

  double calculateExperience(Employee employee) {
    final exp = employee.latestExperience;
    if (exp == null || exp.startDate == null || exp.startDate!.isEmpty) {
      if (exp?.yearsOfExperience != null) {
        return double.tryParse(exp!.yearsOfExperience.toString()) ?? 0.0;
      }
      return 0.0;
    }

    try {
      DateTime start = DateTime.parse(exp.startDate!);
      DateTime end = (exp.endDate != null && exp.endDate!.isNotEmpty)
          ? DateTime.parse(exp.endDate!)
          : DateTime.now();

      int days = end.difference(start).inDays;
      return days / 365.25;
    } catch (e) {
      if (exp.yearsOfExperience != null) {
        return double.tryParse(exp.yearsOfExperience.toString()) ?? 0.0;
      }
      return 0.0;
    }
  }

  bool isFlagged(Employee employee) {
    if (employee.status != 1) return false;
    return calculateExperience(employee) > 5;
  }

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
