import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_text_field.dart';
import 'home_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  String _birthday = 'June 15, 2000';
  String _gender = 'Female';

  Future<void> _pickBirthday() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 6, 15),
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _birthday = '${picked.month}/${picked.day}/${picked.year}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create account')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Row(
            children: [
              Expanded(child: CustomTextField(hintText: 'First name')),
              SizedBox(width: 10),
              Expanded(child: CustomTextField(hintText: 'Last name')),
            ],
          ),
          const SizedBox(height: 12),
          const CustomTextField(hintText: 'Mobile number or email'),
          const SizedBox(height: 14),

          // Birthday Picker UI
          const Text(
            'Birthday',
            style: TextStyle(color: AppColors.secondaryText, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          InkWell(
            onTap: _pickBirthday,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.divider),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_birthday),
                  const Icon(Icons.calendar_today, size: 18, color: AppColors.secondaryText),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Gender Radio Buttons
          const Text(
            'Gender',
            style: TextStyle(color: AppColors.secondaryText, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Row(
            children: ['Female', 'Male', 'Custom'].map((g) {
              final selected = _gender == g;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: g == 'Custom' ? 0 : 8),
                  child: InkWell(
                    onTap: () => setState(() => _gender = g),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                      decoration: BoxDecoration(
                        color: AppColors.cardWhite,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: selected ? AppColors.primaryBlue : AppColors.divider,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(g, style: const TextStyle(fontSize: 13)),
                          Icon(
                            selected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            size: 18,
                            color: selected
                                ? AppColors.primaryBlue
                                : AppColors.secondaryText,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),

          const CustomTextField(hintText: 'Password', obscureText: true),
          const SizedBox(height: 20),

          SizedBox(
            height: 46,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
              ),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                  (_) => false,
                );
              },
              child: const Text(
                'Sign Up',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Already have an account?',
              style: TextStyle(color: AppColors.primaryBlue),
            ),
          ),
        ],
      ),
    );
  }
}
