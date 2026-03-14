import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home:Hom()));
}

class Hom extends StatefulWidget {
  State<StatefulWidget> createState() {
    return Home();
  }
}

class Home extends State<Hom> {
  TextEditingController titleController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  List<Map<String,String>> task = [];
void _showAdd() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add New Expense"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(labelText: "Title"),
              ),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: "Amount"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isEmpty ||
                    amountController.text.isEmpty) {return;}

                setState(() {
                  task.add({
                    "title": titleController.text,
                    "amount": amountController.text,
                  });
                });

                titleController.clear();
                amountController.clear();
                Navigator.pop(context);
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("To-Do App", style: TextStyle(color: Colors.black)),
          backgroundColor: Color.fromARGB(255, 78, 128, 169),
          centerTitle: false,
        ),
        body: Column(
          children: [
            Flexible(
              child: ListView.builder(
                itemCount: task.length,
                itemBuilder: ((context, index) {
                  return Container(
                    margin: EdgeInsets.all(10),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(color: Colors.grey, blurRadius: 10),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(child: Text(task[index]["title"]!)),
                        MaterialButton(
                          child: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              task.removeAt(index);
                            });
                          },
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
        onPressed: (){
          _showAdd();
        },
        backgroundColor: const Color.fromARGB(255, 78, 128, 169),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      );
  }
}
///////////////
import 'package:flutter/material.dart';


//algo,tcomplex,perform analysis, tc(2)
void main() {
  runApp(MaterialApp(home: MyLogin()));
}

class MyLogin extends StatefulWidget {
  State<StatefulWidget> createState() {
    return MyApp();
  }
}

class MyApp extends State<MyLogin> {
  bool passwordVisible = true;
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 300,
          height: 300,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            boxShadow: [BoxShadow(color: Colors.deepPurple, blurRadius: 15)],
            borderRadius: BorderRadius.circular(20),
            color: Colors.deepPurple[400],
          ),

          child: ListView(
            //               mainAxisSize: MainAxisSize.min,
            //               mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Text(
                  "Login",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.all(10),
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    label: Text(
                      "Enter email address",
                      style: TextStyle(color: Colors.white),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(width: 1, color: Colors.white),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(width: 2, color: Colors.white),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.all(10),
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  obscureText: passwordVisible,
                  decoration: InputDecoration(
                    label: Text(
                      "Enter password",
                      style: TextStyle(color: Colors.white),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(width: 1, color: Colors.white),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(width: 2, color: Colors.white),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        passwordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          passwordVisible = !passwordVisible;
                        });
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              MaterialButton(
                child: Text(
                  "Login",
                  style: TextStyle(color: Colors.deepPurple),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                height: 50,
                color: Colors.white,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomePg()),
                  );
                },
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  "Don't have an account?Create one/Signup",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePg extends StatefulWidget {
  State<StatefulWidget> createState() {
    return Dash1();
  }
}

class Dash1 extends State<HomePg> {
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
      ),
      drawer: AppDrawer(),
    );
  }
}

class AppDrawer extends StatelessWidget {
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.deepPurple),
            child: Text(
              'Finance Tracker',
              style: TextStyle(color: Colors.white),
            ),
          ),
          ListTile(
            leading: Icon(Icons.bar_chart),
            title: Text("Monthly overview"),
          ),
          ListTile(
            leading: Icon(Icons.paid),
            title: Text("Expense"),
            onTap: () { // close drawer first

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Expense()),
    );
  
},
          ),
          ListTile(leading: Icon(Icons.money), title: Text("Income")),
          ListTile(leading: Icon(Icons.track_changes), title: Text("Goals")),
          ListTile(leading: Icon(Icons.person), title: Text("Profile")),
          ListTile(leading: Icon(Icons.settings), title: Text("Settings")),
        ],
      ),
    );
  }
}

class Expense extends StatefulWidget {
  State<StatefulWidget> createState() {
    return Exp();
  }
}

class Exp extends State<Expense> {
  String labelmonth="";
  int selectmonth=DateTime.now().month;
  int _selectedChoiceIndex = 0; // The index of the selected chip
  final List<String> _options = [
    "Music",
    "Parking",
    "Plants",
    "Rent",
    "Food",
    "Movies",
    "Sports",
    "Clothing"
  ];
 Map<int,String> monthcal={1: "January",2: "February",3: "March",4: "April",5: "May",6: "June",7: "July",8: "August",9: "September",10: "October",11: "November",12: "December"};
  TextEditingController titleController = TextEditingController();
  TextEditingController tagController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController datecontrol = TextEditingController();
  List<Map<String, String>> task = [];
  List<Map<String, String>> task1 = [];
  void selectDate() async {
    DateTime? p = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (p != null) {
      setState(() {
        datecontrol.text = p.toString().split(" ")[0];
      });
    }
  }

