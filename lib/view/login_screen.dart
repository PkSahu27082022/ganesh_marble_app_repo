import 'package:flutter/material.dart';
import 'package:ganesh_marble/app_manager/utilities/customDeco.dart';
import 'package:ganesh_marble/view/registration.dart';
import 'package:ganesh_marble/view/screens/landingpage.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isLoading = false;

  final _emailController = TextEditingController(text: '');
  final _passController = TextEditingController(text: '');
  final _emailFocus = FocusNode();
  final _passFocus = FocusNode();
  final _formKey = GlobalKey<FormState>();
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
    _emailController.dispose();
    _passController.dispose();
  }

  @override
  void initState() {
    super.initState();
    // dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Stack(
              children: <Widget>[
                Container(
                  // color: LinearGradient(colors: [Colors.red.shade300, Colors.orange.shade300]),
                  height: MediaQuery.of(context).size.height * 40,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.red.shade300, Colors.orange.shade300],
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 120),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(70),

                      // backgroundColor: Colors.blue,
                      // maxRadius: 80.0,
                      child: Image.asset(
                        fit: BoxFit.cover,
                        'assets/venom.png',
                        height: 150,
                        width: 150,
                        scale: 2.5,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 300,
                  left: 20,
                  right: 20,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.white,
                    ),
                    width: 50.0,
                    height: 350,
                    padding: const EdgeInsets.fromLTRB(40, 15, 40, 15),
                    child: buildForm(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildLabel() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        GestureDetector(
            onTap: () {
              // MyNavigator.pushReplacement(context, DraweredView)

              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Center(child: Text('forgot')),
                  ));
            },
            child: const Text('Forgot Password?')),
        //   onPressed: () {
        //     Navigator.push(
        //         context,
        //         MaterialPageRoute(builder: (context) => const Text('')
        //             //Forgotpassword()
        //             ));
        //   },
        //   child: const Text(
        //     'Register',
        //     style: TextStyle(fontWeight: FontWeight.w500),
        //   ),
        // ),

        GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RegisterPage()),
              );
            },
            child: const Text('Register')),
        // ElevatedButton(
        //   onPressed: () {
        //     Navigator.push(
        //         context,
        //         MaterialPageRoute(
        //           builder: (context) => const Text('Reg'),
        //           //RegisterPage()
        //         ));
        //   },
        //   child: const Text(
        //     'Forgot Password?',
        //     style: TextStyle(fontWeight: FontWeight.w500),
        //   ),
        // ),
      ],
    );
  }

  Widget buildSign() {
    return SizedBox(
      width: 200,
      child: TextButton(
        // style: ElevatedButton.styleFrom(),
        style: TextButton.styleFrom(
          // disabledBackgroundColor: Colors.transparent,
          backgroundColor:
              isLoading ? Colors.white : const Color.fromARGB(255, 255, 127, 7),
        ),
        autofocus: true,
        onPressed: () {
          // Navigator.of(context).push('after_login/')
          setState(() => isLoading = true);

          Future.delayed(const Duration(seconds: 2), () {
            setState(() {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const HomePage()));
              isLoading = false;
            });
          });
        },
        child: isLoading
            ? _loading()
            : const Text(
                'LOG IN',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 25.0,
                    fontWeight: FontWeight.bold),
                // textHeightBehavior:
                //     TextHeightBehavior(applyHeightToFirstAscent: true),
              ),
      ),
    );
  }

  Widget _loading() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const <Widget>[
        SizedBox(
          height: 20,
        ),
        CircularProgressIndicator(),
        Text('\t\tPlease wait ...')
      ],
    );
  }

  Widget buildForm() {
    return Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            const Text('LOG IN',
                style: TextStyle(
                    color: Colors.orange,
                    fontSize: 25,
                    fontWeight: FontWeight.bold)),

            const SizedBox(
              height: 10.0,
            ),
            // const Text('Email'),
            const SizedBox(
              height: 20.0,
            ),
            //Text('Email', style: TextStyle(fontStyle: FontStyle.italic)),
            TextFormField(
              autofocus: false,
              obscureText: false,
              focusNode: _emailFocus,
              controller: _emailController,
              // decoration: const InputDecoration(
              //   filled: false,
              //   alignLabelWithHint: true,
              //   //label: Text('Enter email here'),
              //   prefix: Icon(Icons.mail_lock_rounded),
              // ),
              // validator: validator.dart,
              // onSaved: (value) => _userName = value,
              decoration: CommonStyle.textformDecorationWithIcon(
                  '* Enter Email', Icons.mail_rounded),
            ),
            const SizedBox(
              height: 25.0,
            ),
            TextFormField(
              keyboardType: TextInputType.text,
              obscureText: _obscureText,
              controller: _passController,
              decoration: InputDecoration(
                  contentPadding:
                      const EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 15.0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  labelText: '* Enter Password',
                  floatingLabelAlignment: FloatingLabelAlignment.center,
                  prefixIcon:
                      const Icon(Icons.lock_clock_rounded, color: Colors.black),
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
            const SizedBox(
              height: 20.0,
            ),
            buildSign(),
            const SizedBox(
              height: 18.0,
            ),
            buildLabel(),
          ],
        ));
  }
}
