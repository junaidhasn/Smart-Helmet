import 'package:flutter/material.dart';

class ThreeSwitches extends StatefulWidget {
  const ThreeSwitches({Key? key}) : super(key: key);

  @override
  _ThreeSwitchesState createState() => _ThreeSwitchesState();
}

class _ThreeSwitchesState extends State<ThreeSwitches> {
  bool switch1Value = false;
  bool switch2Value = false;
  bool switch3Value = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xffFDF4F5),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/12.gif"),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            children: [
              SizedBox(
                height: 50,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'Smart Helmet',
                    style: TextStyle(
                      fontSize: 60,
                      color: Colors.red,
                      fontFamily: 'B',
                    ),
                  ),
                ],
              ),
              SwitchListTile(
                title: const Text('Bluetooth ON/OFF'),
                value: switch1Value,
                onChanged: (bool newValue) {
                  setState(() {
                    switch1Value = newValue;
                  });
                },
                secondary: const Icon(Icons.bluetooth),
              ),
              SwitchListTile(
                title: const Text('Location ON/OFF'),
                value: switch2Value,
                onChanged: (bool newValue) {
                  setState(() {
                    switch2Value = newValue;
                  });
                },
                secondary: const Icon(Icons.location_on),
              ),
              SwitchListTile(
                title: const Text('Helment ON/OFF'),
                value: switch3Value,
                onChanged: (bool newValue) {
                  setState(() {
                    switch3Value = newValue;
                  });
                },
                secondary: const Icon(Icons.bike_scooter),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
