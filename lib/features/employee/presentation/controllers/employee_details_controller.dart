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
