abstract final class AppStrings {
  // App
  static const String appName = 'Flowbase';
  static const String appTagline = 'Your work day, in one place';
  static const String splashPreparing = 'Preparing your workspace';

  // Onboarding
  static const String skip = 'Skip';
  static const String next = 'Next';
  static const String getStarted = 'Get started';
  static const String onboardingAttendanceTitle = 'Clock in with confidence';
  static const String onboardingAttendanceBody =
      'Start your shift, take breaks, and log overtime — all from one clear '
      'screen, with location checks that keep your record accurate.';
  static const String onboardingHrTitle = 'Leave, pay, and requests';
  static const String onboardingHrBody =
      'Check your balance, send leave and permission requests, follow '
      'wallet updates, and raise complaints without leaving the app.';
  static const String onboardingTeamTitle = 'Stay aligned with your team';
  static const String onboardingTeamBody =
      'Track tasks, catch notifications, and see what matters today so '
      'you and your managers stay in sync.';

  // Common
  static const String retry = 'Retry';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String submit = 'Submit';
  static const String send = 'Send';
  static const String delete = 'Delete';
  static const String accept = 'Accept';
  static const String reject = 'Reject';
  static const String close = 'Close';
  static const String all = 'All';
  static const String pending = 'Pending';
  static const String notAvailable = '—';
  static const String pageNotFound = 'This page does not exist.';
  static const String nothingHereYet = 'Nothing here yet.';
  static const String done = 'Done';
  static const String snackbarSuccessTitle = 'Success';
  static const String snackbarErrorTitle = 'Something went wrong';
  static const String snackbarInfoTitle = 'Notice';

  // Authentication
  static const String welcomeBack = 'Welcome back';
  static const String signInSubtitle =
      'Sign in with your work account to open your day.';
  static const String signInSecureNote =
      'Your session is protected with your company workspace.';
  static const String email = 'Email';
  static const String emailHint = 'name@company.com';
  static const String password = 'Password';
  static const String passwordHint = 'Enter your password';
  static const String showPassword = 'Show password';
  static const String hidePassword = 'Hide password';
  static const String signIn = 'Sign in';
  static const String signOut = 'Sign out';
  static const String signOutConfirmation =
      'Are you sure you want to sign out of your account?';
  static const String sessionExpired =
      'Your session has expired. Please sign in again.';
  static const String changePassword = 'Change password';
  static const String changePasswordSubtitle =
      'Use at least 6 characters you don\'t use elsewhere.';
  static const String currentPassword = 'Current password';
  static const String newPassword = 'New password';
  static const String confirmNewPassword = 'Confirm new password';
  static const String passwordChanged = 'Your password has been changed.';

  // Validation
  static const String emailRequired = 'Email is required';
  static const String emailInvalid = 'Enter a valid email address';
  static const String passwordRequired = 'Password is required';
  static const String passwordTooShort =
      'Password must be at least 6 characters';
  static const String passwordsMismatch = 'Passwords do not match';
  static const String fieldRequired = 'This field is required';
  static const String reasonRequired = 'Please enter a reason';
  static const String noteRequired = 'Please add a note';
  static const String dateRequired = 'Please choose a date';
  static const String timeRequired = 'Please choose a time';
  static const String endDateBeforeStart =
      'The end date can\'t be before the start date';
  static const String toTimeBeforeFrom =
      'The end time must be after the start time';
  static String textTooShort(int min) => 'Enter at least $min characters';
  static String textTooLong(int max) => 'Use at most $max characters';

  // Menu sections
  static const String sectionOrganization = 'Organization';
  static const String sectionHr = 'HR';
  static const String sectionOperations = 'Operations';
  static const String sectionQuality = 'Quality';
  static const String sectionFinance = 'Finance';
  static const String sectionIntegrations = 'Integrations';

