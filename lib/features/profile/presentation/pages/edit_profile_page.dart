import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../widgets/text_field/primary_text_field.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../cubit/profile_cubit.dart';
import 'package:pghive/core/widgets/honeycomb_background.dart';
import '../../domain/models/profile_model.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _mobileController;
  late TextEditingController _photoUrlController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    final profile = context.read<ProfileCubit>().state;
    _nameController = TextEditingController(text: profile.name);
    _emailController = TextEditingController(text: profile.email);
    _mobileController = TextEditingController(text: profile.mobile);
    _photoUrlController = TextEditingController(text: profile.photoUrl);
    _passwordController = TextEditingController(text: profile.password ?? '');

    _photoUrlController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _photoUrlController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        centerTitle: true,
      ),
      body: HoneyCombBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Profile Photo Edit
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor:
                          Theme.of(context).colorScheme.secondaryContainer,
                      backgroundImage: _photoUrlController.text.isNotEmpty &&
                              !_photoUrlController.text.contains('placeholder')
                          ? NetworkImage(_photoUrlController.text)
                          : null,
                      child: _photoUrlController.text.isEmpty ||
                              _photoUrlController.text.contains('placeholder')
                          ? Icon(
                              Icons.person,
                              size: 50,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSecondaryContainer,
                            )
                          : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Theme.of(context).scaffoldBackgroundColor,
                            width: 3,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.camera_alt,
                            color: Theme.of(context).colorScheme.onPrimary,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              PrimaryTextField(
                controller: _nameController,
                labelText: 'Full Name',
                hintText: 'Enter your full name',
                prefixIcon: Icons.person_outline,
              ),
              const SizedBox(height: 16),
              PrimaryTextField(
                controller: _emailController,
                labelText: 'Email Address',
                hintText: 'Enter your email',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              PrimaryTextField(
                controller: _mobileController,
                labelText: 'Mobile Number',
                hintText: 'Enter your mobile number',
                prefixIcon: Icons.phone_android_outlined,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              PrimaryTextField(
                controller: _photoUrlController,
                labelText: 'Photo URL',
                hintText: 'Enter image URL',
                prefixIcon: Icons.image_outlined,
              ),
              const SizedBox(height: 16),
              PrimaryTextField(
                controller: _passwordController,
                labelText: 'Password',
                hintText: 'Enter new password',
                prefixIcon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: 48),

              PrimaryButton(
                text: 'Save Changes',
                onPressed: () {
                  final updatedProfile = UserProfile(
                    name: _nameController.text,
                    email: _emailController.text,
                    mobile: _mobileController.text,
                    photoUrl: _photoUrlController.text,
                    password: _passwordController.text.isNotEmpty
                        ? _passwordController.text
                        : null,
                  );
                  context.read<ProfileCubit>().updateProfile(updatedProfile);
                  context.pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Profile updated successfully!'),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
