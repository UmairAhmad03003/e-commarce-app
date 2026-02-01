
import 'package:e_com_project/screens/buttom_bar/buttom_bar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'api_app/api_home_screen.dart';
import 'chat_app/chatapp_home_screen.dart';
import 'chat_app/chatapp_login_Screen.dart';
import 'chat_app/contect_list_screen.dart';
import 'chat_app/user_chat_inbox_screen.dart';
import 'e_com_admin_app/add_product_screen/e_Com_Admin_add_product_screen.dart';
import 'firebase_options.dart';
import 'my_api/post_api_method_home_Screen.dart';
import 'new_chatapp/contacts_list_screen.dart';
import 'new_chatapp/inbox_screen.dart';
import 'new_chatapp/recent_chatlist_screen.dart';
import 'new_chatapp/signIn_chat_screen.dart';
import 'new_chatapp/signup_chat_screen.dart';


void main() async {
  await WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: false),
        home: PostApiMethodHomeScreen(),
      ),
    );
  }
}
