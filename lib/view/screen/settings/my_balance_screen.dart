import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class MyBalanceScreen extends StatefulWidget {
  const MyBalanceScreen({super.key});

  @override
  State<MyBalanceScreen> createState() => _MyBalanceScreenState();
}

class _MyBalanceScreenState extends State<MyBalanceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Balance'),
        centerTitle: false,
      ),

      body: Container(
        padding: EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('My Balance'),

                    Text('75.00')
                  ],
                ),
                Gap(10.0),

                MaterialButton(
                  onPressed: () {

                  },
                  color: Colors.teal,
                  child: Text('Add Balance'),
                ),
                Gap(10.0),
                
                Text('Calling app to calling app free, but you may add credit to call mobiles and landlines at attactive rates using calling-out services'),
                Gap(20.0),

                TextButton(
                    onPressed: () {

                    },
                    child: Text('Packages')
                ),
                Gap(20.0),

                TextButton(
                    onPressed: () {

                    },
                    child: Text('Call Rates'),
                ),
                Gap(20.0),

                TextButton(
                    onPressed: () {

                    },
                    child: Text('SMS Rates'),
                ),
                Gap(20.0),


              ]
          ),
        ),
      ),
    );
  }
}