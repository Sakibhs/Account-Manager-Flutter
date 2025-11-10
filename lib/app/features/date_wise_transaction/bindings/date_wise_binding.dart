import 'package:get/get.dart';
import '../controllers/date_wise_controller.dart';

class DateWiseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DateWiseController>(() => DateWiseController());
  }
}
