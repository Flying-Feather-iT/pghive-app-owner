import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event_state.dart';
import '../../../../widgets/text_field/primary_text_field.dart';
import '../../../../widgets/buttons/primary_button.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _genderController = TextEditingController();
  final _cityController = TextEditingController();
  final _dobController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _mobileController.dispose();
    _genderController.dispose();
    _cityController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          context.go('/home');
        } else if (state is AuthFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Create Account'),
            centerTitle: true,
            elevation: 0,
          ),
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Join pghive',
                    style: Theme.of(context).textTheme.displayMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Start managing your properties today',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),
                  PrimaryTextField(
                    controller: _nameController,
                    labelText: 'Full Name',
                    hintText: 'Enter your full name',
                    prefixIcon: Icons.person_outlined,
                    keyboardType: TextInputType.name,
                  ),
                  const SizedBox(height: 16),
                  PrimaryTextField(
                    controller: _emailController,
                    labelText: 'Email',
                    hintText: 'Enter your email',
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  PrimaryTextField(
                    controller: _passwordController,
                    labelText: 'Password',
                    hintText: 'Create a password',
                    prefixIcon: Icons.lock_outlined,
                    obscureText: true,
                  ),
                  const SizedBox(height: 16),
                  PrimaryTextField(
                    controller: _mobileController,
                    labelText: 'Mobile',
                    hintText: 'Enter your mobile number',
                    prefixIcon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),
                  PrimaryTextField(
                    controller: _genderController,
                    labelText: 'Gender',
                    hintText: 'MALE/FEMALE',
                    prefixIcon: Icons.person_outline,
                  ),
                  const SizedBox(height: 16),
                  PrimaryTextField(
                    controller: _cityController,
                    labelText: 'City',
                    hintText: 'Enter your city',
                    prefixIcon: Icons.location_city_outlined,
                  ),
                  const SizedBox(height: 16),
                  PrimaryTextField(
                    controller: _dobController,
                    labelText: 'Date of Birth',
                    hintText: 'YYYY-MM-DD',
                    prefixIcon: Icons.calendar_today_outlined,
                    keyboardType: TextInputType.datetime,
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    isLoading: state is AuthLoading,
                    text: 'Sign Up',
                    onPressed: () {
                      context.read<AuthBloc>().add(
                        AuthRegisterRequested(
                          name: _nameController.text,
                          email: _emailController.text,
                          password: _passwordController.text,
                          mobile: _mobileController.text,
                          gender: _genderController.text,
                          city: _cityController.text,
                          dob: _dobController.text,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () {
                      context.pop();
                    },
                    child: Text(
                      'Already have an account? Log In',
                      style: TextStyle(color: Theme.of(context).primaryColor),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