  // Modules
  static const String punchInOut = 'Clock in / out';
  static const String punchInOutSubtitle = 'Shift, breaks and overtime';
  static const String myAttendance = 'My attendance';
  static const String myAttendanceSubtitle = 'Daily records and corrections';
  static const String leaveAndPermissions = 'Leave & permissions';
  static const String leaveAndPermissionsSubtitle =
      'Your balance and requests';
  static const String leaveApprovals = 'Leave approvals';
  static const String leaveApprovalsSubtitle = 'Review your team\'s requests';
  static const String wallet = 'Wallet';
  static const String walletSubtitle = 'Salary, bonuses and deductions';
  static const String complaints = 'Complaints & suggestions';
  static const String complaintsSubtitle = 'Send a request and follow it up';
  static const String complaintsReview = 'Complaints review';
  static const String complaintsReviewSubtitle = 'Respond to your team';
  static const String tasks = 'My tasks';
  static const String tasksSubtitle = 'Track and update your tasks';
  static const String fitExpertSync = 'FitExpert sync';
  static const String fitExpertSyncSubtitle = 'Pull programs from FitExpert';

  // Home
  static const String goodMorning = 'Good morning';
  static const String goodAfternoon = 'Good afternoon';
  static const String goodEvening = 'Good evening';
  static const String notifications = 'Notifications';
  static const String allTools = 'All tools';
  static const String allToolsSubtitle =
      'Open the modules enabled for your account';
  static const String navHome = 'Home';
  static const String navAttendance = 'Attendance';
  static const String navLeave = 'Leave';
  static const String navWallet = 'Wallet';
  static const String navMore = 'More';
  static const String noModules =
      'No modules are enabled for your account yet. Contact your manager if '
      'you expected to see something here.';
  static const String homeFeedLoadFailed = 'Couldn\'t load your home feed.';
  static const String todayAttendance = 'Today\'s attendance';
  static const String shiftLabel = 'Shift';
  static const String leaveBalances = 'Leave balances';
  static const String leaveRegularBalance = 'Regular';
  static const String leaveSickBalance = 'Sick';
  static const String leaveEmergencyBalance = 'Emergency';
  static const String permissionHoursLeft = 'Permission hours left';
  static const String pendingLeaveRequests = 'Pending requests';
  static const String salarySnapshot = 'Salary';
  static const String payrollMonth = 'Payslip month';
  static const String salesTargets = 'Sales targets';
  static const String salesAssigned = 'Assigned';
  static const String salesCurrent = 'Current';
  static const String salesMet = 'Met';
  static const String attendanceStatusAbsent = 'Absent';
  static const String attendanceStatusPresent = 'Present';
  static const String attendanceStatusOnLeave = 'On leave';
  static const String attendanceRate = 'Attendance';
  static const String productivity = 'Productivity';
  static const String errorsRate = 'Errors';
  static const String managerEvaluation = 'Manager evaluation';
  static const String finalPercentage = 'Final score';
  static const String finalGrade = 'Grade';

  // Profile
  static const String profile = 'Profile';
  static const String myProfile = 'My profile';
  static const String editProfile = 'Edit profile';
  static const String personalInformation = 'Personal information';
  static const String name = 'Name';
  static const String phone = 'Phone';
  static const String birthday = 'Birthday';
  static const String joinDate = 'Join date';
  static const String address = 'Address';
  static const String gender = 'Gender';
  static const String male = 'Male';
  static const String female = 'Female';
  static const String other = 'Other';
  static const String maritalStatus = 'Marital status';
  static const String single = 'Single';
  static const String married = 'Married';
  static const String education = 'Education';
  static const String university = 'University';
  static const String section = 'Section';
  static const String site = 'Work site';
  static const String role = 'Role';
  static const String company = 'Company';
  static const String manager = 'Manager';
  static const String profilePhoto = 'Profile photo';
  static const String idFront = 'ID front';
  static const String idBack = 'ID back';
  static const String takePhoto = 'Take a photo';
  static const String chooseFromLibrary = 'Choose from library';
  static const String tapToUpload = 'Tap to upload';
  static const String profileUpdated = 'Your profile has been updated.';
  static const String salaryOverview = 'Salary';
  static const String salary = 'Salary';
  static const String netSalary = 'Net salary';
  static const String bonus = 'Bonus';
  static const String deduction = 'Deduction';
  static const String attendanceOverview = 'Attendance this month';
  static const String totalDelay = 'Total delay';
  static const String totalAttendTime = 'Time attended';
  static const String leaveOverview = 'Leave';
  static const String vacationsTaken = 'Leave days';
  static const String permissionsTaken = 'Permissions';
  static const String pendingRequests = 'Pending requests';
  static const String errorsOverview = 'Errors';
  static const String errorCount = 'Errors this month';
  static const String performance = 'Performance';
  static const String teamPerformance = 'Team performance';
  static const String myPoints = 'My points';
  static const String sectionRank = 'Section rank';

