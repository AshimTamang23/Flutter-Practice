import 'package:flutter/material.dart';

class RadioButton extends StatefulWidget {
  const RadioButton({super.key});

  @override
  State<RadioButton> createState() => _RadioButtonState();
  
}

class _RadioButtonState extends State<RadioButton> {
  String SelectedStore = 'Ashim';
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Radio Button"),
        centerTitle: true,
      ),
      body: 
      Container(
        height: 100,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _button(name: 'Raju'), 
            _button(name: 'Ashim')
          ],
        ),
      ),
    );
  }
 Widget _button ({required String name}){
 final isSelected = SelectedStore == name;
  return InkWell(
    onTap:(){
      setState(() {
        SelectedStore = name;
      });
    },
    child: Container(
      height: 50,
      width: 200,
      
      decoration: BoxDecoration(
        color: isSelected 
        ? Colors.green
        : Colors.black,
        borderRadius: BorderRadius.circular(16)
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [Text(name, style: TextStyle(
            color: isSelected 
            ? Colors.black
            : Colors.white
          ),), Spacer(),
           if(isSelected)
           const Icon(
            Icons.check_circle_outline,
           )
           ],
        ),
      ),
    ) 
  );
 }

}

