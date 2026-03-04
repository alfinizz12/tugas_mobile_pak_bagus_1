import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String _username = '';
  String _password = '';
  bool isLoginSuccess = true;
  bool obscurePass = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.min,
              children: [
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Login",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 0, 9, 61),
                          ),
                        ),

                        _usernameField(),
                        _passwordField(),
                        loginBtn(context),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),
                Text(
                  "Selamat Datang di Aplikasi Kami!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _usernameField() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: TextFormField(
        enabled: true,
        onChanged: (value) {
          setState(() {
            _username = value;
          });
        },
        decoration: InputDecoration(
          hintText: "Username",
          labelText: "Username",
          labelStyle: TextStyle(
            color: Color.fromARGB(255, 0, 9, 61),
            fontSize: 18,
          ),

          border: OutlineInputBorder(
            borderSide: BorderSide(color: Color.fromARGB(255, 0, 9, 61)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Color.fromARGB(255, 0, 9, 61),
              width: 2,
            ),
          ),
        ),
      ),
    );
  }

  Widget _passwordField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextFormField(
        obscureText: obscurePass,
        enabled: true,
        onChanged: (value) {
          _password = value;
        },
        decoration: InputDecoration(
          hintText: "Password",
          labelText: "Password",
          labelStyle: TextStyle(
            color: Color.fromARGB(255, 0, 9, 61),
            fontSize: 18,
          ),

          border: OutlineInputBorder(
            borderSide: BorderSide(color: Color.fromARGB(255, 0, 9, 61)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Color.fromARGB(255, 0, 9, 61),
              width: 2,
            ),
          ),
          suffixIcon: IconButton(
            icon: Icon(obscurePass ? Icons.visibility_off : Icons.visibility),
            onPressed: () {
              setState(() {
                obscurePass = !obscurePass;
              });
            },
          ),
        ),
      ),
    );
  }

  Widget loginBtn(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      width: 400,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
        onPressed: () {
          String text = "";

          if (_username == "tugas1" && _password == "admin123") {
            setState(() {
              text = "Login Sukses";
              isLoginSuccess = true;
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return Home();
                  },
                ),
              );
            });
          } else {
            setState(() {
              text = "Login Gagal";
              isLoginSuccess = false;
            });
          }

          SnackBar snackBar = SnackBar(content: Text(text));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        },
        child: const Text(
          "Login",
          style: TextStyle(color: Colors.white, fontSize: 15),
        ),
      ),
    );
  }
}
