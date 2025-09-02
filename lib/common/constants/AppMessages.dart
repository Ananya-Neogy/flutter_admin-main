import 'package:wizard/common/constants/strings.dart';

class AppMessages {
  AppMessages._();
  static const String dobRequired = "Please select your date of birth";
  static const String stateRequired = "Please select your state";
  static const String stateRequiredHin = "Please select your state";
  static const String selectProperLaundryServiceTxt =
      'Please select service types';
  static const String cityRequired = "Please select your city";
  static const String cityRequiredHin = "Please select your city";
  static const String pinCodeNotFoundTxt =
      "Please select address with pin code from map";
  static const String pinRequired = "Please enter your pincode";
  static const String accountNotApproved = "Your account is not approved";
  static const String checkingAddressForPickupDelivery =
      "Please wait we are checking your address for pickup and delivery";
  static const String pickupNotAvailable =
      'Pickup service is not available in this pin code';
  static const String deliveryNotAvailable =
      'Delivery service is not available in this pin code';
  static const String selectDateForPickup = "Please select pickup date";
  static const String copyCouponCode = "Coupon code copied";
  static const String defaultAddressNotRemove = "Please delete another address";
  static const String defaultAddressCannotRemove =
      "You cannot remove default address";
  static const String houseNoRequired = "Please enter your house number";
  static const String landmarkRequired = "Please enter your landmark";
  static const String logoutTxt = 'You are Successfully Logout';
  static const String logoutConfirmTxt =
      'You will logout from all connected devices';
  static const String noInternet =
      'Please check your internet connection and try again.';
  static const String requireOtp = 'Please enter OTP and try again.';
  static const String requireOtpHin = 'Please enter OTP and try again.';

  static const String message = "Message";

  static const String done = "Done";
  static const String noAddressTxt = "No address found";
  static const String cashPaymentTxt = "Cash";
  static const String warning = "Warning";
  static const String quitFromApptxt = 'Quit from App';
  static const String tnc1Order =
      "During checkout, you are accepting Hyla Wallet";
  static const String inputFieldRequired = "Field can't be empty";
  static const String name = 'Name';
  static const String cashOnDeliveryTxt = "Cash on delivery";
  static const String language = 'Language';
  static const String decline = 'Decline';
  static const String ok = 'OK';
  static const String workspaceContent = '₹';
  static const String continues = 'Continue';
  static const String enterName = 'Enter your full name here';
  static const String cancel = 'Cancel';
  static const String details = 'Details';
  static const String accept = 'Accept';
  static const String confirm = 'Confirm';
  static const String exitMsg = "Do you want to exit from Hyla Wallet ?";
  static const String cancelBtnMsg = "Cancel";
  static const String orderCancelCnfTxt = "Do you want to cancel the order ?";
  static const String exitBtnExt = "Exit";
  static const String emailAddress = "Email Address";
  static const String emailRequired = "Please enter a valid email id";
  static const String informationReq =
      "Please upload all required document before continue";
  static const String address = "Address";
  static const String facebookTaggedMessage =
      "You are sending a message outside the 7 days messaging window. Facebook requires a tag to be added to this message. Select one of the following tag to send the message";
  static const String templateMsgError =
      "Template message can only send in whatsapp channel";

  static const String enterAddressHere = "Enter your address here";
  static const String enterValidRefInfo =
      "Please enter valid reference information";
  static const String enterValidBankInfo =
      "Please enter valid bank information";
  static const String enterValidPayslip =
      "Please enter valid payslip information";
  static const String enterValidOthersDocs =
      "Please enter valid other document information";
  static const String mobNum = "Mobile Number";
  static const String noOrderTxt = "No order found";
  static const String mobRequired = "Please enter your mobile number";
  static const String enterValidMobNo = "Please enter a valid mobile number";
  static const String mobEnterHere = "Enter your mobile number here";
  static const String passwordRequired = "Please enter your password";
  static const String noImageCapture = "No image captured";
  static const String deleteAcDialogTitle = "Delete Account?";
  static const String incomeDetailsReq = "Enter your valid income details";
  static const String emailOrPhoneRequired =
      "Please enter your email address or phone number.";
  static const String deleteAcDialogContent =
      "If you delete your account, you will lose all your data and you will not be able to recover anything in the future.";

