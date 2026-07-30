import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../bottom_nav_bar/bottom_nav_bar_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  String? appName;
  String? packageName;
  String? version;
  String? buildNumber;

  Future<void> getAppVersion() async{
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    appName = packageInfo.appName;
    packageName = packageInfo.packageName;
    version = packageInfo.version;
    buildNumber = packageInfo.buildNumber;
    setState(() {});
  }

  Future<void> isLogin() async{
    await Future.delayed(Duration(seconds: 3));
    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => BottomNavBarScreen()), (route) => false);
  }

  @override
  void initState() {
    super.initState();
    getAppVersion();
    isLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.sizeOf(context).height,
        width: MediaQuery.sizeOf(context).width,
        decoration: BoxDecoration(
          color: Colors.blueGrey
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),

            CircleAvatar(
              minRadius: 100.0,
              backgroundImage: AssetImage('assets/icons/app_icon.png')
            ),
            Gap(10.0),

            Text('Calling App', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            Spacer(),

            SpinKitThreeInOut(
              itemBuilder: (BuildContext context, int index) {
                return DecoratedBox(
                  decoration: BoxDecoration(
                    color: index.isEven ? Colors.red : Colors.green,
                    shape: BoxShape.circle
                  ),
                );
              },
            ),
            Gap(20.0),

            Text('Version: ${version ?? '1.0.0'}', style: TextStyle(color: Colors.white, fontSize: 18)),
            Gap(10.0),

            Text('Design & Developed by', style: TextStyle(color: Colors.white, fontSize: 15)),
            Gap(5.0),

            Text('Md. Foysal Joarder', style: TextStyle(color: Colors.white, fontSize: 18)),
            Gap(50.0)
          ],
        ),
      ),
    );
  }
}
