// // import 'package:firebase_auth/firebase_auth.dart';
// // import 'package:flutter/material.dart';

// // import 'package:personal_notes_app/Feature/Home/presentation/view/home_view.dart';

// // class SignInView extends StatelessWidget {
// //   const SignInView({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xffD7BCE8),
// //       body: Center(
// //         child: SingleChildScrollView(
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.start,
// //             children: [
// //               const Text(
// //                 'Welcome To',
// //                 style: TextStyle(
// //                   fontFamily: 'Poppins',
// //                   fontSize: 35,
// //                   fontWeight: FontWeight.w700,
// //                 ),
// //               ),
// //               const Text(
// //                 'NotePro',
// //                 style: TextStyle(
// //                   fontFamily: 'Poppins',
// //                   fontSize: 35,
// //                   fontWeight: FontWeight.w700,
// //                 ),
// //               ),
// //               const SizedBox(
// //                 height: 70,
// //               ),
// //               Container(
// //                 height: 365,
// //                 width: 311,
// //                 decoration: BoxDecoration(
// //                   color: const Color(0xffFDE2FF),
// //                   borderRadius: BorderRadius.circular(16),
// //                 ),
// //                 child: Padding(
// //                   padding:
// //                       const EdgeInsets.symmetric(horizontal: 20, vertical: 17),
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       const Text(
// //                         'Sign In',
// //                         style: TextStyle(
// //                             fontFamily: 'Poppins',
// //                             fontSize: 30,
// //                             fontWeight: FontWeight.w500),
// //                       ),
// //                       const SizedBox(
// //                         height: 25,
// //                       ),
// //                       Card(
// //                         elevation: 4,
// //                         child: TextField(
// //                           decoration: InputDecoration(
// //                             hintStyle: const TextStyle(
// //                                 color: Colors.black,
// //                                 fontFamily: 'Poppins',
// //                                 fontSize: 20,
// //                                 fontWeight: FontWeight.w400),
// //                             filled: true,
// //                             fillColor: const Color(0xffD7BCE8),
// //                             contentPadding: const EdgeInsets.symmetric(
// //                                 horizontal: 16, vertical: 14),
// //                             hintText: 'Email',
// //                             border: OutlineInputBorder(
// //                               borderRadius: BorderRadius.circular(12),
// //                             ),
// //                             enabledBorder: OutlineInputBorder(
// //                               borderRadius: BorderRadius.circular(12),
// //                             ),
// //                             focusedBorder: OutlineInputBorder(
// //                               borderRadius: BorderRadius.circular(12),
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                       const SizedBox(
// //                         height: 25,
// //                       ),
// //                       TextField(
// //                         decoration: InputDecoration(
// //                           hintStyle: const TextStyle(
// //                               color: Colors.black,
// //                               fontFamily: 'Poppins',
// //                               fontSize: 20,
// //                               fontWeight: FontWeight.w400),
// //                           filled: true,
// //                           fillColor: const Color(0xffD7BCE8),
// //                           contentPadding: const EdgeInsets.symmetric(
// //                               horizontal: 16, vertical: 14),
// //                           hintText: 'Password',
// //                           border: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(12),
// //                           ),
// //                           enabledBorder: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(12),
// //                           ),
// //                           focusedBorder: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(12),
// //                           ),
// //                         ),
// //                       ),
// //                       const SizedBox(
// //                         height: 25,
// //                       ),
// //                       SizedBox(
// //                         width: double.infinity,
// //                         child: ElevatedButton(
// //                           onPressed: () async {
// //                             try {
// //   final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
// //     email: ,
// //     password: ,
// //   );
// // } on FirebaseAuthException catch (e) {
// //   if (e.code == 'weak-password') {
// //     print('The password provided is too weak.');
// //   } else if (e.code == 'email-already-in-use') {
// //     print('The account already exists for that email.');
// //   }
// // } catch (e) {
// //   print(e);
// // }
// //                             Navigator.pushReplacement(
// //                               context,
// //                               MaterialPageRoute(
// //                                   builder: (context) => const HomeView()),
// //                             );
// //                           },
// //                           style: ElevatedButton.styleFrom(
// //                             backgroundColor: const Color(0xff8884FF),
// //                             minimumSize: const Size(60, 60),
// //                             shape: RoundedRectangleBorder(
// //                               borderRadius: BorderRadius.circular(16),
// //                               side: const BorderSide(
// //                                   color: Colors.black12, width: 1),
// //                             ),
// //                             elevation: 4,
// //                           ),
// //                           child: const Text(
// //                             'Login',
// //                             style: TextStyle(
// //                                 color: Colors.black,
// //                                 fontFamily: 'Poppins',
// //                                 fontSize: 20,
// //                                 fontWeight: FontWeight.w400),
// //                           ),
// //                         ),
// //                       ),
// //                       const SizedBox(
// //                         height: 8,
// //                       ),
// //                       const Text(
// //                         'Forget Password?',
// //                         style: TextStyle(
// //                             color: Colors.black,
// //                             fontFamily: 'Poppins',
// //                             fontSize: 15,
// //                             fontWeight: FontWeight.w400),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //               const SizedBox(
// //                 height: 130,
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:personal_notes_app/Feature/Home/presentation/view/home_view.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email and Password cannot be empty.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // لو نجح، روح على الـ HomeView
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeView()),
      );
    } on FirebaseAuthException catch (e) {
      String message = '';
      if (e.code == 'weak-password') {
        message = 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        message = 'The account already exists for that email.';
      } else if (e.code == 'invalid-email') {
        message = 'The email address is not valid.';
      } else {
        message = 'Authentication failed. ${e.message}';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffD7BCE8),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Text(
                'Welcome To',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 35,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text(
                'NotePro',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 35,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 70),
              Container(
                height: 365,
                width: 311,
                decoration: BoxDecoration(
                  color: const Color(0xffFDE2FF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 17),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Sign In',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 30,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 25),
                      Card(
                        elevation: 4,
                        child: TextField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            hintStyle: const TextStyle(
                                color: Colors.black,
                                fontFamily: 'Poppins',
                                fontSize: 20,
                                fontWeight: FontWeight.w400),
                            filled: true,
                            fillColor: const Color(0xffD7BCE8),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                            hintText: 'Email',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),
                      TextField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintStyle: const TextStyle(
                              color: Colors.black,
                              fontFamily: 'Poppins',
                              fontSize: 20,
                              fontWeight: FontWeight.w400),
                          filled: true,
                          fillColor: const Color(0xffD7BCE8),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          hintText: 'Password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _signIn,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff8884FF),
                            minimumSize: const Size(60, 60),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: const BorderSide(
                                  color: Colors.black12, width: 1),
                            ),
                            elevation: 4,
                          ),
                          child: const Text(
                            'Login',
                            style: TextStyle(
                              color: Colors.black,
                              fontFamily: 'Poppins',
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Forget Password?',
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: 'Poppins',
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 130),
            ],
          ),
        ),
      ),
    );
  }
}
