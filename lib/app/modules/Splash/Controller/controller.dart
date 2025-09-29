import 'package:ecommerceprojet/app/modules/home/View/home.dart';

import 'package:get/get.dart';

time() {
  Future.delayed(const Duration(seconds: 3), () {
    Get.offAll(Home());
  });
}
