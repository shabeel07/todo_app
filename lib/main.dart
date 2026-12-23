import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  List<String> textlist = [];
  TextEditingController texteditor = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("To-Do List App"),
          backgroundColor: Colors.blue,
        ),

        body: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(20),
                    child: TextField(
                      controller: texteditor,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        label: Text("Enter your Work ..."),
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.all(10),
                  child: MaterialButton(
                    color: const Color.fromARGB(255, 144, 206, 235),
                    height: 45,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(20),
                    ),
                    onPressed: () {
                      if (texteditor.text.trim().isNotEmpty) {
                        setState(() {
                          textlist.add(texteditor.text);
                          texteditor.clear();
                        });
                      }
                    },
                    child: Text("Add"),
                  ),
                ),
              ],
            ),

            Flexible(
              child: ListView.builder(
                itemCount: textlist.length,
                itemBuilder: (context, index) {
                  return Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(20),
                          child: Text(textlist[index]),
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.all(7),
                        child: MaterialButton(
                          child: Icon(Icons.delete),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(10),
                          ),
                          onPressed: () {
                            setState(() {
                              textlist.removeAt(index);
                            });
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
