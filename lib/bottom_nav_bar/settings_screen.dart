import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
        centerTitle: false,
      ),
      body: Container(
        padding: EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  leading: Image.asset('assets/icons/app_icon.png'),
                  title: Text('Md. Foysal Joarder',
                    style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.w500
                    ),
                  ),
                  subtitle: Text('+8809658279955',
                    style: TextStyle(
                        fontSize: 14,
                        color: Colors.black38,
                        fontWeight: FontWeight.w500
                    ),
                  ),
                ),
          
                SettingsWidget(
                  iconData: Icons.person,
                  title: 'Help',
                ),
                Gap(5.0),
          
                SettingsWidget(
                  iconData: Icons.money,
                  title: 'My Balance',
                ),
                Gap(5.0),
          
                SettingsWidget(
                  iconData: Icons.image_search_sharp,
                  title: 'Paid Calls and credit History',
                ),
                Gap(5.0),
          
                SettingsWidget(
                  iconData: Icons.message_sharp,
                  title: 'Personal message',
                ),
                Gap(5.0),
          
                SettingsWidget(
                  iconData: Icons.settings_input_antenna,
                  title: 'Extended Services',
                ),
                Gap(5.0),
          
                SettingsWidget(
                  iconData: Icons.sticky_note_2,
                  title: 'Stickers',
                ),
                Gap(5.0),
          
                SettingsWidget(
                  iconData: Icons.person_add_outlined,
                  title: 'Invite Friends',
                ),
                Gap(5.0),
          
                SettingsWidget(
                  iconData: Icons.now_widgets,
                  title: 'NID',
                ),
                Gap(5.0),
          
                SettingsWidget(
                  iconData: Icons.notification_important,
                  title: 'Notifications',
                ),
                Gap(5.0),
          
                SettingsWidget(
                  iconData: Icons.chat_bubble,
                  title: 'Chats settings',
                ),
                Gap(5.0),
          
                SettingsWidget(
                  iconData: Icons.data_saver_on,
                  title: 'Data Storage Settings',
                ),
                Gap(5.0),
          
                SettingsWidget(
                  iconData: Icons.text_fields,
                  title: 'Text Size',
                ),
                Gap(5.0),
          
                SettingsWidget(
                  iconData: Icons.data_exploration,
                  title: 'Low Data Usage',
                ),
                Gap(5.0),

                SettingsWidget(
                  iconData: Icons.lock,
                  title: 'Privacy',
                ),
                Gap(5.0),

                SettingsWidget(
                  iconData: Icons.webhook,
                  title: 'Brilliant Language',
                ),
                Gap(5.0),

                SettingsWidget(
                  iconData: Icons.help,
                  title: 'Why Brilliant Connect?',
                ),
                Gap(5.0),

                SettingsWidget(
                  iconData: Icons.privacy_tip_outlined,
                  title: 'Privacy Policy',
                ),
                Gap(5.0),

                SettingsWidget(
                  iconData: Icons.app_blocking,
                  title: 'Appearance',
                ),
                Gap(5.0),

                SettingsWidget(
                  iconData: Icons.verified_sharp,
                  title: 'Version 3.6.4',
                ),
                Gap(5.0),
              ]
          ),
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

class SettingsWidget extends StatelessWidget {
  const SettingsWidget({
    super.key,
    required this.iconData,
    required this.title
  });

  final IconData iconData;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(iconData, size: 40.0),
        Gap(20.0),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
              style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.w500
              )
            ),
            Gap(10.0),

            Divider(
              height: 5.0,
              color: Colors.red,
              endIndent: 10.0,
              indent: 10.0,
              thickness: 5.0,
            )
          ],
        )
      ],
    );
  }
}
