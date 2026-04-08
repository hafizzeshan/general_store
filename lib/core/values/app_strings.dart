class AppStrings {
  AppStrings._();

  // App
  static const String appName = 'G STORE';

  // Splash
  static const String splashTagline = 'Your One-Stop General Store';
  static const String splashDescription =
      'Quality products at your fingertips.\nFrom essentials to everyday needs — all in one place.';

  // Auth
  static const String signIn = 'Sign In';
  static const String signUp = 'Sign Up';
  static const String signInSubtitle = 'Enter your credentials to continue';
  static const String storeId = 'Store ID';
  static const String employeeId = 'Employee ID';
  static const String enterStoreId = 'Please enter your Store ID';
  static const String enterEmployeeId = 'Please enter your Employee ID';
  static const String createAccount = 'Create Account';
  static const String joinApp = 'Join G Store and start exploring';
  static const String welcomeBack = 'Welcome Back';
  static const String emailAddress = 'Email Address';
  static const String password = 'Password';
  static const String fullName = 'Full Name';
  static const String phoneNumber = 'Phone Number';
  static const String forgotPassword = 'Forgot Password?';
  static const String dontHaveAccount = "Don't have an account? ";
  static const String alreadyHaveAccount = 'Already have an account? ';
  static const String resetPassword = 'Reset Password';
  static const String resetPasswordSubtitle = 'Enter your email to receive a reset link';
  static const String backToSignIn = 'Back to Sign In';

  // Validation Messages
  static const String error = 'Error';
  static const String success = 'Success';
  static const String unexpectedError = 'An unexpected error occurred';
  static const String welcomeBackMessage = 'Welcome back!';
  static const String enterEmail = 'Please enter your email';
  static const String enterValidEmail = 'Please enter a valid email address';
  static const String enterPassword = 'Please enter your password';
  static const String passwordMinLength6 = 'Password must be at least 6 characters';
  static const String passwordMinLength8 = 'Password must be at least 8 characters';
  static const String accountCreatedSuccess = 'Account created successfully!';
  static const String enterFullName = 'Please enter your full name';
  static const String nameMaxLength15 = 'Name must be 15 characters or less';
  static const String nameLettersSpacesOnly = 'Name can only contain letters and spaces';
  static const String enterPhoneNumber = 'Please enter your phone number';
  static const String phoneNumberMaxLength11 = 'Phone number must be 11 digits or less';
  static const String phoneNumberDigitsOnly = 'Phone number can only contain digits';

  // Forgot Password
  static const String sendOtp = 'Send OTP';
  static const String otpSent = 'OTP sent to';
  static const String otpSendFailed = 'Failed to send OTP';
  static const String resetPasswordSubtitleOtp = 'Enter your Employee ID to receive an OTP';

  // OTP Verification
  static const String verifyEmail = 'Verify Email';
  static const String otpSentTo = 'We sent a verification code to';
  static const String enterOtp = 'Enter OTP';
  static const String verify = 'Verify';
  static const String resendOtp = 'Resend OTP';
  static const String didntReceiveOtp = "Didn't receive the code?";
  static const String otpResent = 'OTP resent successfully';
  static const String otpResendFailed = 'Failed to resend OTP';
  static const String enterValidOtp = 'Please enter a valid 4-digit OTP';
  static const String emailVerified = 'Email verified successfully';
  static const String verificationFailed = 'Verification failed';
  static const String resendIn = 'Resend in';

  // Reset Password
  static const String enterNewPassword = 'Enter your new password below';
  static const String newPassword = 'New Password';
  static const String confirmPassword = 'Confirm Password';
  static const String passwordsDoNotMatch = 'Passwords do not match';
  static const String passwordResetSuccess = 'Password reset successfully!';
  static const String passwordResetFailed = 'Failed to reset password';

  // General
  static const String loading = 'Loading...';
  static const String cancel = 'Cancel';
  static const String ok = 'OK';
  static const String done = 'Done';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String add = 'Add';
  static const String search = 'Search';
  static const String noData = 'No data found';
  static const String retry = 'Retry';
  static const String confirm = 'Confirm';
  static const String yes = 'Yes';
  static const String no = 'No';

  // Home / Dashboard
  static const String home = 'Home';
  static const String dashboard = 'Dashboard';
  static const String totalRiders = 'Total Riders';
  static const String totalItems = 'Total Items';
  static const String recentActivity = 'Recent Activity';
  static const String quickActions = 'Quick Actions';
  static const String viewAll = 'View All';
  static const String welcome = 'Welcome';

  // Profile
  static const String profile = 'Profile';
  static const String editProfile = 'Edit Profile';
  static const String updateProfile = 'Update Profile';
  static const String profileUpdated = 'Profile updated successfully';
  static const String profileUpdateFailed = 'Failed to update profile';
  static const String location = 'Location';
  static const String bio = 'Bio';
  static const String dateOfBirth = 'Date of Birth';
  static const String changePassword = 'Change Password';
  static const String currentPassword = 'Current Password';
  static const String passwordChanged = 'Password changed successfully';
  static const String passwordChangeFailed = 'Failed to change password';
  static const String logout = 'Logout';
  static const String logoutConfirm = 'Are you sure you want to logout?';
  static const String verifyEmailFirst = 'Please verify your email first';
  static const String addEmailFirst = 'Please add your email address first';
  static const String emailNotVerified = 'Email not verified';
  static const String emailVerifiedLabel = 'Email verified';
  static const String tapToVerify = 'Tap to verify';
  static const String verificationSent = 'Verification code sent to your email';

  // Riders
  static const String riders = 'Riders';
  static const String addRider = 'Add Rider';
  static const String editRider = 'Edit Rider';
  static const String riderName = 'Rider Name';
  static const String riderCreated = 'Rider created successfully';
  static const String riderUpdated = 'Rider updated successfully';
  static const String riderDeleted = 'Rider deleted successfully';
  static const String deleteRiderConfirm = 'Are you sure you want to delete this rider?';
  static const String noRiders = 'No riders yet';
  static const String noRidersSubtitle = 'Tap + to add your first rider';

  // Purchase Items
  static const String purchaseItems = 'Purchase Items';
  static const String addItem = 'Add Item';
  static const String editItem = 'Edit Item';
  static const String itemName = 'Item Name';
  static const String itemCode = 'Item Code';
  static const String barcode = 'Barcode';
  static const String category = 'Category';
  static const String brand = 'Brand';
  static const String quantity = 'Quantity';
  static const String unit = 'Unit';
  static const String unitSize = 'Unit Size';
  static const String unitPrice = 'Unit Price';
  static const String costPrice = 'Cost Price';
  static const String totalPrice = 'Total Price';
  static const String purchaseDate = 'Purchase Date';
  static const String expiryDate = 'Expiry Date';
  static const String batchNumber = 'Batch Number';
  static const String supplierName = 'Supplier Name';
  static const String supplierContact = 'Supplier Contact';
  static const String status = 'Status';
  static const String paymentStatus = 'Payment Status';
  static const String notes = 'Notes';
  static const String selectRider = 'Select Rider';
  static const String itemCreated = 'Item created successfully';
  static const String itemUpdated = 'Item updated successfully';
  static const String itemDeleted = 'Item deleted successfully';
  static const String deleteItemConfirm = 'Are you sure you want to delete this item?';
  static const String noItems = 'No purchase items yet';
  static const String noItemsSubtitle = 'Tap + to add your first item';
  static const String allRiders = 'All Riders';

  // Employee ID Validation
  static const String employeeIdRequired = 'Employee ID is required';
  static const String employeeIdMaxLength = 'Employee ID must be 10 characters or less';
  static const String employeeIdFormat = 'Must include a letter, digit, and special character';
}
