import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Water Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFF0F8FF),
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF168AAD)),
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int goal = 2400;
  int total = 0;

  List<int> amounts = [];
  List<String> times = [];

  TextEditingController mlController = TextEditingController();
  TextEditingController goalController = TextEditingController();

  String message = '';

  String getTime() {
    DateTime now = DateTime.now();
    String minute = now.minute.toString().padLeft(2, '0');
    return '${now.hour}:$minute';
  }

  void addWater(int ml) {
    setState(() {
      total = total + ml;
      amounts.add(ml);
      times.add(getTime());
      message = '';
    });
  }

  void addCustom() {
    int? ml = int.tryParse(mlController.text);

    if (ml == null || ml <= 0) {
      setState(() {
        message = 'Please enter a valid amount!';
      });
    } else {
      addWater(ml);
      mlController.clear();
    }
  }

  void changeGoal() {
    int? newGoal = int.tryParse(goalController.text);

    if (newGoal == null || newGoal <= 0) {
      setState(() {
        message = 'Please enter a valid goal!';
      });
    } else {
      setState(() {
        goal = newGoal;
        message = '';
      });
      goalController.clear();
    }
  }

  void removeWater(int index) {
    setState(() {
      total = total - amounts[index];
      amounts.removeAt(index);
      times.removeAt(index);
    });
  }

  @override
  void dispose() {
    mlController.dispose();
    goalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double progress = (total / goal).clamp(0.0, 1.0);
    int percent = (total / goal * 100).round();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF168AAD),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Water Tracker 💧',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome
            Text(
              'Stay Hydrated!',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: Color(0xFF123B5D),
              ),
            ),

            SizedBox(height: 5),

            Text(
              'Keep drinking water and stay healthy.',
              style: TextStyle(fontSize: 15, color: Colors.blueGrey),
            ),

            SizedBox(height: 22),

            // Goal Card
            Container(
              padding: EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.08),
                    blurRadius: 12,
                    offset: Offset(0, 5),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Daily Water Goal',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF123B5D),
                    ),
                  ),

                  SizedBox(height: 15),

                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: goalController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'Enter new goal (ml)',
                            filled: true,
                            fillColor: Color(0xFFF0F8FF),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: 10),

                      ElevatedButton(
                        onPressed: changeGoal,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF168AAD),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 17,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text('Set'),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 22),

            // Progress Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF168AAD), Color(0xFF52B6D9)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF168AAD).withOpacity(0.25),
                    blurRadius: 15,
                    offset: Offset(0, 7),
                  ),
                ],
              ),

              child: Column(
                children: [
                  Text(
                    'Your Daily Progress',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 22),

                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 190,
                        height: 190,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 13,
                          backgroundColor: Colors.white24,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                          strokeCap: StrokeCap.round,
                        ),
                      ),

                      Column(
                        children: [
                          Icon(Icons.water_drop, color: Colors.white, size: 35),

                          SizedBox(height: 5),

                          Text(
                            '$total',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),

                          Text(
                            'of $goal ml',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 15,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            '$percent%',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 19,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  Text(
                    total >= goal
                        ? '🎉 Congratulations! Goal completed!'
                        : 'Keep going! You can do it 💪',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 22),

            // Add Water
            Text(
              'Add Water',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF123B5D),
              ),
            ),

            SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  addWater(150);
                },
                icon: Icon(Icons.water_drop),
                label: Text(
                  'Add a Glass (150 ml)',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF168AAD),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: mlController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'Enter amount in ml',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 10),

                ElevatedButton(
                  onPressed: addCustom,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF52B6D9),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 22, vertical: 17),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text('Add'),
                ),
              ],
            ),

            SizedBox(height: 8),

            Text(
              message,
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
            ),

            SizedBox(height: 20),

            // History
            Text(
              'Today\'s History 📋',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF123B5D),
              ),
            ),

            SizedBox(height: 12),

            if (amounts.isEmpty)
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.water_drop_outlined,
                      size: 40,
                      color: Colors.blueGrey,
                    ),

                    SizedBox(height: 8),

                    Text(
                      'No water added yet!',
                      style: TextStyle(color: Colors.blueGrey, fontSize: 15),
                    ),
                  ],
                ),
              ),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: amounts.length,

              itemBuilder: (context, index) {
                int i = amounts.length - 1 - index;

                return Card(
                  color: Colors.white,
                  elevation: 2,
                  margin: EdgeInsets.only(bottom: 10),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: ListTile(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 5,
                    ),

                    leading: CircleAvatar(
                      backgroundColor: Color(0xFFE0F4FA),
                      child: Icon(Icons.water_drop, color: Color(0xFF168AAD)),
                    ),

                    title: Text(
                      '${amounts[i]} ml',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF123B5D),
                        fontSize: 17,
                      ),
                    ),

                    subtitle: Text(
                      'Drank at ${times[i]}',
                      style: TextStyle(color: Colors.blueGrey),
                    ),

                    trailing: IconButton(
                      icon: Icon(Icons.delete_outline, color: Colors.redAccent),
                      onPressed: () {
                        removeWater(i);
                      },
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
