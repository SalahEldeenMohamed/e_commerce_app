import 'package:e_commerce_app/core/routes_manager/routes.dart';
import 'package:e_commerce_app/features/auth/sign_in_screen.dart';
import 'package:e_commerce_app/features/auth/sign_up_screen.dart';
import 'package:e_commerce_app/features/product_details/product_details.dart';
import 'package:e_commerce_app/features/products_screen/product_screen.dart';
import 'package:e_commerce_app/features/splash/splash_screen.dart';
import 'package:flutter/material.dart';

import '../../features/cart/cart_screen.dart';
import '../../features/main_layout/main_layout_screen.dart';

class RouteGenerator {
  static Route<dynamic> getRoute(RouteSettings settings){
    switch(settings.name) {
      case Routes.cartRoute:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case Routes.mainRoute:
        return MaterialPageRoute(builder: (_) => const MainLayout());
      case Routes.cartRoute:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case Routes.productsScreenRoute:
        return MaterialPageRoute(builder: (_) => const ProductsScreen());
      case Routes.productDetails:
        return MaterialPageRoute(builder: (_) => const ProductDetails());
      case Routes.splashScreenRoute:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case Routes.signInRoute:
        return MaterialPageRoute(builder: (_) => const SignInScreen());
      case Routes.signUpRoute:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());
      default:
        return unDefinedRoute();
      }
    }

    static Route<dynamic> unDefinedRoute(){
      return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(
              title: const Text('No Route Found'),
            ),
            body: const Center(child: Text('No Route Found'),),
          )
      );
    }
  }