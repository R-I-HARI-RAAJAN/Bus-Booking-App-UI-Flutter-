import 'package:flutter/material.dart';

void main() {
  runApp(BusApp());
}

class BusApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: BusHomePage());
  }
}

class BusHomePage extends StatefulWidget {
  @override
  _BusHomePageState createState() => _BusHomePageState();
}

class _BusHomePageState extends State<BusHomePage> {
  final fromController = TextEditingController();
  final toController = TextEditingController();

  List buses = [
    {"name": "TNSTC", "time": "10:00 AM", "price": "₹500"},
    {"name": "SETC", "time": "02:00 PM", "price": "₹650"},
    {"name": "KPN Travels", "time": "08:00 PM", "price": "₹900"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// Gradient Background
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.indigo],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Column(
            children: [
              /// Title
              Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "Bus Booking",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              /// White Container
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),

                  child: Column(
                    children: [
                      /// From
                      _field("From", fromController),
                      SizedBox(height: 10),

                      /// To
                      _field("To", toController),
                      SizedBox(height: 10),

                      /// Date
                      TextField(
                        decoration: InputDecoration(
                          hintText: "Select Date",
                          prefixIcon: Icon(Icons.calendar_today),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),

                      SizedBox(height: 10),

                      /// Search Button
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          backgroundColor: Colors.blue,
                        ),
                        onPressed: () {},
                        child: Text("Search Buses"),
                      ),

                      SizedBox(height: 10),
                      Divider(),

                      /// Bus List
                      Expanded(
                        child: ListView.builder(
                          itemCount: buses.length,
                          itemBuilder: (context, index) {
                            return Container(
                              margin: EdgeInsets.symmetric(vertical: 8),
                              padding: EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.shade300,
                                    blurRadius: 5,
                                    offset: Offset(2, 2),
                                  ),
                                ],
                              ),

                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        buses[index]["name"],
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text("Time: ${buses[index]["time"]}"),
                                      Text(
                                        buses[index]["price"],
                                        style: TextStyle(color: Colors.green),
                                      ),
                                    ],
                                  ),

                                  ElevatedButton(
                                    onPressed: () {},
                                    child: Text("Book"),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Stylish Field
  Widget _field(String hint, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
