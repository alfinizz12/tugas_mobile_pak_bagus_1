import 'package:flutter/material.dart';

class HitungDigitScreen extends StatefulWidget {
  const HitungDigitScreen({super.key});

  @override
  State<HitungDigitScreen> createState() => _HitungDigitScreenState();
}

class _HitungDigitScreenState extends State<HitungDigitScreen> {
  final TextEditingController _textEditingController = TextEditingController();
  String _resultText = '';
  Color _resultColor = const Color.fromARGB(255, 0, 9, 61);

  void calculateDigits() {
    String input = _textEditingController.text;

    if (input.isEmpty || input == '-') {
      setState(() {
        _resultText = "Masukkan angka atau huruf terlebih dahulu.";
        _resultColor = Colors.red;
      });
      return;
    }

    String cleanInput = input.replaceAll('-', '');
    int digitCount = cleanInput.length;

    setState(() {
      _resultText = 'Jumlah digit: $digitCount';
      _resultColor = const Color.fromARGB(255, 0, 9, 61);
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
          'Penghitung Digit',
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
              Icon(Icons.format_list_numbered, size: 60, color: Color.fromARGB(255, 0, 9, 61)),
              SizedBox(height: 10),
              Text(
                'Hitung Jumlah Digit',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 0, 9, 61),
                ),
              ),
              SizedBox(height: 30),
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _textEditingController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18, color: const Color.fromARGB(255, 0, 9, 61)),
                        decoration: InputDecoration(
                          hintText: 'Masukkan Angka atau Huruf di sini',
                          labelText: 'Angka/Huruf',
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
                        onPressed: calculateDigits,
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white, backgroundColor: Colors.orange,
                          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 5,
                        ),
                        child: Text(
                          'Hitung Digit',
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
                    // ignore: deprecated_member_use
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