  // Notifications
  static const String noNotifications = 'You\'re all caught up.';
  static const String earlier = 'Earlier';
  static const String today = 'Today';
  static const String clearAll = 'Clear all';
  static const String clearAllNotificationsConfirmation =
      'Delete all of your notifications? This can\'t be undone.';
  static const String notificationDeleted = 'Notification deleted.';

  // Attendance
  static const String shift = 'Shift';
  static const String clockIn = 'Clock in';
  static const String clockOut = 'Clock out';
  static const String breakTime = 'Break';
  static const String startBreak = 'Start break';
  static const String endBreak = 'End break';
  static const String overtime = 'Overtime';
  static const String startOvertime = 'Start overtime';
  static const String endOvertime = 'End overtime';
  static const String overtimeLocked =
      'Overtime opens after you clock out and complete your working hours.';
  static const String clockedInAt = 'Clocked in';
  static const String clockedOutAt = 'Clocked out';
  static const String timeWorked = 'Time worked';
  static const String notClockedIn = 'You haven\'t clocked in yet today.';
  static const String onShift = 'You\'re on shift.';
  static const String onBreak = 'You\'re on a break.';
  static const String shiftFinished = 'Your shift is done for today.';
  static const String onOvertime = 'Overtime is running.';
  static const String checkingLocation = 'Checking your location…';
  static const String lateClockIn = 'Late clock-in';
  static String lateByMinutes(String minutes) =>
      'You are $minutes minutes late. Please tell your manager why.';
  static const String lateReasonPrompt = 'Please tell your manager why.';
  static const String delayReason = 'Reason for the delay';
  static const String delayReasonHint = 'For example: traffic on the ring road';
  static const String confirmClockIn = 'Clock in';
  static const String overtimeBonus = 'Overtime bonus';
  static const String delay = 'Delay';
  static const String points = 'Points';
  static const String attendedAt = 'In';
  static const String leftAt = 'Out';
  static const String overtimeHours = 'Overtime hours';
  static const String lateNote = 'Delay reason';
  static const String reportProblem = 'Report a problem';
  static const String reportProblemHint =
      'Explain what is wrong with this record';
  static const String problemReported = 'Correction requested';
  static const String noAttendanceRecords = 'No attendance records yet.';
  static const String monthlyAttendance = 'Attendance rate';
  static const String locationServiceDisabledError =
      'Turn on location services to clock in or out.';
  static const String locationPermissionDeniedError =
      'Allow location access so we can confirm you are at work.';
  static const String locationUnavailableError =
      'We couldn\'t get your location. Move to an open area and try again.';
  static const String openSettings = 'Open settings';

  // Leave and permissions
  static const String leaveBalance = 'Leave balance';
  static const String annualLeave = 'Annual';
  static const String remaining = 'remaining';
  static const String used = 'used';
  static const String permissionHours = 'Permission hours this month';
  static const String myRequests = 'My requests';
  static const String newRequest = 'New request';
  static const String requestType = 'Request type';
  static const String startDate = 'Start date';
  static const String endDate = 'End date (optional)';
  static const String date = 'Date';
  static const String fromTime = 'From';
  static const String toTime = 'To';
  static const String note = 'Note';
  static const String requestNoteHint = 'Add details for your manager';
  static const String requestSubmitted = 'Your request was submitted.';
  static const String requestDeleted = 'Request deleted.';
  static const String deleteRequestConfirmation =
      'Delete this request? Your manager will no longer see it.';
  static const String noRequests = 'You haven\'t sent any requests yet.';
  static const String leavePolicy = 'Leave policy';
  static const String acknowledgePolicy = 'I have read and agree';
  static const String policyAcknowledged = 'Thanks for reading the policy.';
  static const String probationNote =
      'Leave requests open after your first 3 months.';
  static String monthlyPermissionLimit(String hours) =>
      'Up to $hours hours of permissions per month, without deduction.';
  static const String deductsBalance = 'Deducted from your balance';
  static const String noDeduction = 'Not deducted from your balance';
  static const String requestApproved = 'Request approved.';
  static const String requestRejected = 'Request rejected.';
  static const String noPendingRequests = 'No requests are waiting for you.';
  static const String days = 'days';
  static const String hours = 'hours';
  static const String leaveEmergency = 'Emergency';
  static const String leaveSick = 'Sick';
  static const String leaveRegular = 'Regular';
  static const String leaveWorkFromHome = 'Work from home';
  static const String leaveHourlyPermission = 'Hourly permission';
  static const String permissionRequest = 'Permission request';
  static String namedLeave(String type) => '$type leave';

