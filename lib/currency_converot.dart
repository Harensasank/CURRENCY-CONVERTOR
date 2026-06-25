import 'package:flutter/material.dart';

class  Currencyconvertor extends StatefulWidget{
  const Currencyconvertor ({super.key});
  
  
  @override
  State createState() =>  _Currencyconvertor();
}
class _Currencyconvertor extends State{
double result = 0; 
    final TextEditingController textEditingController = TextEditingController();
  @override
  Widget build(BuildContext context){
    return  Scaffold(backgroundColor: Color.fromRGBO(114, 172, 192, 1),
        appBar: AppBar( 
          backgroundColor: Color.fromRGBO(114, 172, 192, 1),
          title: Text("CURRENCY CONVERTOR"),
          
          centerTitle: true,
          actions: [
            Text("help   "),
          ],
          titleTextStyle: TextStyle(color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize:23 ),
          
        ), 
      body: Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("INR $result",
          style: TextStyle(
            fontSize: 35,fontWeight:FontWeight.bold
            
          ),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              controller: textEditingController,
              style: TextStyle(
                color: Color.fromRGBO(10, 9, 9, 1),
            ),
            decoration: InputDecoration(
              hintText: "please enter the amount in USD ",
              hintStyle: TextStyle( 
                color: Color.fromARGB(255, 9, 9, 9),
                
                ),
                  prefixIcon: Icon(Icons.monetization_on),
                  filled: true,
                  fillColor: Colors.white,
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 3.0,
                      style: BorderStyle.solid,
                    ),
                  ),
               ),
               keyboardType: TextInputType.numberWithOptions(
                decimal: true,
               ),
              ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: ElevatedButton(onPressed: ()
            {setState(() {
              
            
              result = double.parse(textEditingController.text)*94.65;
              });
            },
             style:  ButtonStyle(
              backgroundColor: MaterialStatePropertyAll(Colors.black),
              foregroundColor: MaterialStatePropertyAll(Colors.white),
              minimumSize: MaterialStatePropertyAll(
                Size(double.infinity, 50),
                ),
                shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                  
                ),),
             ),
             child:  Text("convert"),
             ),
          ),
           ],
          ),
         ),);
  }
} 

