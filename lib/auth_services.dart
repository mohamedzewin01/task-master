import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  Future<User?> signInWithGoogle() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn(
        scopes: ['email', 'profile'],
      );

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) return null;

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential =
      await FirebaseAuth.instance.signInWithCredential(credential);

      return userCredential.user;

    } catch (e) {
      print("Google Sign-In Error: $e");
      return null;
    }
  }
}

// داخل صفحة الـ UI الخاصة بك (login_view.dart أو ما شابه)

void _handleGoogleSignIn() async {
  final user = await AuthService().signInWithGoogle();

  if (user != null) {
    // تم تسجيل الدخول بنجاح
    print("User logged in: ${user.email}");
    // TODO: الانتقال إلى الشاشة التالية (مثل شاشة الإعدادات)
    // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const SettingsScreen()));
  } else {
    // فشل تسجيل الدخول أو تم الإلغاء
    print("Google Sign-In failed or cancelled.");
    // إظهار رسالة خطأ للمستخدم (اختياري)
  }
}


