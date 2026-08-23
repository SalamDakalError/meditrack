import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isStaffMode = false;
  String? _verificationId;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_isStaffMode) {
        context.read<AuthBloc>().add(
              LoginSubmitted(
                email: _identifierController.text.trim(),
                password: _passwordController.text.trim(),
              ),
            );
      } else {
        context.read<AuthBloc>().add(
              SendOtpRequested(_identifierController.text.trim()),
            );
      }
    }
  }

  void _verifyOtp() {
    if (_otpController.text.length == 6 && _verificationId != null) {
      context.read<AuthBloc>().add(
            VerifyOtpRequested(
              verificationId: _verificationId!,
              smsCode: _otpController.text,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (BuildContext context, AuthState state) {
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          } else if (state is OtpSent) {
            setState(() {
              _verificationId = state.verificationId;
            });
          }
        },
        builder: (BuildContext context, AuthState state) {
          if (_verificationId != null && state is! AuthLoading) {
            return _buildOtpView();
          }

          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    const Icon(Icons.local_hospital, size: 80, color: Color(0xFF00695C)),
                    const SizedBox(height: 16),
                    const Text(
                      'MediTrack BHIS',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF00695C)),
                    ),
                    const SizedBox(height: 48),
                    Text(
                      _isStaffMode ? 'Staff Login' : 'Patient Access',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _identifierController,
                      decoration: InputDecoration(
                        labelText: _isStaffMode ? 'Email Address' : 'Phone Number',
                        prefixIcon: Icon(_isStaffMode ? Icons.email_outlined : Icons.phone_android),
                        border: const OutlineInputBorder(),
                        hintText: _isStaffMode ? 'nurse@barangay.gov' : '+639123456789',
                      ),
                      keyboardType: _isStaffMode ? TextInputType.emailAddress : TextInputType.phone,
                      validator: (String? value) => (value == null || value.isEmpty) ? 'Required' : null,
                    ),
                    if (_isStaffMode) ...<Widget>[
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _passwordController,
                        decoration: const InputDecoration(
                          labelText: 'Password',
                          prefixIcon: Icon(Icons.lock_outline),
                          border: OutlineInputBorder(),
                        ),
                        obscureText: true,
                      ),
                    ],
                    const SizedBox(height: 24),
                    if (state is AuthLoading)
                      const Center(child: CircularProgressIndicator())
                    else
                      ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00695C),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        child: Text(_isStaffMode ? 'LOG IN' : 'SEND OTP'),
                      ),
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.center,
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            _isStaffMode = !_isStaffMode;
                            _identifierController.clear();
                            _passwordController.clear();
                          });
                        },
                        child: Text(
                          _isStaffMode ? 'Switch to Patient Access' : 'Staff Login',
                          style: const TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildOtpView() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
          const Text('Enter Verification Code', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Sent to ${_identifierController.text}'),
          const SizedBox(height: 32),
          TextField(
            controller: _otpController,
            decoration: const InputDecoration(hintText: '000000', border: OutlineInputBorder()),
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 6,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _verifyOtp,
            style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
            child: const Text('VERIFY'),
          ),
          TextButton(
            onPressed: () => setState(() => _verificationId = null),
            child: const Text('Change Number'),
          ),
        ],
      ),
    );
  }
}
