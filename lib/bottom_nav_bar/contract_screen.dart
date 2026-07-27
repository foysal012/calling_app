import 'package:flutter/material.dart';

class ContractScreen extends StatefulWidget {
  const ContractScreen({super.key});

  @override
  State<ContractScreen> createState() => _ContractScreenState();
}

class _ContractScreenState extends State<ContractScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contracts'),
        centerTitle: false,
        actions: [
          Icon(Icons.sort),

          Icon(Icons.search),

          Icon(Icons.menu)
        ],
      ),
      body: Container(
        padding: EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              ListTile(
                leading: Image.asset('assets/icons/app_icon.png'),
                title: Text('Invite Friends',
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.w500
                  ),
                ),
              ),

              ListTile(
                leading: Image.asset('assets/icons/app_icon.png'),
                title: Text('Create Group',
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.w500
                  ),
                ),
              ),

              Text('Favourites'),

              ListTile(
                leading: Image.asset('assets/icons/app_icon.png'),
                title: Text('Add to Favourites',
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.w500
                  ),
                ),
              ),

              Text('Calling Contracts'),

              ListView.builder(
                shrinkWrap: true,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: ListTile(
                      leading: Image.asset('assets/icons/app_icon.png'),
                      title: Text('Mr. X',
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.black,
                            fontWeight: FontWeight.w500
                        ),
                      ),
                      subtitle: Row(
                        children: [
                          Text('Last Visit yesterday at 22:43',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black38,
                                  fontWeight: FontWeight.bold
                              )
                          )
                        ],
                      ),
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
        child: Icon(Icons.person_add_alt, color: Colors.white),
      ),
    );
  }
}
