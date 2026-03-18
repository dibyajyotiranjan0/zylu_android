import 'package:get/get.dart';
import '../../data/models/employee_details_model.dart';
import '../../domain/usecases/get_employee_details.dart';

class EmployeeDetailsController extends GetxController {
  final GetEmployeeDetails _getEmployeeDetailsUseCase;

  EmployeeDetailsController({
    required GetEmployeeDetails getEmployeeDetailsUseCase,
  }) : _getEmployeeDetailsUseCase = getEmployeeDetailsUseCase;

  final Rx<EmployeeDetails?> employee = Rx<EmployeeDetails?>(null);
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;

  double calculateTotalYearsOfExperience() {
    final experiences = employee.value?.experience;
    if (experiences == null || experiences.isEmpty) {
      return 0.0;
    }

    double totalYears = 0.0;
    for (var exp in experiences) {
      if (exp.startDate == null || exp.startDate!.isEmpty) {
        if (exp.yearsOfExperience != null) {
          totalYears += exp.yearsOfExperience!.toDouble();
        }
        continue;
      }

      try {
        DateTime start = DateTime.parse(exp.startDate!);
        DateTime end = (exp.endDate != null && exp.endDate!.isNotEmpty)
            ? DateTime.parse(exp.endDate!)
            : DateTime.now();

        int days = end.difference(start).inDays;
        totalYears += days / 365.25;
      } catch (e) {
        if (exp.yearsOfExperience != null) {
          totalYears += exp.yearsOfExperience!.toDouble();
        }
      }
    }
    return totalYears;
  }

  bool isFlagged() {
    final profile = employee.value?.profile;
    if (profile?.status != 1) return false;
    return calculateTotalYearsOfExperience() > 5;
  }

  int? _employeeId;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args != null && args is int) {
      _employeeId = args;
      fetchEmployeeDetails(args);
    } else {
      errorMessage.value = 'Invalid employee ID';
      isLoading.value = false;
    }
  }

  Future<void> refreshDetails() async {
    if (_employeeId != null) {
      await fetchEmployeeDetails(_employeeId!);
    }
  }

  Future<void> fetchEmployeeDetails(int id) async {
    isLoading.value = true;
    errorMessage.value = '';

    final result = await _getEmployeeDetailsUseCase(Params(id: id));

    result.fold(
      (failure) {
        errorMessage.value = failure.message;
        isLoading.value = false;
      },
      (employeeData) {
        employee.value = employeeData;
        isLoading.value = false;
      },
    );
  }
}
