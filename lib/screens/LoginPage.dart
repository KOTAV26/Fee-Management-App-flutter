import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:scheduler/FirebaseServices/repository.dart';
import 'package:scheduler/themes/Base_UI_Class.dart';
import 'package:scheduler/screens/Home_Page.dart';
import 'package:scheduler/screens/SignupPage.dart';
import 'package:scheduler/FirebaseServices/analytics_service.dart';
import 'package:scheduler/FirebaseServices/crashlytics_service.dart';
import 'package:scheduler/FirebaseServices/audit_log_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final repo = Repository();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();

    setState(() => _isLoading = true);

    try {
      // Analytics - login attempt
      await AnalyticsService.logEvent(
        name: "login_attempt",
        parameters: {"email": email},
      );

      // Crashlytics - custom log
      CrashlyticsService.log("Login attempt for $email");

      final res = await repo.signIn(email: email, password: password);

      if (res.success) {
        // Crashlytics - attach user
        CrashlyticsService.setUser();

        // Analytics - success
        await AnalyticsService.logEvent(name: "login_success");

        // Firestore Audit Log
        await AuditLogService.logAction(
          action: "LOGIN",
          status: "SUCCESS",
          description: "User logged in successfully",
        );

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Login Successfully"),
            backgroundColor: Colors.green,
          ),
        );

        Future.delayed(const Duration(seconds: 1), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const Home_Page(),
            ),
          );
        });
      } else {
        throw FirebaseAuthException(
          code: "invalid-credentials",
          message: "Invalid credentials",
        );
      }
    } on FirebaseAuthException catch (e, stack) {
      // Record error to Crashlytics
      await CrashlyticsService.recordError(e, stack);

      CrashlyticsService.log("Login failed: ${e.code}");

      // Analytics - failure
      await AnalyticsService.logEvent(
        name: "login_failed",
        parameters: {"error_code": e.code},
      );

      // Firestore Audit Log
      await AuditLogService.logAction(
        action: "LOGIN",
        status: "FAILED",
        description: e.code,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Credentials invalid, please try again"),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e, stack) {
      await CrashlyticsService.recordError(e, stack);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Something went wrong"),
          backgroundColor: Colors.red,
        ),
      );
    }

    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  
  Future<void> _forgotPassword() async {
    String email = _emailController.text.trim();

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter your email first")),
      );
      return;
    }

    try {
      CrashlyticsService.log("Password reset requested for $email");

      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);

      await AnalyticsService.logEvent(
        name: "password_reset_requested",
        parameters: {"email": email},
      );

      await AuditLogService.logAction(
        action: "PASSWORD_RESET",
        status: "SUCCESS",
        description: "Reset email sent",
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Password reset link sent to your email"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e, stack) {
      await CrashlyticsService.recordError(e, stack);

      await AuditLogService.logAction(
        action: "PASSWORD_RESET",
        status: "FAILED",
        description: "Reset failed",
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Unable to send reset email"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 101, 143, 252),
              Color.fromARGB(255, 43, 53, 78),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Card(
                elevation: 9,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Login",
                          style: AppTextStyles.primaryheading,
                        ),
                        const SizedBox(height: 20),

                        // Email
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            hintText: "Email",
                            prefixIcon: const Icon(Icons.email),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          validator: (value) =>
                              value!.isEmpty ? "Please enter email" : null,
                        ),

                        const SizedBox(height: 15),

                        // Password
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          decoration: InputDecoration(
                            hintText: "Password",
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton(
                              icon: Icon(_obscurePassword
                                  ? Icons.visibility
                                  : Icons.visibility_off),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          validator: (value) =>
                              value!.isEmpty ? "Please enter password" : null,
                        ),

                        const SizedBox(height: 10),

                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: _forgotPassword,
                            child: const Text("Forgot Password?"),
                          ),
                        ),

                        const SizedBox(height: 15),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _login,
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              backgroundColor:
                                  const Color.fromARGB(255, 100, 134, 255),
                            ),
                            child: _isLoading
                                ? const CircularProgressIndicator(
                                    color: Color.fromARGB(255, 20, 20, 20),
                                  )
                                : const Text(
                                    "Sign In",
                                    style: TextStyle(
                                        fontSize: 18, color: Colors.white),
                                  ),
                          ),
                        ),

                       

                        const SizedBox(height: 15),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Don't have an account? "),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const SignupPage(),
                                  ),
                                );
                              },
                              child: const Text(
                                "Sign Up",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}