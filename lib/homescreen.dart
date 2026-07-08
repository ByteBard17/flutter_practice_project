import 'package:flutter/material.dart';

enum Weighttypes { kg, pound }

enum Heighttypes {m, cm, feetinch }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController weightcontrollerkg = TextEditingController();
  TextEditingController weightcontrollerpound = TextEditingController();
  TextEditingController heightcontrollerm = TextEditingController();
  TextEditingController heightcontrollercm = TextEditingController();
  TextEditingController heightcontrollerfeet = TextEditingController();
  TextEditingController heightcontrollerinch =TextEditingController();

  double? result;
  String? ans;
  String? comment;

  Weighttypes selectedweighttype = Weighttypes.kg;
  Heighttypes selectedheighttype = Heighttypes.cm;

  double? poundtokg() {
    double? value = double.tryParse(weightcontrollerpound.text.trim());
    if (value == null || value < 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Invalid inpur')));
      return null;
    }
    return value * 0.4535;
  }

  double? cmtom(){
    double? cmvalue = double.tryParse(heightcontrollercm.text.trim());
    if(cmvalue==null||cmvalue<=0){
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Invalid inpur')));
      return null;
    }
    return cmvalue/100;
  
  }

  double? feetinchtom() {
    double? feetvalue = double.tryParse(heightcontrollerfeet.text.trim());
    double? inchvalue = double.tryParse(heightcontrollerinch.text.trim());
    if (feetvalue == null || feetvalue <= 0 || inchvalue==null || inchvalue<0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Invalid inpur')));
      return null;
    }
    final totalfeet=feetvalue+inchvalue/12;
    return totalfeet*.3048;
  }

  void calculate() {

    final weight= selectedweighttype==Weighttypes.kg? double.tryParse(weightcontrollerkg.text.trim()): poundtokg();
    final height;
    if(selectedheighttype==Heighttypes.m){
       height=double.tryParse(heightcontrollerm.text.trim());
    }
    else{
     height=selectedheighttype==Heighttypes.cm? cmtom(): feetinchtom();
    }
    if(height==null ||weight==null)return ;
    result=weight/(height*height);
    
   if (result! < 18.5) comment= "Underweight";
   else if (result! < 25) comment= "Normal";
   else if (result! < 30) comment= "Overweight";
    else comment= "Obese";
      //categoryColor("$comment");

    setState(() {
      ans=result!.toStringAsFixed(2);
    });
  }
  
Color categoryColor(String category){
  switch(category){
    case "Underweight":
        return Colors.blue;
    case "Normal":
        return Colors.green;
      case "Overweight":
        return Colors.orange;
    default : 
        return Colors.grey;
  }
}

  @override
  void dispose() {
    // TODO: implement dispose
    weightcontrollerkg.dispose();
    weightcontrollerpound.dispose();
    heightcontrollercm.dispose();
    heightcontrollerm.dispose();
    heightcontrollerfeet.dispose();
    heightcontrollerinch.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bmi Calculator'),
        centerTitle: true,
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              'Weight Unit',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(height: 10),

            SegmentedButton<Weighttypes>(
              segments: [
                const ButtonSegment<Weighttypes>(
                  value: Weighttypes.kg,
                  label: Text('KG'),
                ),
                const ButtonSegment<Weighttypes>(
                  value: Weighttypes.pound,
                  label: Text('Pound'),
                ),
              ],
              selected: {selectedweighttype},
              onSelectionChanged: (value) => setState(() {
                selectedweighttype = value.first;
              }),
            ),

            SizedBox(height: 10),

            TextField(
              controller: selectedweighttype == Weighttypes.kg
                  ? weightcontrollerkg
                  : weightcontrollerpound,
              decoration: InputDecoration(
                label: Text(
                  selectedweighttype == Weighttypes.kg
                      ? 'Weight (kg)'
                      : 'Weight (Pound)',
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

            SizedBox(height: 10),

            Text(
              'Height Unit',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),

            SizedBox(height: 10),

            SegmentedButton<Heighttypes>(
              segments: [
                ButtonSegment(value: Heighttypes.m,label: Text('m')),
                ButtonSegment(value: Heighttypes.cm, label: Text('cm')),
                ButtonSegment(
                  value: Heighttypes.feetinch,
                  label: Text('feet/inch'),
                ),
              
              ],
              selected: {selectedheighttype},
              onSelectionChanged: (value) {
                setState(() {
                  selectedheighttype = value.first;
                });
              },
            ),

            SizedBox(height: 10),
            if(selectedheighttype==Heighttypes.m)...[
                TextField(
                controller: heightcontrollerm,
                decoration: InputDecoration(
                  label: Text('height (m)'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ]
           else if (selectedheighttype == Heighttypes.cm) ...[
              TextField(
                controller: heightcontrollercm,
                decoration: InputDecoration(
                  label: Text('height (cm)'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ] else ...[
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: heightcontrollerfeet,
                      decoration: InputDecoration(
                        label: Text('feet'),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),

                  Expanded(
                    child: TextField(
                      controller: heightcontrollerinch,
                      decoration: InputDecoration(
                        label: Text('inch'),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                calculate();
                heightcontrollercm.clear();
                heightcontrollerfeet.clear();
                heightcontrollerinch.clear();
                heightcontrollerm.clear();
                weightcontrollerkg.clear();
                weightcontrollerpound.clear();
              },
              child: Text('Submit'),
            ),

            SizedBox(height: 10),

            Center(child: Text("Result:$ans, Comment: $comment")),
            SizedBox(height: 10,),
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: categoryColor(comment??''),
                borderRadius: BorderRadius.circular(100)
              ),
            )
          ],
        ),
      ),
    );
  }
}
