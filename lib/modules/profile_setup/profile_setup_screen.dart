import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';

// Assuming these are your local imports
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
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    
    // Parse values before navigating
    final weight = double.tryParse(_weightController.text.trim()) ?? 0.0;
    final age = int.tryParse(_ageController.text.trim()) ?? 0;
    final height = double.tryParse(_heightController.text.trim()) ?? 0.0;

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LevelSelectionScreen(
          name: authProvider.userName ?? '',
          mobile: authProvider.phoneNumber ?? '',
          weight: weight,
          age: age,
          height: height,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(175, 82, 1, 1), // Changed to black to match the dark theme
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'PROFILE SETUP', 
          style: TextStyle(
            color: Color.fromARGB(255, 18, 17, 17), // Completely opposite to dark background
            fontWeight: FontWeight.w900, 
            letterSpacing: 2
          )
        ),
      ),
      body: Stack(
        children: [
          // 1. New Background Image Layer
          Positioned.fill(
            child: Image.asset(
              'assets/images/dark_gym.png', // Ensure you save the uploaded image with this name in your assets folder
              fit: BoxFit.cover,
            ),
          ),
          
          // 2. Gradient Overlay for Readability
          // Transparent at the top to see the neon lights, darker at the bottom for the form
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.2), 
                    Colors.black.withValues(alpha: 0.6),
                    Colors.black.withValues(alpha: 0.85),
                  ],
                ),
              ),
            ),
          ),
          
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    _buildHeaderIcon(),
                    const SizedBox(height: AppSpacing.xl),
                    _buildTitleSection(),
                    const SizedBox(height: AppSpacing.xxl),
                    _buildFormFields(),
                    const SizedBox(height: AppSpacing.xl),
                    _buildSubmitButton(),
                    const SizedBox(height: AppSpacing.lg),
                    _buildStepIndicator(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon() {
    return Center(
      child: FadeInDown(
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1), // Brightened for contrast
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withValues(alpha: 0.4), width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.1),
                blurRadius: 20,
                spreadRadius: 2,
              )
            ]
          ),
          child: const Icon(
            Icons.person_add_rounded,
            size: 60,
            color: Colors.white, // Forced white to pop against the red/dark bg
          ),
        ),
      ),
    );
  }

  Widget _buildTitleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeInLeft(
          child: Text(
            'PERSONAL INFO',
            // Forced white color for stark contrast
            style: AppTextStyles.headline1.copyWith(
              fontSize: 28, 
              letterSpacing: -1, 
              color: Colors.white
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        FadeInLeft(
          delay: const Duration(milliseconds: 100),
          child: Text(
            'Let\'s build your profile to personalize your experience.',
            // Light grey/white for secondary text
            style: AppTextStyles.body.copyWith(color: Colors.white70),
          ),
        ),
      ],
    );
  }

  Widget _buildFormFields() {
    return Column(
      children: [
        FadeInUp(
          delay: const Duration(milliseconds: 200),
          child: CustomTextField(
            label: 'Weight (kg)',
            hint: 'Current weight',
            controller: _weightController,
            validator: Validators.validateWeight,
            prefixIcon: Icons.monitor_weight_rounded,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,1}'))],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        FadeInUp(
          delay: const Duration(milliseconds: 300),
          child: CustomTextField(
            label: 'Age (years)',
            hint: 'How old are you?',
            controller: _ageController,
            validator: Validators.validateAge,
            prefixIcon: Icons.cake_rounded,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        FadeInUp(
          delay: const Duration(milliseconds: 400),
          child: CustomTextField(
            label: 'Height (cm)',
            hint: 'Total height',
            controller: _heightController,
            validator: Validators.validateHeight,
            prefixIcon: Icons.straighten_rounded,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,1}'))],
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return FadeInUp(
      delay: const Duration(milliseconds: 500),
      child: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          return CustomButton(
            text: 'Continue',
            onPressed: _handleContinue,
            isLoading: userProvider.isLoading,
            icon: Icons.arrow_forward_rounded,
          );
        },
      ),
    );
  }

  Widget _buildStepIndicator() {
    return FadeInUp(
      delay: const Duration(milliseconds: 600),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildProgressDot(true),
              const SizedBox(width: AppSpacing.sm),
              _buildProgressDot(false),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Center(
            // Forced light text color for visibility
            child: Text('Step 1 of 2', style: AppTextStyles.caption.copyWith(color: Colors.white70)),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressDot(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.white : Colors.white38, // White dot for active, dim white for inactive
        borderRadius: BorderRadius.circular(4),
        boxShadow: isActive ? [
          BoxShadow(color: Colors.white.withValues(alpha: 0.4), blurRadius: 4)
        ] : null,
      ),
    );
  }
}