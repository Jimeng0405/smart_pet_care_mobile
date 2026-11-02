import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/pages/application/view/application.dart';
import 'package:smart_pet_care/pages/global.dart';
import 'package:smart_pet_care/pages/phone_sign_in/view/phone_sign_in.dart';
import 'package:smart_pet_care/pages/register/view/register.dart';
import 'package:smart_pet_care/pages/sign_in/view/sign_in.dart';
import 'package:smart_pet_care/pages/welcome/view/welcome.dart';

class AppPages {
  static List<RouteEntity> routes() {
    return [
      RouteEntity(path: AppRoutesNames.WELCOME, page: Welcome()),
      RouteEntity(path: AppRoutesNames.SIGN_IN, page: SignIn()),
      RouteEntity(path: AppRoutesNames.REGISTER, page: Register()),
      RouteEntity(path: AppRoutesNames.PHONE_SIGN_IN, page: PhoneSignIn()),
      RouteEntity(path: AppRoutesNames.APPLICATION, page: Application()),
  
    ];
  }

  static MaterialPageRoute generateRouteSettings(RouteSettings settings) {
    if (settings.name != null) {
      // .where() is used to find items that match a condition in a list.
      // where() returns an Iterable, which can contain multiple items.
      var result = routes().where((element) {
        return element.path == settings.name;
      });

      if (result.isNotEmpty) {
        bool deviceFirstTime = Global.storageService.getDeviceOpenFirst();

        if (result.first.path == AppRoutesNames.WELCOME && deviceFirstTime) {
          bool isLoggedIn = Global.storageService.isLoggedIn();
          if (isLoggedIn) {
            return MaterialPageRoute(
              builder: (context) {
                return Application();
              },
              settings: settings,
            );
          } else {
            return MaterialPageRoute(
              builder: (context) {
                return SignIn();
              },
              settings: settings,
            );
          }
        } else {
          return MaterialPageRoute(
            builder: (context) {
              return result.first.page;
            },
            settings: settings,
          );
        }
      }
    }

    return MaterialPageRoute(
      builder: (context) {
        return Welcome();
      },
      settings: settings,
    );
  }
}

class RouteEntity {
  String path;
  Widget page;
  RouteEntity({required this.path, required this.page});
}