  void _showAdd() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.deepPurple,
          title: Text("Add New Expense", style: TextStyle(color: Colors.white)),
          content: StatefulBuilder(
            builder: (context, setDialogState) {
              return SingleChildScrollView(
                child: Container(
                  color: Colors.deepPurple,
                  padding: EdgeInsets.all(10),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        style: TextStyle(color: Colors.white),
                        controller: amountController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          label: Text(
                            "Amount:",
                            style: TextStyle(color: Colors.white),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.white,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      TextField(
                        style: TextStyle(color: Colors.white),
                        controller: tagController,
                        decoration: InputDecoration(
                          label: Text(
                            "Tag:",
                            style: TextStyle(color: Colors.white),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.white,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.deepPurple[100],
                        ),
                        child: Wrap(
                          spacing: 8.0, // Horizontal space between chips
                          runSpacing:
                              4.0, // Vertical space between lines of chips
                          children: List.generate(_options.length, (index) {
                            return ChoiceChip(
                              label: Text(_options[index]),
                              selected: _selectedChoiceIndex == index,
                              selectedColor: Colors.deepPurpleAccent[100],
                              backgroundColor: Colors.deepPurple[100],
                              onSelected: (bool selected) {
                                setDialogState(() {
                                  _selectedChoiceIndex = index;
                                  tagController.text = _options[index];
                                });
                              },
                            );
                          }),
                        ),
                      ),
                      SizedBox(height: 10),
                      TextField(
                        style: TextStyle(color: Colors.white),
                        controller: titleController,
                        decoration: InputDecoration(
                          label: Text(
                            "Note:",
                            style: TextStyle(color: Colors.white),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.white,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      TextField(
                        style: TextStyle(color: Colors.white),
                        readOnly: true,
                        controller: datecontrol,
                        decoration: InputDecoration(
                          label: Text(
                            "Date:",
                            style: TextStyle(color: Colors.white),
                          ),
                          prefixIcon: Icon(
                            Icons.calendar_today,
                            color: Colors.white,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.white,
                              width: 2,
                            ),
                          ),
                        ),
                        onTap: () {
                          selectDate();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          actions: [
            TextButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple, // Background Color
                foregroundColor: Colors.white,
                elevation: 2,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel:", style: TextStyle(color: Colors.white)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple, // Background Color
                foregroundColor: Colors.white,
                elevation: 2,
              ),
              onPressed: () {
                if (titleController.text.isEmpty ||
                    amountController.text.isEmpty ||
                    datecontrol.text.isEmpty) {
                  return;
                }
                setState(() {
                  task.add({
                    "title": titleController.text,
                    "amount": amountController.text,
                    "date": datecontrol.text,
                  });
                });
                titleController.clear();
                amountController.clear();
                datecontrol.clear();
                Navigator.pop(context);
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }

 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Expenses", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        centerTitle: false,
      ),
        body:Column(
  children: [
    // Month selector row
    Row(
      children: [
        MaterialButton(
          child: Icon(Icons.arrow_left),
          onPressed: () {
            setState(() {
              selectmonth--;
              labelmonth=monthcal[selectmonth]!;
              task1 = task.where((t1) {
                return DateTime.parse(t1["date"]!).month == selectmonth;
              }).toList();
            });
          },
        ),
        Expanded(
          child: Center(
            child: Text(
              labelmonth,
              style: TextStyle(fontSize: 18),
            ),
          ),
        ),
        MaterialButton(
          child: Icon(Icons.arrow_right),
          onPressed: () {
            setState(() {
              selectmonth++;
              labelmonth=monthcal[selectmonth]!;
              task1 = task.where((t1) {
                return DateTime.parse(t1["date"]!).month == selectmonth;
              }).toList();
            });
          },
        ),
      ],
    ),

    // ✅ Expanded directly under main Column
    Flexible(
      child: ListView.builder(
        itemCount: task1.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.all(10),
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.grey, blurRadius: 10),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(task1[index]["title"]!),
                    Text("₹ ${task1[index]['amount']}"),
                    Text(task1[index]['date']!),
                  ],
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    setState(() {
                      task.remove(task1[index]);
                      task1.removeAt(index);
                    });
                  },
                ),
              ],
            ),
          );
        },
      ),
    ),
  ],
),

      //Column(
//          children:[Row(
//        children:[
//          MaterialButton(
//            child: Icon(Icons.arrow_left),
//            onPressed:(){
//              setState((){selectmonth-=1;
//                         task1=task.where((t1){
//                           return DateTime.parse(t1["date"]!).month==selectmonth;
//                         }).toList();});
//            }
//          ),
//          Expanded(child:Text("${selectmonth}")),
//          MaterialButton(
//            child: Icon(Icons.arrow_right),
//            onPressed:(){
//              setState((){selectmonth+=1;
//                         task1=task.where((t1){
//                           return DateTime.parse(t1["date"]!).month==selectmonth;
//                         }).toList();});
//            }
//          ),
//        ]
//        ),
//       Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               itemCount: task1.length,
//               itemBuilder: ((context, index) {
//                 return Container(
//                   margin: EdgeInsets.all(10),
//                   padding: EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10),
//                     color: Colors.white,
//                     boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 10)],
//                   ),
//                   child: Row(
//                     children: [
//                       Column(
//                         children: [
//                           Text(task1[index]["title"]!),
//                           Text(task1[index]['amount']!),
//                           Text(task1[index]['date']!),
//                         ],
//                       ),
//                       MaterialButton(
//                         child: Icon(Icons.delete, color: Colors.red),
//                         onPressed: () {
//                            setState(() {
//     var item = task1[index];

//     task.removeWhere((t) =>
//       t["title"] == item["title"] &&
//       t["date"] == item["date"]
//     );

//     task1.removeAt(index);
//   });
//                         },
//                       ),
//                     ],
//                   ),
//                 );
//               }),
//             ),
//           ),
//         ],
//       )],),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
      _showAdd();
  },
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }
}





