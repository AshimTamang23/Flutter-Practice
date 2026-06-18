import 'package:flutter/material.dart';

class radioButton1 extends StatefulWidget {
  const radioButton1({super.key});

  @override
  State<radioButton1> createState() => _radioButton1State();
}

class _radioButton1State extends State<radioButton1> {
  String SelectedButton = 'right';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Radio Button'),
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _button('right'),
          _button('left')
        ],
      ),
    );
      
  }
  Widget _button(String Options){
    final isSelected = SelectedButton == Options;
    return InkWell(
      onTap: (){setState(() {
        SelectedButton = Options ;
      });
      },
      child: Container(
        height: 50,
        width: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: isSelected 
          ? Colors.grey
          : Colors.blueGrey
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(Options),
              if(isSelected)
              Icon(Icons.check_circle_outline_outlined)
            ],
          ),
        )
      ),
    );
  }
}