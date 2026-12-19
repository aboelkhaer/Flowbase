import 'package:flowbase/exports.dart';
import 'package:retrofit/retrofit.dart';

part 'api_services.g.dart';

/// The single Retrofit contract for every backend endpoint.
///
/// The base URL comes from the [Dio] built by [DioFactory].
@RestApi()
abstract class ApiServices {
  factory ApiServices(Dio dio, {String? baseUrl}) = _ApiServices;

  // Account
  @POST(ApiEndPoint.login)
  Future<SignInModelResponse> signIn(@Body() SignInRequestBody body);

  @POST(ApiEndPoint.logout)
  Future<MessageModelResponse> signOut();

  @GET(ApiEndPoint.permission)
  Future<PermissionModelResponse> getPermission();

  @PUT(ApiEndPoint.changePassword)
  Future<MessageModelResponse> changePassword(
    @Body() ChangePasswordRequestBody body,
  );

  // Home
  @GET(ApiEndPoint.homeProfile)
  Future<HomeModelResponse> getHome();

  // Profile
  @GET(ApiEndPoint.userProfile)
  Future<UserProfileModelResponse> getUserProfile();

  @GET(ApiEndPoint.personalInformation)
  Future<PersonalInformationModelResponse> getPersonalInformation();

  @POST(ApiEndPoint.updateProfile)
  @MultiPart()
  Future<MessageModelResponse> updateProfile(@Body() FormData body);

  // Notifications
  @GET(ApiEndPoint.notifications)
  Future<NotificationsModelResponse> getNotifications(
    @Query('page') int page,
  );

  @POST(ApiEndPoint.readNotifications)
  Future<MessageModelResponse> readNotifications();

  @DELETE(ApiEndPoint.deleteNotification)
  Future<MessageModelResponse> deleteNotification(@Path('id') String id);

  @DELETE(ApiEndPoint.deleteUserNotifications)
  Future<MessageModelResponse> deleteUserNotifications(
    @Path('userId') int userId,
  );

  // Attendance
  @GET(ApiEndPoint.companyData)
  Future<CompanyDataModel> getCompanyData();

  @POST(ApiEndPoint.attend)
  Future<AttendModelResponse> attend(@Body() AttendRequestBody body);

  @POST(ApiEndPoint.breakTime)
  Future<MessageModelResponse> toggleBreak(@Body() PunchTypeRequestBody body);

  @POST(ApiEndPoint.overtime)
  Future<OvertimeModelResponse> toggleOvertime(
    @Body() PunchTypeRequestBody body,
  );

  @GET(ApiEndPoint.attendance)
  Future<AttendanceModelResponse> getAttendance();

  @POST(ApiEndPoint.attendDisagree)
  Future<MessageModelResponse> reportAttendanceProblem(
    @Path('id') int id,
    @Body() AttendDisagreeRequestBody body,
  );

  // Leave and permissions
  @GET(ApiEndPoint.vacations)
  Future<VacationsModelResponse> getVacations();

  @GET(ApiEndPoint.vacationBalance)
  Future<VacationBalanceModel> getVacationBalance(@Query('year') int year);

  @POST(ApiEndPoint.acknowledgeVacationPolicy)
  Future<MessageModelResponse> acknowledgeVacationPolicy();

  @POST(ApiEndPoint.vacationRequest)
  Future<MessageModelResponse> sendVacationRequest(
    @Body() VacationRequestBody body,
  );

  @DELETE(ApiEndPoint.deleteVacation)
  Future<MessageModelResponse> deleteVacation(@Path('id') int id);

  @GET(ApiEndPoint.allRequests)
  Future<AllRequestsModelResponse> getAllRequests();

  @PUT(ApiEndPoint.updateVacation)
  Future<MessageModelResponse> updateVacationStatus(
    @Path('id') int id,
    @Body() VacationStatusRequestBody body,
  );

  // Wallet
  @GET(ApiEndPoint.userWallet)
  Future<UserWalletModelResponse> getUserWallet();

  @GET(ApiEndPoint.wallet)
  Future<WalletDaysModelResponse> getWalletDays();

  // Complaints
  @POST(ApiEndPoint.complaintRequest)
  Future<MessageModelResponse> sendComplaint(
    @Body() ComplaintRequestBody body,
  );

  @GET(ApiEndPoint.complaints)
  Future<ComplaintsModelResponse> getComplaints();

  @GET(ApiEndPoint.allComplaints)
  Future<AllComplaintsModelResponse> getAllComplaints();

  @PUT(ApiEndPoint.updateComplaint)
  Future<MessageModelResponse> updateComplaint(
    @Path('id') int id,
    @Body() ComplaintUpdateRequestBody body,
  );

  // Tasks
  @GET(ApiEndPoint.tasks)
  Future<TasksModelResponse> getTasks(@Query('status') String? status);

  @GET(ApiEndPoint.task)
  Future<TaskDetailsModelResponse> getTask(@Path('id') int id);

  @POST(ApiEndPoint.taskStatus)
  Future<MessageModelResponse> updateTaskStatus(
    @Path('id') int id,
    @Body() TaskStatusRequestBody body,
  );

  // FitExpert
  @POST(ApiEndPoint.syncProgramsPerCompany)
  Future<SyncProgramsModelResponse> syncProgramsPerCompany();
}
