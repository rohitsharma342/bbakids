class Validators {
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    
    // Remove any non-digit characters
    String cleaned = value.replaceAll(RegExp(r'[^0-9]'), '');
    
    // Check if it's a valid Indian phone number
    if (cleaned.length == 10 && cleaned.startsWith(RegExp(r'[6-9]'))) {
      return null;
    } else if (cleaned.length == 12 && cleaned.startsWith('91')) {
      String phoneNumber = cleaned.substring(2);
      if (phoneNumber.startsWith(RegExp(r'[6-9]'))) {
        return null;
      }
    }
    
    return 'Please enter a valid Indian phone number';
  }
  
  static String? validateOTP(String? value) {
    if (value == null || value.isEmpty) {
      return 'OTP is required';
    }
    
    if (value.length != 6) {
      return 'OTP must be 6 digits';
    }
    
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'OTP must contain only numbers';
    }
    
    return null;
  }
  
  static String? validateChildName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Child name is required';
    }
    
    if (value.trim().length < 2) {
      return 'Name must be at least 2 characters';
    }
    
    if (value.trim().length > 50) {
      return 'Name must be less than 50 characters';
    }
    
    return null;
  }
}