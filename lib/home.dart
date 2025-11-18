import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late List dan;
  late int selectedDan = 0;
  late int multiplier;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dan = List.generate(8, (index) => index+2);
    selectedDan = 0;
    multiplier = 1;

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${dan[selectedDan]}단'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 300,
              height: 250,
              child: CupertinoPicker(
                itemExtent: 50, 
                scrollController: FixedExtentScrollController(initialItem: 0),
                onSelectedItemChanged: (value) {
                  selectedDan = value;
                  setState(() {});
                }, 
                children: List.generate( // widget에서 반복문 쓰기
                  8, 
                  (index) => Center(
                    child: Text('${dan[index]}단'),
                  ),
                )
              ),
            ),
            for(multiplier = 1; multiplier <= 9; multiplier++)
            Text(
              '${dan[selectedDan]} * $multiplier = ${dan[selectedDan]*multiplier}',
              style: TextStyle(fontSize: 20),)
          ],
        ),
      ),
    );
  } // build
}