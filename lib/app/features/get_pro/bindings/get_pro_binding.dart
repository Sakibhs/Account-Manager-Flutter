import 'package:get/get.dart';
import '../controllers/get_pro_controller.dart';

class GetProBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GetProController>(() => GetProController());
  }
}
