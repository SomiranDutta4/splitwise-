import 'package:flutter/material.dart';
import 'package:splitwise_pro/analytics/Analytics.dart';
import 'package:splitwise_pro/auth/Login.dart';
import 'package:splitwise_pro/details/detailsTransac.dart';
import 'package:splitwise_pro/details/detailsGroup.dart';
import 'package:splitwise_pro/footer.dart';
import 'package:splitwise_pro/friends/Friends.dart';
import 'package:splitwise_pro/home/Home.dart';
import 'package:splitwise_pro/profile/Profile.dart';
import 'package:splitwise_pro/theme/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MainPage();
    //   home: MainPage(),
    //   theme: AppTheme.lightMode,
    //   darkTheme: AppTheme.darkMode,
    //   themeMode: ThemeMode.system,
    // );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  Map? user;
  int pageIndex = 0;
  Map? transaction;
  Map? group;

  void setUser(inpt) {
    setState(() {
      user = inpt;
    });
  }

  // List of pages
  List<Widget> get pages => [
    Center(child: HomePage(userData: user)),
    Center(child: FriendsPage(user: user)),
    Center(child: Analytics(user: user)),
    Center(child: Profile()),
  ];
  Widget getMain() {
    return Scaffold(
      body: pages[pageIndex],
      bottomNavigationBar: FooterWidget(
        currentIndex: pageIndex,
        onTap: onFooterTapped,
      ),
    );
  }

  // Change page when footer button is tapped
  void onFooterTapped(int index) {
    setState(() {
      pageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Splitwise Pro',
      theme: AppTheme.lightMode,
      darkTheme: AppTheme.darkMode,
      themeMode: ThemeMode.system,
      initialRoute: '/login',
      routes: {
        '/login': (context) => Login(setUser: setUser, user: user),
        '/': (context) => getMain(),
        '/details': (context) => DetailsTransaction(transaction: transaction,userData:user),
        // '/group': (context) => DetailsGroup(group: group),
      },
    );
    // if(user==null){
    //   return Login(setUser: setUser,user: user);
    // }
    // return
  }
}
