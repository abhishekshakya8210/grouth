import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class Chat extends StatefulWidget {
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  
  TextEditingController messagecontroller = TextEditingController();


  List<String> message = [];

  @override
  void dispose() {
    
    messagecontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenHeight = screenSize.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'chating ui page',
          style: TextStyle(
            fontSize: 25,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
      ),

      
      body: Center(
        child: Column(
          children: [
        
            Padding(
              padding:
                  const EdgeInsets.only(left: 5, right: 200, top: 20, bottom: 20),
              child: Container(
                height: 50,
                width: 200,
                decoration: BoxDecoration(
                    color: Colors.blue.shade600,
                    borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                      child: Text(
                    'hello bro',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  )),
                ),
              ),
            ),

            SizedBox(height: screenHeight * 0.001),

  
            Padding(
              padding: const EdgeInsets.only(left: 200, right: 5, bottom: 20),
              child: Container(
                height: 50,
                width: 200,
                decoration: BoxDecoration(
                    color: Colors.black38,
                    borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                      child: Text(
                    'fine bro',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  )),
                ),
              ),
            ),

          
            Expanded(
              child: ListView.builder(
                  itemCount: message.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding:
                          const EdgeInsets.only(left: 200, right: 5, bottom: 20),
                      child: Container(
                        height: 50,
                        width: 200,
                        decoration: BoxDecoration(
                            color: Colors.black38,
                            borderRadius: BorderRadius.circular(10)),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                              child: Text(
                            message[index],
                            style:
                                TextStyle(fontSize: 20, color: Colors.white),
                          )),
                        ),
                      ),
                    );
                  }),
            ),

            SizedBox(height: screenHeight * 0.02),

      
            Container(
              height: 60,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              child: Row(
                children: [
                  
                  Expanded(
                    child: TextFormField(
                      controller: messagecontroller,
                      decoration: InputDecoration(
                        hintText: 'write anything..',
                        prefixIcon: Icon(Icons.mic, color: Colors.blue),
                        suffixIcon: Icon(Icons.mic, color: Colors.blue),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),

          
                  IconButton(
                    onPressed: () {
                      if (messagecontroller.text.isNotEmpty) {
                        setState(() {
                          message.add(messagecontroller.text);
                        });
                        messagecontroller.clear();
                      }
                    },
                    icon: Icon(Icons.send, color: Colors.green),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
