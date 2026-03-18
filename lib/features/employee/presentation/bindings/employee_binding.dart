import 'package:get/get.dart';
import '../controllers/employee_controller.dart';
import '../controllers/employee_details_controller.dart';

class EmployeeBinding extends Bindings {
  @override
  void dependencies() {
    // Presentation Layer
    Get.lazyPut(() => EmployeeController(getAllEmployeesUseCase: Get.find()));
  }
}

class EmployeeDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => EmployeeDetailsController(getEmployeeDetailsUseCase: Get.find()),
    );
  }
}
