class Urls {
  static const String _baseUrl = 'http://35.73.30.144:2005/api/v1';
  static const String RegistrationUrl = '$_baseUrl/Registration';
  static const String SignInUrl = '$_baseUrl/Login';
  static const String CreateNewTaskUrl = '$_baseUrl/createTask';

  static const String getNewTasksUrl = '$_baseUrl/listTaskByStatus/New';

  static const String getTaskStatusCountUrl = '$_baseUrl/taskStatusCount';
  static const String getProgressTasksUrl =
      '$_baseUrl/listTaskByStatus/Progress';
  static const String getCompletedTasksUrl =
      '$_baseUrl/listTaskByStatus/Completed';
  static const String getCancelledTasksUrl =
      '$_baseUrl/listTaskByStatus/Cancelled';
  static String recoverVerifyEmailUrl(String email) {
    final encodedEmail = Uri.encodeComponent(email);
    return '$_baseUrl/RecoverVerifyEmail/$encodedEmail';
  }
  
  static String recoverVerifyOtpUrl(String email, String otp) {
    final encodedEmail = Uri.encodeComponent(email);
    return '$_baseUrl/RecoverVerifyOtp/$encodedEmail/$otp';
  }
  static const String recoverResetPasswordUrl = '$_baseUrl/RecoverResetPassword';


  static String deleteTaskUrl(String taskId) => '$_baseUrl/deleteTask/$taskId';

  static String updateTaskStatusUrl(String taskId, String status) =>
      '$_baseUrl/updateTaskStatus/$taskId/$status';

  static const String updateProfileUrl = '$_baseUrl/ProfileUpdate';
}
