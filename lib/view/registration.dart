
import 'package:flutter/material.dart';
import 'package:ganesh_marble/app_manager/utilities/customDeco.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailController = TextEditingController(text: '');
  final passController = TextEditingController(text: '');
  final emailFocus = FocusNode();
  final passFocus = FocusNode();
  final formKey2 = GlobalKey<FormState>();
  bool _obscureText = true;

  void toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.red.shade300, Colors.orange.shade300],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
        ),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: SingleChildScrollView(
          child: Container(
            height: 650,
            // color: Colors.white,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), color: Colors.white),
            margin: const EdgeInsets.fromLTRB(50, 100, 50, 50),
            padding: const EdgeInsets.all(15),
            child: Column(children: <Widget>[
              const SizedBox(
                height: 10,
              ),
              ClipRRect(
                  borderRadius: BorderRadius.circular(70),
                  child: Image.asset(
                    fit: BoxFit.cover,
                    'assets/venom.png',
                    height: 150,
                    width: 150,
                    scale: 2.5,
                  )),
              Form(
                //card(
                // color: Colors.transparent,
                // shadowColor: Colors.orange,
                // elevation: 10,)

                key: formKey2,
                child: Column(children: [
                  const SizedBox(height: 10),
                  const Text('Registration Form',
                      style: TextStyle(
                          color: Colors.orange,
                          fontSize: 30,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: emailController,
                    focusNode: emailFocus,
                    decoration: CommonStyle.textformDecorationWithIcon(
                      '* Enter Email *',
                      Icons.email_rounded,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    keyboardType: TextInputType.text,
                    obscureText: _obscureText,
                    controller: passController,
                    decoration: InputDecoration(
                        contentPadding:
                            const EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 15.0),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        labelText: '* Enter Password',
                        floatingLabelAlignment: FloatingLabelAlignment.center,
                        prefixIcon: const Icon(Icons.lock_clock_rounded,
                            color: Colors.black),
                        suffix: GestureDetector(
                            onTap: () {
                              setState(() {
                                _obscureText = !_obscureText;
                              });
                            },
                            child: Icon(_obscureText
                                ? Icons.visibility
                                : Icons.visibility_off))),

                    // CommonStyle.buildinputDecoration(
                    //     '* Enter Password *', Icons.lock_clock_rounded),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    obscureText: true,
                    keyboardType: TextInputType.text,
                    decoration: CommonStyle.textformDecorationWithIcon(
                      '* Re-type Password *',
                      Icons.email_rounded,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    keyboardType: TextInputType.number,
                    decoration: CommonStyle.textformDecorationWithIcon(
                        '* Enter Number *', Icons.call),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    maxLines: 3,
                    decoration: CommonStyle.textformDecorationWithIcon(
                        '* Address *', Icons.house_rounded),
                  ),
                  SizedBox(
                      width: 180,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange),
                        child: const Text('REGISTER',
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold)),
                      ))
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
