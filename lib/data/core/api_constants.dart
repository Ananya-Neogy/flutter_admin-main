import '../../common/constants/AppKeys.dart';

class ApiConstants {
  ApiConstants._();
  ////------------------------ Hyla Api ------------------------------------
  static String baseUrl = AppEnvAndCredentials.loadApiUrl();
  static String socketBaseUrl = AppEnvAndCredentials.loadSocketUrl();
  static String accessToken = '';

  // Login & Register APIs
  static const String signIn = "api/signin";
  static const String register = "api/signup";
  static const String googleLogin = "api/google-login";
  static const String signUp = "api/signup";
  static const String signOut = "api/signout";
  static const String forgotPassword = "api/forget-password";
  static const String resetPassword = "api/reset-password";
  static const String updatePassword = "api/update-password";
  static const String verifyOtp = "api/verify-otp";
  static const String validateOtp = "api/validate-otp";
  static const String healthChecker = "api/healthchecker";

  // Header APIs
  static const String generalSettingsDetails = "api/general-settings/details";
  static const String userProfileDetails =
      "api/users/app/profile-details?user_id=";

  // Complete Profile APIs
  static const String countryList = "api/countrylist";
  static const String profileComplete = "api/users/profile-complete";
  static const String frontCategories = "api/front/categories";

  // Footer APIs
  static const String newsletterSubscriptionCreate =
      "api/front/newsletter-subscription/create";

  // Home APIs
  static const String homeBannerList = "api/front/home-banner/list";
  static const String aboutUs = "api/front/about-us";
  static const String howToParticipate = "api/front/how-to-participate";
  static const String activityTypesList = "api/front/activity-types/list";
  static const String eventsActivityWise = "api/front/events-activitywise";
  static const String testimonials = "api/front/testimonials";
  static const String faqCategoriesList = "api/front/faq-categories/list";
  static const String faq = "api/front/faq";
  static const String updateDeviceToken = "api/users/update-devicetoken";

  // About Us APIs
  static const String testimonialsAbout = "api/front/testimonials";

  // Events APIs
  static const String eventsList = "api/front/events/list";
  static const String eventsDetails = "api/front/events/details";
  static const String relatedEvents = "api/front/events/related";
  static const String eventType = "api/front/event-type/list";

  // Event Checkout APIs
  static const String checkout = "api/front/checkout";
  static const String eventRegistrationCreate =
      "api/front/event-registration/team-create";
  static const String checkEligibility =
      "api/front/event-registration/event-registration-eligibility";
static const String eventRegistrationCreateForThirdParty =
      "api/front/event-registration/create";
  // Contact Us APIs
  static const String enquiryCreate = "api/front/enquiry/create";

  // Currency Api
  static const String currencyType = "api/currency";

  // Feeds APIs
  static const String postsCreate = "api/posts/create";

  static const String promotionalEventCreate =
      "api/front/promotional-event/create";
  static const String promotionalEventUpdate =
      "api/front/promotional-event/update";
  static const String allUserTimeline = "api/posts/allUserTimeline";
  static const String singleUserTimeLine = "api/posts/singleUserTimeline";
  static const String postsUpdate = "api/posts/update";
  static const String postsDelete = "api/posts/delete";
  static const String postsReport = "api/report";
  static const String savePost = "api/posts/savepost";
  static const String reactionLists = "api/posts/reaction/lists";
  static const String allReactions = "api/all-reactions";
  static const String reactionDelete = "api/posts/reaction/delete";
  static const String reactionCreate = "api/posts/reaction/create";
  static const String reactionUpdate = "api/posts/reaction/update";
  static const String commentCreate = "api/posts/comment/create";
  static const String commentUpdate = "api/posts/comment/update";
  static const String commentDelete = "api/posts/comment/delete";
  static const String commentList = "api/posts/comment/lists";
  static const String commentReactionUpdate =
      "api/posts/comment/reaction/update";
  static const String commentReactionDelete =
      "api/posts/comment/reaction/delete";
  static const String commentReactionCreate =
      "api/posts/comment/reaction/create";
  static const String commentReactionLists = "api/posts/comment/reaction/lists";

  // Connection APIs
  static const String userConnections = "api/connections/user-connections";
  static const String sentConnectionRequest =
      "api/connections/sent-connection-requests";
  static const String newConnectionRequest =
      "api/connections/new-connection-request";
  static const String suggestedConnection =
      "api/connections/suggested-connection";
  static const String sendFriendRequest =
      "api/connections/send-connection-request";
  static const String cancelFriendRequest =
      "api/connections/cancel-connection-request";
  static const String unfollowConnection =
      "api/connections/unfollow-connection";
  static const String followConnection = "api/connections/follow-connection";
  static const String deleteConnectionRequest =
      "api/connections/delete-connection-request";
  static const String blockConnection = "api/connections/block-connection";
  static const String reportConnection = "api/connections/report-connection";
  static const String removeConnection = "api/connections/unfriend-connection";
  static const String acceptRequest =
      "api/connections/accept-connection-request";

  // Pages APIs
  static const String pageTypeList = "api/front/page-type/list";
  static const String myPageList = "api/pages/list";
  static const String pagesUpdate = "api/pages/update";
  static const String pagesCreate = "api/pages/create";
  static const String pagesDetails = "api/pages/details?page_id=";
  static const String pageDelete = "api/pages/delete";

  // Notifications APIs
  static const String notificationList = "api/notification/list";

  // Team Event
  static const String createTeamEvent = "api/front/team-events/create";
  static const String updateTeamEvent = 'api/front/team-events/update';

  // Chat APIs
  static const String chatRoomList = "api/chatroom/list";
  static const String chatRoomSearch = "api/chatroom/list?search_keyword=";
  static const String chatList = "api/chat/list?room_id=";
  static const String chatSend = "api/chat/create";

  // Profile APIs
  static const String templateList = "api/front/template/list";
  static const String certificateCreate = "api/front/certificate/create";
  static const String certificateUpdate = "api/front/certificate/update";
  static const String certificateList = "api/front/certificate/list";
  static const String flyerCreate = "api/front/flyer/create";
  static const String flyerUpdate = "api/front/flyer/update";
  static const String flyerList = "api/front/flyer/list";
  static const String achivementDelete =
      "api/front/achievement/delete?achievement_id=";
  static const String promotionalEventDelete =
      "api/front/promotional-event/delete";
  static const String promotionalEventDetails =
      "api/front/promotional-event/details";
  static const String promotionalEventList = "api/front/promotional-event/list";
  static const String eventsCreate = "api/front/events/create";
  static const String eventsUpdate = "api/front/events/update";
// user profile
  static const String profilePhotoDelete = "api/users/delete-photo";
  static const String profilePhotoUpdate = "api/users/update-profile";
  static const String getAllFriendCount = "api/all/count";
  static const String pagelist = "api/users/profile-details";
  static const String myCertificateFlayers =
      "api/front/event-registration/register-event-flyer-certificate?";
  //membership
  static const String membershipList = "api/front/membership/list";
  static const String membershipDetails = "api/front/user-subscription/details";
  static const String membershipCreate = "api/front/user-subscription/create";

  // Activity APIs
  static const String activityTypeList = "api/front/activity-types/list";
  static const String activityList = "api/front/fit-activity/list";
  static const String activityupdate = "api/front/fit-activity/update";
  static const String activityCreate = "api/front/fit-activity/create";
  static const String statistics = "api/front/fit-activity/statistics/list";
  static const String statisticsDetails =
      "api/front/fit-activity/statistics/details";

  static const String notificationMessageCount =
      'api/notification/message/count';
}
