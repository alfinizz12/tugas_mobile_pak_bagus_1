import 'package:flutter/material.dart';

class GanjilGenapScreen extends StatefulWidget {
  const GanjilGenapScreen({super.key});

  @override
  State<GanjilGenapScreen> createState() => _GanjilGenapScreenState();
}

class _GanjilGenapScreenState extends State<GanjilGenapScreen> {
  final TextEditingController _textEditingController = TextEditingController();
  String _resultText = '';
  Color _resultColor = Colors.black; 

  void checkNumber() {
    String input = _textEditingController.text;
    int? number = int.tryParse(input);

    setState(() {
      if (number == null) {
        _resultText = 'Masukkan angka yang valid!';
        _resultColor = Colors.red; 
      } else {
        if (number % 2 == 0) {
          _resultText = '$number adalah bilangan genap.';
          _resultColor = Colors.green; 
        } else {
          _resultText = '$number adalah bilangan ganjil.';
          _resultColor = Colors.blue; 
        }
      }
    });
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Cek Ganjil Genap',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 0, 9, 61), 
        foregroundColor: Colors.white,
      ),
      body: Center( 
        child: SingleChildScrollView( 
          padding: EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, 
            children: [
              Icon(Icons.filter_1_outlined, size: 60, color: Color.fromARGB(255, 0, 9, 61)),
              SizedBox(height: 10,),
              Text(
                'Tentukan apakah sebuah angka Ganjil atau Genap!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: const Color.fromARGB(255, 0, 9, 61),
                ),
              ),
              SizedBox(height: 20), 
              Card(
                elevation: 4, 
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), 
                ),
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _textEditingController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center, 
                        style: TextStyle(fontSize: 20, color: const Color.fromARGB(255, 0, 9, 61)),
                        decoration: InputDecoration(
                          hintText: 'Masukkan angka di sini',
                          labelText: 'Angka',
                          labelStyle: TextStyle(color: const Color.fromARGB(255, 0, 9, 61)),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: const Color.fromARGB(255, 0, 9, 61)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: const Color.fromARGB(255, 0, 9, 61), width: 2),
                          ),
                          contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                          prefixIcon: Icon(Icons.numbers, color: const Color.fromARGB(255, 0, 9, 61)), 
                        ),
                      ),
                      SizedBox(height: 25),
                      ElevatedButton(
                        onPressed: checkNumber,
                        style: ElevatedButton.styleFrom(
                          foregroundColor: const Color.fromARGB(255, 0, 9, 61), backgroundColor: Colors.orange , 
                          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30), 
                          ),
                          elevation: 5, 
                        ),
                        child: Text(
                          'Cek Angka',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 40),
              if (_resultText.isNotEmpty) 
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: _resultColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: _resultColor, width: 2),
                  ),
                  child: Text(
                    _resultText,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: _resultColor, 
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: GanjilGenapScreen(),
    debugShowCheckedModeBanner: false, 
  ));
}