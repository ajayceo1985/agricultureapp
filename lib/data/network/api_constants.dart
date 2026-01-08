class ApiConstants {
  ///-------------------Live server-----------------------
  // static const String _baseUrl = "https://app.lazygarden.net";
  // static const String imageUrl = "https://app.lazygarden.net/images/";
  // static const String socketUrl = "https://app.lazygarden.net/";

  ///-----------------------company Server----------------------

  static const String _baseUrl = "http://49.13.229.136:6041";
  static const String imageUrl = "http://49.13.229.136:6041/images/";
  static const String socketUrl = "http://49.13.229.136:6041/";
  // https://app.lazygarden.net/api
  // static const String _baseUrl = "http://192.168.1.238:7777";
  // static const String imageUrl = "http://192.168.1.238:7777";
  // static const String socketUrl = "http://192.168.1.238:7777/";

  ///--------------------- shopify url ------------------------
  static const String shopifyDomain = "https://7ef5c4-ec.myshopify.com";
  static const String shopifyAccessToken = "7255a76ca44d493710f585664d1d33f3";
  static const String shopifyVersion = "2025-07";

  /// -------------------------- auth api ---------------------
  static const String signup = "$_baseUrl/api/sign_up";
  static const String socialLogin = "$_baseUrl/api/socialLogin";
  static const String login = "$_baseUrl/api/loginapiuser";
  static const String verifyOtp = "$_baseUrl/api/otp_verfication";
  static const String resendOtp = "$_baseUrl/api/resendOtp";
  static const String locationUpdate = "$_baseUrl/api/locationupdate";
  static const String userSubscription = "$_baseUrl/api/userSubscription";
  static const String markAllPurchased = "$_baseUrl/api/markAllPurchased";
  static const String pesticideList = "$_baseUrl/api/pesticideList";
  static const String resetUserList = "$_baseUrl/api/resetUserList";
  static const String updateDiaryNote = "$_baseUrl/api/updateDiaryNote";
  static const String getUpcomingTasks = "$_baseUrl/api/getUpcomingTasks";
  static const String getStatistics = "$_baseUrl/api/getStatistics";
  static const String addOwnDiaryFertilizer =
      "$_baseUrl/api/addOwnDiaryFertilizer";
  static const String addLink = "$_baseUrl/api/addLink";
  static const String pesticideRecommendation =
      "$_baseUrl/api/pesticideRecommendation";
  static const String forgetPassword = "$_baseUrl/api/forgetPassword";
  static const String subscriptionPlan = "$_baseUrl/api/subscriptionPlan";
  static const String notificationOnOff = "$_baseUrl/api/notificationOnOff";
  static const String notificationOnOffRain =
      "$_baseUrl/api/notificationOnOffRain";
  static const String notificationOnOffCron =
      "$_baseUrl/api/notificationOnOffCron";

  /// -------------------------- profile api ---------------------
  static const String getProfile = "$_baseUrl/api/getProfile";
  static const String notificationList = "$_baseUrl/api/notificationList";
  static const String homeApi = "$_baseUrl/api/homeApi";
  static const String socialMediaLinks = "$_baseUrl/api/socialMediaLinks";
  static const String getGallary = "$_baseUrl/api/getGallary";
  static const String diaryRecord = "$_baseUrl/api/diaryRecord";
  static const String applyToggle = "$_baseUrl/api/applyToggle";
  static const String questionList = "$_baseUrl/api/questionList";
  static const String getLink = "$_baseUrl/api/getLink";
  static const String myLawnDetails = "$_baseUrl/api/myLawnDetails";
  static const String updateProfile = "$_baseUrl/api/updateProfile";
  static const String addLawnDetails = "$_baseUrl/api/addLawnDetails";
  static const String waterRequiredUpdate = "$_baseUrl/api/waterRequiredUpdate";
  static const String contactUs = "$_baseUrl/api/contactUs";
  static const String editLawnDetails = "$_baseUrl/api/editLawnDetails";
  static const String updateNewsletter = "$_baseUrl/api/updateNewsletter";
  static const String getPlannerByYear = "$_baseUrl/api/getPlannerByYear";

  /// -------------------------- setting api ---------------------
  static const String changePassword = "$_baseUrl/api/updatepassword";
  static const String updateUserPesticidePurchase =
      "$_baseUrl/api/updateUserPesticidePurchase";
  static const String lawnSizeUpdate = "$_baseUrl/api/lawnSizeUpdate";
  static const String editDiaryRecord = "$_baseUrl/api/editDiaryRecord";
  static const String pesticideRecommendationUpdate =
      "$_baseUrl/api/pesticideRecommendationUpdate";
  static const String getCms = "$_baseUrl/api/cms";
  static const String faq = "$_baseUrl/api/faq's";
  static const String logout = "$_baseUrl/api/logout";
  static const String deleteAccount = "$_baseUrl/api/deleteAccount";
  static const String likeDisLikeFeed = "$_baseUrl/api/like_dislike_feeds";
  static const String fileUploadApi = "$_baseUrl/api/fileupload_chat";
  static const String addTask = "$_baseUrl/api/addTask";
  static const String imageUpload = "$_baseUrl/api/imageUpload";
  static const String uploadTaskImages = "$_baseUrl/api/uploadTaskImages";

  /// -------------------------- notification api ---------------------
  static const String clearNotification = "$_baseUrl/api/clear-notification";
  static const String fertilizerList = "$_baseUrl/api/fertilizerList";
  static const String calculateFertilizerList =
      "$_baseUrl/api/calculateFertilizerList";
  static const String withdrawApi = "$_baseUrl/api/withdraw";
  static const String notificationListing =
      "$_baseUrl/api/listing_Notification";

  /// ------------------------ Socket urls ---------------------
  static const String sendMessage = "send_message";
  static const String reportUser = "report_user";
  static const String getMessageList = "get_message_list";
  static const String userConstantList = "user_constant_list";
  static const String followUnFollow = "follow_unfollow";
  static const String likeUnlike = "like_dislike";
}
