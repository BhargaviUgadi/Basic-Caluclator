import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController _numController;

  List<dynamic> num = ["C",1, 2, 3, 4, 5, 6, 7, 8, 9,0,"="];
  List<String> symbol = ['+', '-', '*', '/', ];

  int entered_number = 0;
  String symbol_enter = "";

  @override
  void initState() {
    super.initState();
    _numController = TextEditingController();
  }

  @override
  void dispose() {
    _numController.dispose();
    super.dispose();
  }

  void onNumberTap(dynamic value) {
    setState(() {
      if(value == "="){

        calculateResult();
      }
      else if(value == "C"){
        _numController.clear();
      }
      else {
        _numController.text += value.toString();

      }
    });


  }
  void onSymbolType(String type){
    setState(() {
      if(type.contains("=")){

        calculateResult();
      }
      else if(type.contains("C")){
        _numController.clear();
      }
      else{
        _numController.text += type.toString();

      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text("Calculator App",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w700),),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Stack(
          children: [
            Align(

              alignment: Alignment.topCenter,
              child:             Opacity(opacity: 0.1,child:Image.asset("assets/img_1.png") ,),
            ),
            Column(
              children: <Widget>[
                Spacer(),
                TextField(
                  readOnly: true,
                  autocorrect: false,
                  enableSuggestions: false,
                  maxLines: null,   // <--- Allows multiline wrap

                  textAlign: TextAlign.right,
                  keyboardType: TextInputType.multiline,
                  textInputAction: TextInputAction.newline,
                  controller: _numController,
                  decoration: InputDecoration(
                    hintText: entered_number.toString(),
                  ),
                  style: const TextStyle(fontSize: 32),
                ),

                Expanded(
                  child: Row(
                    children: [

                      /// NUMBER GRID
                      Expanded(
                        flex: 3,
                        child: GridView.count(
                          crossAxisCount: 3,
                          childAspectRatio: 1.5,
                          children: List.generate(num.length, (index) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {

                                  onNumberTap(num[index]);
                                });
                              },
                              child: Container(

                                margin: EdgeInsets.all(6),
                                alignment: Alignment.center,

                                decoration: BoxDecoration(

                                  color: getButtonColor(num[index]),
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: Text(
                                    num[index].toString(),
                                    style: TextStyle(color: Colors.white, fontSize: 28),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),

                      /// SYMBOL GRID
                      Expanded(
                        flex: 1,
                        child:
                        GridView.count(
                          crossAxisCount: 1,
                          childAspectRatio: 1.5,
                          children: List.generate(symbol.length, (index) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  onSymbolType(symbol[index]);

                                  symbol_enter = symbol[index];
                                });
                              },
                              child: Container(
                                margin: EdgeInsets.all(8),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Colors.pink,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  symbol[index],
                                  style: TextStyle(color: Colors.white, fontSize: 28),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

          ]
        )
      ),
    );
  }

  void calculateResult() {
    try {
      Parser parser = Parser();
      Expression exp = parser.parse(_numController.text);
      double result = exp.evaluate(EvaluationType.REAL, ContextModel());
      _numController.text = result.toString();
    } catch (e) {
      _numController.text = "Error";
    }
  }

  Color? getButtonColor(num) {
    if(num == "C"){
      return Colors.red;
    }
    else if(num == "="){
      return Colors.pink;

    }
    else{
      return Colors.blueAccent;

    }

  }
}
