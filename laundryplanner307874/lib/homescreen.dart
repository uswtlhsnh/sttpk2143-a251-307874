import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //allow to validate all the textfield inside it at once
  final _formKey = GlobalKey<FormState>();
  //Read the text user type in the textfields
  TextEditingController numclothController = TextEditingController();
  TextEditingController capacityController = TextEditingController();
  //store user selection and results calculations
  String washcycle = 'Normal';
  double numloads = 0.0;
  double tottime = 0.0;
  double totwater = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //the blue bar at the top of screen
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 54, 136, 244),
        title: const Text(
          'Laundry Loader',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 246, 246, 246),
          ),
        ),
        centerTitle: true,
      ),

      backgroundColor: const Color.fromARGB(255, 188, 213, 246),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(16.0),
            margin: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              color: const Color.fromARGB(255, 253, 254, 254),
              borderRadius: BorderRadius.circular(10),
            ),
            height: 400,
            width: 500,

            //the form widget wrap all the input fields and connect it to _formKey
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  //Row for number of clothes
                  Row(
                    children: [
                      SizedBox(width: 90, child: Text('Number of clothes')),
                      SizedBox(
                        width: 200,
                        child: TextFormField(
                          controller: numclothController,
                          //validator for num of clothes
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'This field must not be empty!';
                            }
                            return null;
                          },
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'pcs..',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Text('20, 60, etc..'),
                    ],
                  ),
                  SizedBox(height: 5),

                  //Row 2 for the wash cycle dropdown
                  Row(
                    children: [
                      SizedBox(width: 90, child: Text('Wash cycle type')),
                      DropdownButton<String>(
                        value: washcycle,
                        //list of items to show in dropdown
                        items: <String>['Normal', 'Heavy', 'Quick'].map((
                          String value,
                        ) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          washcycle = newValue!;
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 5),

                  //Row 3 for the machine capacity
                  Row(
                    children: [
                      SizedBox(width: 90, child: Text('Machine capacity')),
                      SizedBox(
                        width: 200,
                        child: TextFormField(
                          controller: capacityController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'This field must not be empty!';
                            }
                            return null;
                          },
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'weight..',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Text('kg'),
                    ],
                  ),
                  SizedBox(height: 5),

                  //Row 4 for buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      //Calculate button
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            calculateLoad();
                          }
                        },
                        child: const Text('Calculate'),
                      ),
                      SizedBox(width: 20), //spacing between buttons
                      //Reset button
                      ElevatedButton(
                        onPressed: (resetFields),
                        child: Text('Reset'),
                      ),
                    ],
                  ),
                  SizedBox(height: 20), //vertical spacing
                  //Result sections
                  //Display the calculated state variables
                  Text(
                    'Your number of loads is: ${numloads.toStringAsFixed(2)} loads',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 20),
                  Text(
                    'Your total time used is: ${tottime.toStringAsFixed(0)} /min',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Your total water used is: ${totwater.toStringAsFixed(1)} /L',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  //Logic Functions section
  //Perform all calculations
  void calculateLoad() {
    //get text from textfields and convert into integers
    int clothes = int.parse(numclothController.text);
    int capacity = int.parse(capacityController.text);
    if (capacity <= 0) capacity = 1;
    double timeload = 0.0;
    double waterload = 0.0;

    //use washcycle state variable to decide the values
    if (washcycle == 'Quick') {
      timeload = 30;
      waterload = 10;
    } else if (washcycle == 'Normal') {
      timeload = 37;
      waterload = 15;
    } else {
      //this catch the heavy cycle
      timeload = 45;
      waterload = 20;
    }

    //calculate number of loads
    numloads = (clothes / capacity).ceilToDouble();

    //calculate totals time and water used
    tottime = numloads * timeload;
    totwater = numloads * waterload;

    setState(() {});
  }

  //perform reset functions where it resets everything
  //to its default state
  void resetFields() {
    //clear the text input fields
    numclothController.clear();
    capacityController.clear();
    //Reset all state variable to their starting values
    washcycle = 'Normal';
    numloads = 0.0;
    tottime = 0.0;
    totwater = 0.0;

    setState(() {});
  }
}
