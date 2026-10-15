import 'package:srp/config/consts.dart';

class StoreManager {
  StoreManager._internal();
  static final StoreManager _instance = StoreManager._internal();
  static StoreManager get instance => _instance;
  String storeName = emptyString;
  String storeAddress = emptyString;
  String storeEmailAddress = emptyString;
  String phoneNumber = emptyString;
}
