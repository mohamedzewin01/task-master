import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'home_view.dart';

class LoginView extends StatefulWidget {
  static const String routeName = 'login';

  @override
  _LoginViewState createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  // static const String routeName='login';
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  bool _isLoading = false;
  var  x = UserCredential;

  Future<void> _signInWithGoogle() async {
    setState(() => _isLoading = true);

    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        setState(() => _isLoading = false);
        return;
      }

      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await _auth.signInWithCredential(credential);
      await _saveLoginStatus();

      if (mounted) {
        print("Sucesssss");
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomeView()),
        );
      }
    } catch (e) {
      print(e);
      _showError('خطأ في تسجيل الدخول بـ Google: ${e.toString()}');
    } finally {
      setState(() => _isLoading = false);
    }
  }
  Future<void> _signInWithFacebook() async {
    setState(() => _isLoading = true);

    try {
      final LoginResult result = await FacebookAuth.instance.login();

      if (result.status == LoginStatus.success) {
        final OAuthCredential credential =
        FacebookAuthProvider.credential(result.accessToken!.tokenString);

        await _auth.signInWithCredential(credential);

        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => HomeView()),
          );
        }
      } else {
        _showError('فشل تسجيل الدخول بـ Facebook');
      }
    } catch (e) {
      print(e);
      _showError('خطأ في تسجيل الدخول بـ Facebook: ${e.toString()}');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // Future<UserCredential> signInWithFacebook() async {
  //   // Trigger the sign-in flow
  //   final LoginResult loginResult = await FacebookAuth.instance.login();
  //
  //   // Create a credential from the access token
  //   final OAuthCredential facebookAuthCredential = FacebookAuthProvider.credential
  //     (loginResult.accessToken!.tokenString);
  //
  //   // Once signed in, return the UserCredential
  //   return FirebaseAuth.instance.signInWithCredential(facebookAuthCredential);
  // }
  // Future<void> _signInWithFacebook() async {
  //   setState(() => _isLoading = true);
  //
  //   try {
  //     final LoginResult result = await FacebookAuth.instance.login();
  //
  //     if (result.status == LoginStatus.success) {
  //       final OAuthCredential credential = FacebookAuthProvider.credential(
  //         result.accessToken!.tokenString,
  //       );
  //
  //       await _auth.signInWithCredential(credential);
  //       await _saveLoginStatus();
  //
  //       if (mounted) {
  //         Navigator.pushReplacement(
  //           context,
  //           MaterialPageRoute(builder: (context) => HomeView()),
  //         );
  //       }
  //     } else {
  //       _showError('فشل تسجيل الدخول بـ Facebook');
  //     }
  //   } catch (e) {
  //     print(e);
  //     _showError('خطأ في تسجيل الدخول بـ Facebook: ${e.toString()}');
  //   } finally {
  //     setState(() => _isLoading = false);
  //   }
  // }

  Future<void> _saveLoginStatus() async {
    //final prefs = await SharedPreferences.getInstance();
    //await prefs.setBool('isLoggedIn', true);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // _buildSplitLogo(),
                SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                Text(
                  'Hello Again!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF20344b),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Welcome Back You’ve Been Missed!',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xff707B81),
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                Text(
                  'Sign in to continue',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF20344b),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Image.asset("assets/images/login_img.png"),
                _buildSocialButton(
                  onPressed: _isLoading ? null : _signInWithGoogle,
                  icon: Icons.g_mobiledata_outlined,
                  label: 'Sign In with Google',
                  color: Color(0xff707B81),
                  textColor: Colors.white,
                ),
                SizedBox(height: 16),
                _buildSocialButton(
                  onPressed: _isLoading ? null : _signInWithFacebook,
                  icon: Icons.facebook,
                  label: 'Sign In with Facebook',
                  color: Color(0xFF20344b),
                  textColor: Colors.white,
                ),

                if (_isLoading) ...[
                  SizedBox(height: 30),
                  CircularProgressIndicator(color: Colors.white),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSplitLogo() {
    return Stack(
      children: [
        ClipRect(
          child: Align(
            alignment: Alignment.bottomCenter,
            heightFactor: 0.5,
            child: Text(
              'Sply',
              style: TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.w600,
                color: Colors.black,
                letterSpacing: 2,
              ),
            ),
          ),
        ),
        Transform.translate(
          offset: Offset(15, 0),
          child: ClipRect(
            child: Align(
              alignment: Alignment.topCenter,
              heightFactor: 0.5,
              child: Text(
                'Sply',
                style: TextStyle(
                  fontSize: 80,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required VoidCallback? onPressed,
    required IconData icon,
    required String label,
    required Color color,
    required Color textColor,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 28),
        label: Text(
          label,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(50)),
          ),
          elevation: 2,
        ),
      ),
    );
  }
}