  static const String somethingWentWrong =
      'Something went wrong. Please try again.';
  static const String noDataTryAgain =
      "Couldn't found any data\nPlease try again";
  static const String noDataFound = "No data found";
  static const String updateDescTxt =
      '${Strings.appName} recommends that you update to the latest version to get updated features. You can keep using this app while downloading the update.';
  static const String feedbackTxt =
      'We work super hard to serve you better and would love to know what is your experience. Please give your valuable feedback.';
  static const String reviewTxt =
      'Mind giving us a 5 Start rating on Google Play Store';

  /*--------------------------------- PERMISSION -----------------------------------------------*/
  static const String requireNotificationPermissionTitle =
      '${Strings.appName} \nNotification Permission';
  static const String requireBasicNotificationPermissionDescription =
      "Turn on push Notifications?\nWe'll make sure you don't miss out on anything. Push notifications may include call alerts, sound, and icon badges. These can be configured in settings.";
  static const String requireStoragePermission =
      'This is mandatory permission for us to save screenshots, video, and audio call recordings in device storage';
  static const String requireCameraPermission =
      'Camera permission is required to scan QR code, video call and recording';
  static const String requireMicrophonePermission =
      'Microphone permission is required for audio and video calls and audio recording';
  static const String requireMediaLocPermission =
      'This permission is required to save screenshots and video call recordings in the device gallery';

  static const String tnc1 = 'By logging in, you are accepting Laundry King';
  static const String tnc2 = 'Terms & Condition';
  static const String agreementDecline =
      "Please accept the Terms of Service. Without accepting terms, you can not use the app.";

  static const String needSomePermission =
      'We need some permissions to give\nyou the best experience';
  static const String camera = 'Camera';
  static const String storage = 'Storage';
  static const String microphone = 'Microphone';

  // HYLA
  static const String billPaymentPendingWarning =
      "If a customer is not able to pay the due amount within 5 days (can be set from the Super Admin panel), then their account will be temporarily blocked and an interest will be added (managed from Super Admin). Based on the interest added, the billing due amount will be increased.";
  static const String acBlockedWarning =
      "You account is be temporarily blocked and an 5% of interest will be added. Based on the interest added, the billing due amount will be increased.\n NB: They need to pay the amount (conversion amount) which they have converted for miles from ANG/USD, even if the current conversion is lower / increased.";
  // HYLA Authentication pages text
  ////------- sign in pages text------------
  static const String helloText = 'Hello there !';
  static const String welcomeText = 'WELCOME BACK';
  static const String enterEmailId = 'Email';
  static const String enterPassword = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String forgotPassword = 'Forgot password ?';
  static const String signIn = 'Sign In';
  static const String withPhoneNumber = 'Phone Number';
  static const String createNewAccount = 'Don’t have an account? ';
  static const String signUp = 'Sign up';
  static const String notHaveAccout = 'Don’t have an account? ';
  static const String haveAccout = 'Already have an account?  ';
  static const String haveId = 'Do You have tracking ID?  ';
  static const String trackHere = 'Track Here';
  static const String createYourAc = 'Create your \nAccount';
  static const String preSignUpScreenMessage = "Let’s you in";
  static const String genderIsRequired = "Gender is Required";
  static const String pickUpLocation = "Pickup Location";
  static const String searchFieldText = "Search";
  static const String searchFieldRecentText = "Recent";

  //////-------- sign up pages text ------
  static const String signupDescription =
      'Please complete fields for new account';
  static const String agreedText = "I agree with";
  static const String termsConditionText = ' Terms and Condition';
  static const String enterConfirmPasswordTxt = ' enter new password';

  ///----- Login with phone number --------
  static const String yourPhoneNumber = "Your Phone Number";
  static const String phoneNumber = "Phone Number";
  static const String phoneNumberDescription =
      "Enter your mobile number to register an \naccount";
  static const String ageRequireTxt = "* Minimum age 16 years";
  static const String mobileNumber = "Mobile Number";
  static const String telNumber = "Telephone number";

  ///-------- wallet Tab -----------------------------------------------
  static const String hylaWallet = 'Hyla Wallet';
  static const String appName = 'HYLA';
  static const String validity = "Validity";
  static const String balance = 'Balance';
  static const String maxLimit = 'Max Limit';
  static const String limitIncrease = "Limit Increase";
  static const String limitIncreaseText = "Processing your request";
  static const String bundleQuantityReq =
      "Select a bundle and quantity to buy miles";
  static const String operations = "Operations";
  static const String purchaseDetails = "Purchase Details";

