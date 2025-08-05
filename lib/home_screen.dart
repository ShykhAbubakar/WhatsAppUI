import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  static const String id = 'homescreen';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('WhatsApp', style: TextStyle(color: Colors.white),),
            backgroundColor: Colors.teal,
            bottom: const TabBar(
                tabs: [
                  Tab(
                    child: Icon(Icons.camera_alt, color: Colors.white,),
                  ),
                  Tab(
                    child: Text('Chats', style: TextStyle(color: Colors.white),),
                  ),
                  Tab(
                    child: Text('Status', style: TextStyle(color: Colors.white),),
                  ),
                  Tab(
                    child: Text('Calls', style: TextStyle(color: Colors.white),),
                  ),
                ]
            ),
            actions: [
              const Icon(Icons.search, color: Colors.white,),
              const SizedBox(width: 10),
              const SizedBox(width: 10),
              PopupMenuButton(
                icon: const Icon(Icons.more_vert, color: Colors.white,),
                  itemBuilder: (context)=>[
                    const PopupMenuItem(
                      value: 1,
                      child: Text('Groups')
                    ),
                    const PopupMenuItem(
                      value: 2,
                        child: Text('Settings')
                    ),
                    const PopupMenuItem(
                      value: 3,
                        child: Text('Logout')
                    ),
              ]),

            ],
          ),
          body:  TabBarView(
            children: [
              const Text('Camera'),
             ListView.builder(
               itemCount: 1000,
                 itemBuilder: (context, index){
                   return index%2==0?const ListTile(
                     leading: CircleAvatar(
                     backgroundImage: NetworkImage('https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg'),
                     ),
                     title: Text('Jasmine'),
                     subtitle: Text('Where is my phone?'),
                     trailing: Text('3:44 PM'),
                   ): const ListTile(
                     leading: CircleAvatar(
                       backgroundImage: NetworkImage('https://images.pexels.com/photos/1987301/pexels-photo-1987301.jpeg'),
                     ),
                     title: Text('Angela'),
                     subtitle: Text('I am at Gym'),
                     trailing: Text('5:44 PM'),
                   );
                 }
             ),
              ListView.builder(
                  itemCount: 1000,
                  itemBuilder: (context, index){
                    return index%2==0?ListTile(
                      leading: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.green,
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.green,
                              blurRadius: 15,
                            )
                          ]
                        ),
                        child: const CircleAvatar(
                          backgroundImage: NetworkImage('https://images.pexels.com/photos/2704978/pexels-photo-2704978.jpeg'),
                        ),
                      ),
                      title: const Text('Maria Olivia'),
                      subtitle: const Text('Just Now'),
                    ): ListTile(
                      leading: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.green,
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.green,
                                blurRadius: 15,
                              )
                            ]
                        ),
                        child: const CircleAvatar(
                          backgroundImage: NetworkImage('https://images.pexels.com/photos/678783/pexels-photo-678783.jpeg'),
                        ),
                      ),
                      title: const Text('Emily'),
                      subtitle: const Text('3 min ago'),
                    );
                  }
              ),
              ListView.builder(
                  itemCount: 1000,
                  itemBuilder: (context, index){
                    return  index%2==0?const ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage('https://images.pexels.com/photos/810775/pexels-photo-810775.jpeg'),
                      ),
                      title: Text('Joe Smith'),
                      subtitle: Text('Missed call'),
                      trailing: Icon(Icons.phone),
                    ): const ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage('https://images.pexels.com/photos/1040881/pexels-photo-1040881.jpeg'),
                      ),
                      title: Text('Cris Moris'),
                      subtitle: Text('Video call'),
                      trailing: Icon(Icons.phone),
                    );
                  }
              ),
            ],
          ),
        ));

  }
}
