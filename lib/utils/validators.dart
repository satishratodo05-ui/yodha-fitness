class Validators {
  // Name validation
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }
    if (value.trim().length < 2) {
      return 'Name must be at least 2 characters';
    }
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
      return 'Name can only contain letters';
    }
    return null;
  }

  // Mobile number validation
  static String? validateMobile(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Mobile number is required';
    }
    if (!RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
      return 'Enter a valid 10-digit mobile number';
    }
    return null;
  }

  // OTP validation
  static String? validateOTP(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'OTP is required';
    }
    if (!RegExp(r'^[0-9]{6}$').hasMatch(value.trim())) {
      return 'Enter a valid 6-digit OTP';
    }
    return null;
  }

  // Weight validation (in kg)
  static String? validateWeight(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Weight is required';
    }
    final weight = double.tryParse(value.trim());
    if (weight == null) {
      return 'Enter a valid weight';
    }
    if (weight < 30 || weight > 300) {
      return 'Weight must be between 30 and 300 kg';
    }
    return null;
  }

  // Age validation
  static String? validateAge(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Age is required';
    }
    final age = int.tryParse(value.trim());
    if (age == null) {
      return 'Enter a valid age';
    }
    if (age < 13 || age > 100) {
      return 'Age must be between 13 and 100';
    }
    return null;
  }

  // Height validation (in cm)
  static String? validateHeight(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Height is required';
    }
    final height = double.tryParse(value.trim());
    if (height == null) {
      return 'Enter a valid height';
    }
    if (height < 100 || height > 250) {
      return 'Height must be between 100 and 250 cm';
    }
    return null;
  }

  // Calories validation
  static String? validateCalories(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // Optional field
    }
    final calories = int.tryParse(value.trim());
    if (calories == null) {
      return 'Enter a valid number';
    }
    if (calories < 0 || calories > 10000) {
      return 'Calories must be between 0 and 10000';
    }
    return null;
  }

  // Water intake validation (in ml)
  static String? validateWater(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // Optional field
    }
    final water = int.tryParse(value.trim());
    if (water == null) {
      return 'Enter a valid number';
    }
    if (water < 0 || water > 10000) {
      return 'Water intake must be between 0 and 10000 ml';
    }
    return null;
  }

  // Steps validation
  static String? validateSteps(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // Optional field
    }
    final steps = int.tryParse(value.trim());
    if (steps == null) {
      return 'Enter a valid number';
    }
    if (steps < 0 || steps > 100000) {
      return 'Steps must be between 0 and 100000';
    }
    return null;
  }

  // PR weight validation (for bench, squat, deadlift)
  static String? validatePRWeight(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Weight is required';
    }
    final weight = double.tryParse(value.trim());
    if (weight == null) {
      return 'Enter a valid weight';
    }
    if (weight < 0 || weight > 500) {
      return 'Weight must be between 0 and 500 kg';
    }
    return null;
  }
}
