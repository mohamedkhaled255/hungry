// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:hungry/Core/constants/app_colors.dart';
// import 'package:hungry/features/auth/views/profile_view.dart';
// import 'package:hungry/features/cart/views/cart_view.dart';
// import 'package:hungry/features/home/views/home_view.dart';
// import 'package:hungry/features/orderHistory/views/order_history_view.dart';
//
// class Root extends StatefulWidget {
//   const Root({super.key});
//
//   @override
//   State<Root> createState() => _RootState();
// }
//
// class _RootState extends State<Root> {
//   late PageController controller;
//   late List<Widget> screens;
//   int currentScreen = 0;
//   @override
//   void initState() {
//     // TODO: implement initState
//     screens = [HomeView(), CartView(), OrderHistoryView(), ProfileView()];
//     controller = PageController(initialPage: currentScreen);
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: false,
//       child: Scaffold(
//         body: IndexedStack(
//          index: currentScreen,
//           children: screens,
//         ),
//
//         bottomNavigationBar: Container(
//           padding: EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             color: AppColors.primaryColor,
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: BottomNavigationBar(
//             backgroundColor: Colors.transparent,
//             elevation: 0,
//             type: BottomNavigationBarType.fixed,
//             currentIndex: currentScreen,
//             selectedItemColor: Colors.white,
//             unselectedItemColor: Colors.grey.shade700,
//             onTap: (index) => setState(() {
//               currentScreen = index;
//               controller.jumpToPage(currentScreen);
//             }),
//             items: [
//               BottomNavigationBarItem(
//                 icon: Icon(CupertinoIcons.home),
//                 label: 'Home',
//               ),
//               BottomNavigationBarItem(
//                 icon: Icon(CupertinoIcons.cart),
//                 label: 'Cart',
//               ),
//               BottomNavigationBarItem(
//                 icon: Icon(Icons.local_restaurant_sharp),
//                 label: 'Order History',
//               ),
//               BottomNavigationBarItem(
//                 icon: Icon(CupertinoIcons.profile_circled),
//                 label: 'Profile',
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
//


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hungry/Core/constants/app_colors.dart';
import 'package:hungry/features/auth/views/profile_view.dart';
import 'package:hungry/features/cart/views/cart_view.dart';
import 'package:hungry/features/home/views/home_view.dart';
import 'package:hungry/features/orderHistory/views/order_history_view.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  int currentScreen = 0;

  late final List<Widget> screens = const [
    HomeView(),
    CartView(),
    OrderHistoryView(),
    ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: IndexedStack(
          index: currentScreen,
          children: screens,
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(top:10 ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: BottomNavigationBar(
              backgroundColor: AppColors.primaryColor,
              elevation: 0,
              type: BottomNavigationBarType.fixed,
              currentIndex: currentScreen,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.grey.shade400,
              onTap: (index) {
                setState(() {
                  currentScreen = index;
                });
              },
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.home),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.cart),
                  label: 'Cart',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.local_restaurant_sharp),
                  label: 'Order History',
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.profile_circled),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