  ///------ profile Tab ---------------------------------------------------
  static const String yourProfile = "Your Profile";
  static const String account = "Account";
  static const String referAndEarn = "Refer & Earn";
  static const String moreSettings = "More Settings";
  static const String termsAndConditionSlug = "terms-conditions-hyla";
  static const String privacyPolicySlug = "privacy-policy";
  //---Accounts Section(profile Tab)
  static const String changePersonalProfile = "Change Personal Profile";
  static const String changeEmailAddress = "Change Email Address";
  static const String changePassword = "Change Password";
  static const String editDocuments = "Edit Documents";
  ////-- More settings section(profile Tab)
  static const String accountsSecurity = "Account Security";
  static const String contactSupport = "Contact Support";
  static const String helpAndPrivacy = "Help and Privacy";
  //-- Buttons text(profile Tab)
  static const String logOut = "Log out";
  static const String deleteAccount = "Delete Account";
  static const String signInWithPhoneNumber = "Sign in with phone number";
  static const String signInWithPassword = "Sign in with password";
  static const String trackShippingHere = "Track Shipping Here";
  static const String continuetxt = "Continue";

  /// --------------------------------- ///
  static const String welcomeScreenMessage =
      "The best taxi booking app of the century to make your day great!";
  static const String welcomeScreenMessageTwo = "Welcome to   👋";
  static const String welcomeScreenMessageThree = "Manuever";

  // Onboarding Text
  static const String onboardingTextOne =
      "Best app for shipping and delivery in this country";
  static const String onboardingTextTwo =
      "You are our priority, Shipping fast, easy and safe";
  static const String onboardingTextThree =
      "Welcome to Manuever and enjoy our service";

  //User Type Screen
  static const String userTypeHeading = "What role do you have?";
  static const String userTypeText =
      "To start your project we need to customise your preferences. Please, select your user type. To start your project we need to customise your preferences. Please, select your user type. To start your project we need to customise your preferences. Please, select your user type.";
  static const String userTypeTypeSelectedText =
      'The person who runs a group discussion or focus group discussion who runs a group discussion or focus group discussion..';

  // Login Screen
  static const String loginTextOne = "Login to your";
  static const String loginTextTwo = "Account";
  static const String rememberText = "Remember me";
  static const String forgotPasswordText = "Forgot the password?";

  // Forgot Password Screen
  static const String forgotPasswordScreenTextMessage =
      'Select which contact details should we use to reset your password';

  //booking page-------------

  static const String noActiveBookingMsg = 'You have no active taxi booking';
  static const String noActiveBookingMsg2 =
      '''You don't have an active taxi booking at this time''';

  // Searching Page Text
  static const String searchClearAllText = "Clear All";
  static const String noResultHeadingText = "Not Found";
  static const String noResultText =
      "Sorry, the keyword you entered cannot be found, please check again or search with another keyword.";

  // Direction page text
  static const String directionPageHeadingtext = 'Select Address';
  static const String pickUpLocationtext = 'Pickup location';
  static const String dropOffLocationtext = 'Drop off location';
  static const String chooseLocationText = 'Distance';
  static const String currentLocationText = 'My Current Location';
  static const String destinationLocationText = 'Soft Bank Buildings';
  static const String destinationLocationSubmitText = 'Continue';

  // Searching For Driver Page
  static const String searchinfForDriverText = 'Searching for Driver';
  static const String searchinfForDriverSearchText = 'Searching...';
  static const String searchinfForDriverWaitingText =
      'This may take a few minutes';

  // Driver Finding Page
  static const String driverArrivingPage = 'Driver is Arriving...';

  // Cancel Taxi Page
  static const String cancelTaxiHeadingText =
      'Please select the reason for cancellation:';
  static const String deleteACSubBodytxt =
      '''Please read how account deletion will affect.
Deleting your account removes personal information our database. Your email becomes permanently deleted and same email can be use to register a new account''';
  static const String deleteACBodytxt = '''Are you sure you want to
Delete account? ''';
  static const String lorem =
      '''Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.''';

  // Address Page
  static const String addNewAddressText = 'Add New Address';

  // Add New Address
  static const String addNewAddressHeadingText = 'Address Details';

  // Shipping page button text
  static const String startBooking = "Start Booking";
  static const String shippingDetailsHeading = "Add shipment details";
  static const String shipmentHeading = "Shipment type";
  static const String shipmentCalculateButtonText = "Calculate";
  static const String unauthorizedTxt = "Unauthorized access token";
  // Package Page text
  static const String addPackageText =
      "Will the new package have the same delivery location?";
}
