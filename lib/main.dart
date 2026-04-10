import 'package:flutter/material.dart';

void main() {
  runApp(mainapp());
}

class mainapp extends StatefulWidget {
  @override
  State<mainapp> createState() => _mainappState();
}

class _mainappState extends State<mainapp> {
  String display = "no text";
  TextEditingController tc = TextEditingController();
  List <String> str=[];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("TO DO LIST APP"),
          backgroundColor: Color.fromARGB(255, 4, 37, 251),
        ),
        

        body: Column(
          
          
          children: [
            SizedBox(height: 20,),
             
              
              Row(
                children: [
                 
                  
                  
                  Expanded(
                    child:
                    
                    Container( 
                      child:TextField(
                      controller: tc,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "ENTER A TASK",
                      ),
                    ),)
                  ),
                  SizedBox(width: 20,),

                 

                
                  MaterialButton(
                    onPressed: () {
                      setState(() {
                        str.add(tc.text);
                        tc.clear();
                      });
                    },
                    color: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text("Add"),
                  ),
                ],
              ),

              SizedBox(height: 20), 

             
              

                  Flexible(
                    child: ListView.builder(
                      itemCount: str.length,
                      itemBuilder: (context, index)
                      {
                        
                        return 
                        Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(20),
                      
                      child:Text(((index+1).toString()+" . "+str[index]),style: TextStyle(fontSize: 20,color: const Color.fromARGB(255, 52, 1, 254))),
                    ),
                  ),
                  
                  MaterialButton(
                    child: Icon(Icons.delete,color: Colors.red,),
                    onPressed: ()
                  
                  {
                    setState(() {
                      str.removeAt(index);
                    });

                  }),],);
                      },
                    ),
                  )
                

          ],
        
        ),
           
          ),
        );
      
  
  }
}