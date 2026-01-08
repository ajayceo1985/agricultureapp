import 'package:lazygarden/controllers/home/home_controller.dart';
import 'package:lazygarden/controllers/home/lawan_detail_controller.dart';
import 'package:lazygarden/controllers/home/subscription_controller.dart';

import '../controllers/change_password_controller.dart';
import '../controllers/login_controller.dart';
import '../controllers/onBoarding_controller.dart';
import '../controllers/sign_up_controller.dart';
import '../utils/all_imports.dart';
//
// class OnBoardingBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => OnboardingController());
//   }
// }

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController());
  }
}

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
  }
}

class SubscriptionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SubscriptionController());
  }
}

class SignUpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignUpController());
  }
}class LawnBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LawnDetailController());
  }
}

//
class VerificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignUpController());
  }
}
//
// class LicenseDetailsBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => LicenseDetailsController());
//   }
// }
//
// class VehiclesDetailsBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => VehicleDetailsController());
//   }
// }
//
// class InsuranceDetailsBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => InsuranceDetailsController());
//   }
// }
//
// class PaymentStatusBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => PaymentStatusController());
//   }
// }
//
// class AddBankAccountBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => AddBankAccountController());
//   }
// }
//
class ChangePasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChangePasswordController());
  }
}
//
// class HelpBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => HelpController());
//   }
// }
// class EditProfileBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => EditProfileController());
//   }
// }
