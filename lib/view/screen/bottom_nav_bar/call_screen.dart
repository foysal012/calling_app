import 'package:flutter/material.dart';

class CallScreen extends StatefulWidget {
  const CallScreen({super.key});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calls'),
        centerTitle: false,
        actions: [
          Icon(Icons.search),

          Icon(Icons.menu)
        ],
      ),
      body: Container(
        padding: EdgeInsets.all(10.0),
        child: Column(
            children: [
              ListView.builder(
                shrinkWrap: true,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: ListTile(
                      leading: Image.asset('assets/icons/app_icon.png'),
                      title: Text('+8809666456000',
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.black,
                            fontWeight: FontWeight.w500
                        ),
                      ),
                      subtitle: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.call_made_rounded),
                          Text('Calling-Out ',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black38,
                                  fontWeight: FontWeight.bold
                              )
                          ),

                          Text('23/07/26, ',
                              style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black38,
                                  fontWeight: FontWeight.w500
                              )
                          ),

                          Text('15:41',
                              style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black38,
                                  fontWeight: FontWeight.w500
                              )
                          )
                        ],
                      ),
                      trailing: Icon(Icons.call, color: Colors.indigo),
                    ),
                  );
                },
              )
            ]
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {

        },
        backgroundColor: Colors.indigo,
        child: Icon(Icons.dialpad_sharp, color: Colors.white),
      ),
    );
  }
}
