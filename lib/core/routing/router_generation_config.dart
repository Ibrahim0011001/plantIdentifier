
import 'package:go_router/go_router.dart';
import 'package:plantidentifier/core/routing/app_routing.dart';
import 'package:plantidentifier/features/auth/presentaion/screen/login_screen.dart';
import 'package:plantidentifier/features/auth/presentaion/screen/signup_screen.dart';
import 'package:plantidentifier/features/home/presntaion/screens/HomeScreen.dart';
import 'package:plantidentifier/splach_screen.dart';


class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.splachscreen,
    routes: [
      GoRoute(
        name: AppRoutes.homescreen,
        path: AppRoutes.homescreen,
        builder: (context, state) =>  HomeScreen(),
      ),
     
 GoRoute(
        name: AppRoutes.splachscreen,
        path: AppRoutes.splachscreen,
        builder: (context, state) => SplashScreen()
      ),
      GoRoute(
        name: AppRoutes.loginesceen,
        path: AppRoutes.loginesceen,
        builder: (context, state) => LoginScreen()
      ),
       GoRoute(
        name: AppRoutes.signupscreen,
        path: AppRoutes.signupscreen,
        builder: (context, state) => SignUpScreen()
      ),
    
    ],
  );
}
