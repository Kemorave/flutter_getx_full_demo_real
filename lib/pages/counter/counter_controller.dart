import 'package:get/get.dart';

class CounterController extends GetxController {
  
  var rxCount = 0.obs;

  int simpleCount = 0;

  void incrementRx() => rxCount.value++;
  void incrementSimple() {
    simpleCount++;
    update(); 
  }
}