  // Wallet
  static const String availableBalance = 'Available balance';
  static const String thisMonth = 'This month';
  static const String totalEarnings = 'Total earnings';
  static const String totalDeduction = 'Total deduction';
  static const String overtimePay = 'Overtime';
  static const String payrollDate = 'Payroll date';
  static const String dailyBreakdown = 'Daily breakdown';
  static const String salaryOfDay = 'Day salary';
  static const String noWalletDays = 'No daily records for this month yet.';

  // Complaints
  static const String newComplaint = 'New request';
  static const String complaintType = 'Type';
  static const String complaint = 'Complaint';
  static const String suggestion = 'Suggestion';
  static const String meetManager = 'Meet manager';
  static const String complaintNoteHint = 'Describe your request';
  static const String complaintSent = 'Your request was sent.';
  static const String noComplaints = 'You haven\'t sent any requests yet.';
  static const String managerReply = 'Reply';
  static const String meetingTime = 'Meeting time';
  static const String respond = 'Respond';
  static const String decision = 'Decision';
  static const String replyNote = 'Reply note';
  static const String replyNoteHint = 'Write a reply for the employee';
  static const String responseSent = 'Your response was sent.';
  static const String noComplaintsToReview = 'No requests to review.';

  // Tasks
  static const String taskDetails = 'Task details';
  static const String details = 'Details';
  static const String noTasks = 'No tasks here.';
  static const String statusPending = 'Pending';
  static const String statusInProgress = 'In progress';
  static const String statusDone = 'Done';
  static const String priority = 'Priority';
  static const String dueDate = 'Due date';
  static const String createdBy = 'Created by';
  static const String assignees = 'Assignees';
  static const String updateStatus = 'Update status';
  static const String taskUpdated = 'Task updated.';
  static const String taskReadOnly =
      'You can view this task but not change its status.';

  // FitExpert
  static const String syncPrograms = 'Sync programs';
  static const String syncProgramsDescription =
      'Pull the latest program records from FitExpert for every company in '
      'your workspace.';
  static const String recordsInserted = 'Records added';
  static const String recordsSkipped = 'Records skipped';
  static const String syncCompleted = 'Sync completed.';
  static const String lastSync = 'Last sync';

  // Settings
  static const String settings = 'Settings';
  static const String settingsSubtitle =
      'Theme, security and your account';
  static const String appearance = 'Appearance';
  static const String darkMode = 'Dark mode';
  static const String account = 'Account';

  // Errors
  static const String badRequestError = 'The request could not be processed.';
  static const String unauthorizedError =
      'Invalid credentials or expired session. Please sign in again.';
  static const String forbiddenError =
      "You don't have permission to perform this action.";
  static const String notFoundError = 'The requested resource was not found.';
  static const String conflictError =
      'This action conflicts with existing data.';
  static const String validationError =
      'Some of the information you entered is invalid.';
  static const String tooManyRequestsError =
      'Too many requests. Please wait a moment and try again.';
  static const String serverError =
      'Something went wrong on our side. Please try again later.';
  static const String connectTimeoutError =
      'Connecting to the server timed out. Please try again.';
  static const String sendTimeoutError =
      'Sending data to the server timed out. Please try again.';
  static const String receiveTimeoutError =
      'The server took too long to respond. Please try again.';
  static const String badCertificateError =
      'A secure connection to the server could not be established.';
  static const String requestCancelledError = 'The request was cancelled.';
  static const String cacheError = 'Unable to access local storage.';
  static const String noInternetError =
      'No internet connection. Check your network and try again.';
  static const String invalidResponseError =
      'Received an unexpected response from the server.';
  static const String unknownError = 'Something went wrong. Please try again.';
  static const String featureNotEnabledError =
      'This module isn\'t part of your company\'s plan.';
}
