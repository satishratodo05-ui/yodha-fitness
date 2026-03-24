import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../../utils/constants.dart';
import '../../utils/validators.dart';
import '../level_selection/level_selection_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _weightController = TextEditingController();
  final _ageController = TextEditingController();
  final _heightController = TextEditingController();

  @override
  void dispose() {
    _weightController.dispose();
    _ageController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  Future<void> _handleContinue() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final authProvider = context.read<AuthProvider>();
    // final userProvider = context.read<UserProvider>();

    // Store profile data temporarily (will be saved with level selection)
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LevelSelectionScreen(
          name: authProvider.userName ?? '',
          mobile: authProvider.phoneNumber ?? '',
          weight: double.parse(_weightController.text.trim()),
          age: int.parse(_ageController.text.trim()),
          height: double.parse(_heightController.text.trim()),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Profile Setup'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppSpacing.lg),
                
                // Icon
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person_add_outlined,
                      size: 60,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                
                const SizedBox(height: AppSpacing.xl),
                
                // Title
                Text(
                  'Tell us about yourself',
                  style: AppTextStyles.headline1.copyWith(fontSize: 28),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'This helps us personalize your fitness journey',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                
                const SizedBox(height: AppSpacing.xxl),
                
                // Weight field
                CustomTextField(
                  label: 'Weight (kg)',
                  hint: 'Enter your weight',
                  controller: _weightController,
                  validator: Validators.validateWeight,
                  prefixIcon: Icons.monitor_weight_outlined,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,1}')),
                  ],
                ),
                
                const SizedBox(height: AppSpacing.lg),
                
                // Age field
                CustomTextField(
                  label: 'Age (years)',
                  hint: 'Enter your age',
                  controller: _ageController,
                  validator: Validators.validateAge,
                  prefixIcon: Icons.cake_outlined,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                ),
                
                const SizedBox(height: AppSpacing.lg),
                
                // Height field
                CustomTextField(
                  label: 'Height (cm)',
                  hint: 'Enter your height',
                  controller: _heightController,
                  validator: Validators.validateHeight,
                  prefixIcon: Icons.height_outlined,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,1}')),
                  ],
                ),
                
                const SizedBox(height: AppSpacing.xl),
                
                // Continue button
                Consumer<UserProvider>(
                  builder: (context, userProvider, child) {
                    return CustomButton(
                      text: 'Continue',
                      onPressed: _handleContinue,
                      isLoading: userProvider.isLoading,
                      icon: Icons.arrow_forward,
                    );
                  },
                ),
                
                const SizedBox(height: AppSpacing.lg),
                
                // Progress indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildProgressDot(true),
                    const SizedBox(width: AppSpacing.sm),
                    _buildProgressDot(false),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                const Center(
                  child: Text(
                    'Step 1 of 2',
                    style: AppTextStyles.caption,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressDot(bool isActive) {
    return Container(
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : AppColors.divider,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
