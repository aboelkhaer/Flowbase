// Barrel file: import `package:flowbase/exports.dart` instead of individual
// files. Packages that clash with Flutter names (retrofit) or that only infra
// files should touch (shared_preferences, internet_connection_checker,
// pretty_dio_logger, cached_network_image, shimmer, geolocator,
// image_picker) are imported directly where they are used, as are the Dio
// interceptors and the mock backend.

// Packages
export 'package:dartz/dartz.dart' show Either, Left, Right, Unit, unit;
export 'package:dio/dio.dart';
export 'package:flutter/foundation.dart';
export 'package:flutter/material.dart';
export 'package:flutter_bloc/flutter_bloc.dart';
export 'package:flutter_screenutil/flutter_screenutil.dart';
export 'package:freezed_annotation/freezed_annotation.dart';
export 'package:get_it/get_it.dart';
export 'package:intl/intl.dart' hide TextDirection;

// App core
export 'package:flowbase/app/access/app_feature.dart';
export 'package:flowbase/app/access/app_modules.dart';
export 'package:flowbase/app/access/app_permissions.dart';
export 'package:flowbase/app/access/role_kind.dart';
export 'package:flowbase/app/access/user_access.dart';
export 'package:flowbase/app/api_services/api_services.dart';
export 'package:flowbase/app/bloc/action_state.dart';
export 'package:flowbase/app/bloc/my_bloc_observer.dart';
export 'package:flowbase/app/bloc/ui_message.dart';
export 'package:flowbase/app/constants/app_colors.dart';
export 'package:flowbase/app/constants/app_images.dart';
export 'package:flowbase/app/constants/app_strings.dart';
export 'package:flowbase/app/network/api_end_points.dart';
export 'package:flowbase/app/network/api_error_handeler.dart';
export 'package:flowbase/app/network/api_error_model.dart';
export 'package:flowbase/app/network/api_messages.dart';
export 'package:flowbase/app/network/data_source.dart';
export 'package:flowbase/app/network/dio_factory.dart';
export 'package:flowbase/app/network/failure.dart';
export 'package:flowbase/app/network/guard_remote_call.dart';
export 'package:flowbase/app/network/json_converters.dart';
export 'package:flowbase/app/network/message_model_response.dart';
export 'package:flowbase/app/network/network_info.dart';
export 'package:flowbase/app/network/session_events.dart';
export 'package:flowbase/app/services/location_service.dart';
export 'package:flowbase/app/services/push_token_provider.dart';
export 'package:flowbase/app/shared/functions/app_formatters.dart';
export 'package:flowbase/app/shared/functions/app_validators.dart';
export 'package:flowbase/app/shared/functions/pick_image.dart';
export 'package:flowbase/app/shared/functions/show_app_bottom_sheet.dart';
export 'package:flowbase/app/shared/functions/show_app_snack_bar.dart';
export 'package:flowbase/app/shared/functions/show_confirmation_dialog.dart';
export 'package:flowbase/app/constants/app_decorations.dart';
export 'package:flowbase/app/shared/widgets/accent_icon_chip.dart';
export 'package:flowbase/app/shared/widgets/app_logo.dart';
export 'package:flowbase/app/shared/widgets/app_section_card.dart';
export 'package:flowbase/app/shared/widgets/brand_mark.dart';
export 'package:flowbase/app/shared/widgets/app_shimmer.dart';
export 'package:flowbase/app/shared/widgets/feature_hero.dart';
export 'package:flowbase/app/shared/widgets/custom_cached_network_image.dart';
export 'package:flowbase/app/shared/widgets/custom_elevated_button.dart';
export 'package:flowbase/app/shared/widgets/custom_text_form_field.dart';
export 'package:flowbase/app/shared/widgets/empty_placeholder.dart';
export 'package:flowbase/app/shared/widgets/error_placeholder.dart';
export 'package:flowbase/app/shared/widgets/failure_placeholder.dart';
export 'package:flowbase/app/shared/widgets/info_row.dart';
export 'package:flowbase/app/shared/widgets/loading_placeholder.dart';
export 'package:flowbase/app/shared/widgets/review_actions.dart';
export 'package:flowbase/app/shared/widgets/section_card.dart';
export 'package:flowbase/app/shared/widgets/stat_tile.dart';
export 'package:flowbase/app/shared/widgets/status_chip.dart';
export 'package:flowbase/app/shared/widgets/user_avatar.dart';
export 'package:flowbase/app/utilities/app_routes.dart';
export 'package:flowbase/app/utilities/base_usecase.dart';
export 'package:flowbase/app/utilities/cache_helper.dart';
export 'package:flowbase/app/utilities/enums.dart';
export 'package:flowbase/app/utilities/request_status.dart';
export 'package:flowbase/injection_container.dart';

// Feature: attendance
export 'package:flowbase/features/attendance/data/datasources/attendance_datasource.dart';
export 'package:flowbase/features/attendance/data/models/attend_disagree_request_body.dart';
export 'package:flowbase/features/attendance/data/models/attend_model_response.dart';
export 'package:flowbase/features/attendance/data/models/attend_request_body.dart';
export 'package:flowbase/features/attendance/data/models/attendance_model_response.dart';
export 'package:flowbase/features/attendance/data/models/company_data_model.dart';
export 'package:flowbase/features/attendance/data/models/overtime_model_response.dart';
export 'package:flowbase/features/attendance/data/models/punch_type_request_body.dart';
export 'package:flowbase/features/attendance/data/repositories/attendance_repository_impl.dart';
export 'package:flowbase/features/attendance/domain/repositories/attendance_repository.dart';
export 'package:flowbase/features/attendance/domain/usecases/get_attendance_usecase.dart';
export 'package:flowbase/features/attendance/domain/usecases/get_company_data_usecase.dart';
export 'package:flowbase/features/attendance/domain/usecases/open_location_settings_usecase.dart';
export 'package:flowbase/features/attendance/domain/usecases/punch_usecase.dart';
export 'package:flowbase/features/attendance/domain/usecases/report_attendance_problem_usecase.dart';
export 'package:flowbase/features/attendance/domain/usecases/toggle_break_usecase.dart';
export 'package:flowbase/features/attendance/domain/usecases/toggle_overtime_usecase.dart';
export 'package:flowbase/features/attendance/presentation/cubit/attendance_history_cubit.dart';
export 'package:flowbase/features/attendance/presentation/cubit/attendance_history_state.dart';
export 'package:flowbase/features/attendance/presentation/cubit/punch_cubit.dart';
export 'package:flowbase/features/attendance/presentation/cubit/punch_state.dart';
export 'package:flowbase/features/attendance/presentation/cubit/report_attendance_problem_cubit.dart';
export 'package:flowbase/features/attendance/presentation/pages/attendance_history_page.dart';
export 'package:flowbase/features/attendance/presentation/pages/punch_page.dart';
export 'package:flowbase/features/attendance/presentation/widgets/attendance_record_sheet.dart';
export 'package:flowbase/features/attendance/presentation/widgets/attendance_record_tile.dart';
export 'package:flowbase/features/attendance/presentation/widgets/delay_reason_sheet.dart';
export 'package:flowbase/features/attendance/presentation/widgets/punch_actions.dart';
export 'package:flowbase/features/attendance/presentation/widgets/punch_status_card.dart';

// Feature: authentication
export 'package:flowbase/features/authentication/data/datasources/auth_datasource.dart';
export 'package:flowbase/features/authentication/data/datasources/auth_local_datasource.dart';
export 'package:flowbase/features/authentication/data/models/change_password_request_body.dart';
export 'package:flowbase/features/authentication/data/models/permission_model_response.dart';
export 'package:flowbase/features/authentication/data/models/sign_in_model_response.dart';
export 'package:flowbase/features/authentication/data/models/sign_in_request_body.dart';
export 'package:flowbase/features/authentication/data/models/user_model.dart';
export 'package:flowbase/features/authentication/data/repositories/auth_repository_impl.dart';
export 'package:flowbase/features/authentication/domain/repositories/auth_repository.dart';
export 'package:flowbase/features/authentication/domain/usecases/cache_user_usecase.dart';
export 'package:flowbase/features/authentication/domain/usecases/change_password_usecase.dart';
export 'package:flowbase/features/authentication/domain/usecases/clear_session_usecase.dart';
export 'package:flowbase/features/authentication/domain/usecases/get_cached_user_usecase.dart';
export 'package:flowbase/features/authentication/domain/usecases/refresh_user_usecase.dart';
export 'package:flowbase/features/authentication/domain/usecases/sign_in_usecase.dart';
export 'package:flowbase/features/authentication/domain/usecases/sign_out_usecase.dart';
export 'package:flowbase/features/authentication/presentation/cubit/auth_cubit.dart';
export 'package:flowbase/features/authentication/presentation/cubit/auth_state.dart';
export 'package:flowbase/features/authentication/presentation/cubit/change_password_cubit.dart';
export 'package:flowbase/features/authentication/presentation/cubit/session_cubit.dart';
export 'package:flowbase/features/authentication/presentation/cubit/session_state.dart';
export 'package:flowbase/features/authentication/presentation/pages/change_password_page.dart';
export 'package:flowbase/features/authentication/presentation/pages/sign_in_page.dart';
export 'package:flowbase/features/authentication/presentation/widgets/change_password_form.dart';
export 'package:flowbase/features/authentication/presentation/widgets/sign_in_form.dart';
export 'package:flowbase/features/authentication/presentation/widgets/sign_in_hero.dart';
export 'package:flowbase/features/authentication/presentation/widgets/sign_out_tile.dart';

// Feature: complaints
export 'package:flowbase/features/complaints/data/datasources/complaints_datasource.dart';
export 'package:flowbase/features/complaints/data/models/all_complaints_model_response.dart';
export 'package:flowbase/features/complaints/data/models/complaint_model.dart';
export 'package:flowbase/features/complaints/data/models/complaint_request_body.dart';
export 'package:flowbase/features/complaints/data/models/complaint_update_request_body.dart';
export 'package:flowbase/features/complaints/data/models/complaints_model_response.dart';
export 'package:flowbase/features/complaints/data/repositories/complaints_repository_impl.dart';
export 'package:flowbase/features/complaints/domain/repositories/complaints_repository.dart';
export 'package:flowbase/features/complaints/domain/usecases/get_all_complaints_usecase.dart';
export 'package:flowbase/features/complaints/domain/usecases/get_my_complaints_usecase.dart';
export 'package:flowbase/features/complaints/domain/usecases/respond_to_complaint_usecase.dart';
export 'package:flowbase/features/complaints/domain/usecases/send_complaint_usecase.dart';
export 'package:flowbase/features/complaints/presentation/cubit/complaints_cubit.dart';
export 'package:flowbase/features/complaints/presentation/cubit/complaints_review_cubit.dart';
export 'package:flowbase/features/complaints/presentation/cubit/complaints_review_state.dart';
export 'package:flowbase/features/complaints/presentation/cubit/complaints_state.dart';
export 'package:flowbase/features/complaints/presentation/cubit/respond_to_complaint_cubit.dart';
export 'package:flowbase/features/complaints/presentation/cubit/send_complaint_cubit.dart';
export 'package:flowbase/features/complaints/presentation/pages/complaints_page.dart';
export 'package:flowbase/features/complaints/presentation/pages/complaints_review_page.dart';
export 'package:flowbase/features/complaints/presentation/widgets/complaint_tile.dart';
export 'package:flowbase/features/complaints/presentation/widgets/new_complaint_sheet.dart';
export 'package:flowbase/features/complaints/presentation/widgets/respond_to_complaint_sheet.dart';

// Feature: fitexpert
export 'package:flowbase/features/fitexpert/data/datasources/fitexpert_datasource.dart';
export 'package:flowbase/features/fitexpert/data/models/sync_programs_model_response.dart';
export 'package:flowbase/features/fitexpert/data/repositories/fitexpert_repository_impl.dart';
export 'package:flowbase/features/fitexpert/domain/repositories/fitexpert_repository.dart';
export 'package:flowbase/features/fitexpert/domain/usecases/sync_fitexpert_programs_usecase.dart';
export 'package:flowbase/features/fitexpert/presentation/cubit/fitexpert_sync_cubit.dart';
export 'package:flowbase/features/fitexpert/presentation/cubit/fitexpert_sync_state.dart';
export 'package:flowbase/features/fitexpert/presentation/pages/fitexpert_sync_page.dart';

// Feature: home
export 'package:flowbase/features/home/data/datasources/home_datasource.dart';
export 'package:flowbase/features/home/data/models/home_model_response.dart';
export 'package:flowbase/features/home/data/repositories/home_repository_impl.dart';
export 'package:flowbase/features/home/domain/repositories/home_repository.dart';
export 'package:flowbase/features/home/domain/usecases/get_home_usecase.dart';
export 'package:flowbase/features/home/presentation/cubit/home_cubit.dart';
export 'package:flowbase/features/home/presentation/cubit/home_state.dart';
export 'package:flowbase/features/home/presentation/pages/home_page.dart';
export 'package:flowbase/features/home/presentation/pages/main_shell_page.dart';
export 'package:flowbase/features/home/presentation/pages/more_page.dart';
export 'package:flowbase/features/home/presentation/widgets/home_attendance_card.dart';
export 'package:flowbase/features/home/presentation/widgets/home_bottom_nav.dart';
export 'package:flowbase/features/home/presentation/widgets/home_feed_section.dart';
export 'package:flowbase/features/home/presentation/widgets/home_header.dart';
export 'package:flowbase/features/home/presentation/widgets/home_leave_card.dart';
export 'package:flowbase/features/home/presentation/widgets/home_menu_tile.dart';
export 'package:flowbase/features/home/presentation/widgets/home_payroll_card.dart';
export 'package:flowbase/features/home/presentation/widgets/home_sales_targets_card.dart';

// Feature: notifications
export 'package:flowbase/features/notifications/data/datasources/notifications_datasource.dart';
export 'package:flowbase/features/notifications/data/models/notifications_model_response.dart';
export 'package:flowbase/features/notifications/data/repositories/notifications_repository_impl.dart';
export 'package:flowbase/features/notifications/domain/repositories/notifications_repository.dart';
export 'package:flowbase/features/notifications/domain/usecases/delete_all_notifications_usecase.dart';
export 'package:flowbase/features/notifications/domain/usecases/delete_notification_usecase.dart';
export 'package:flowbase/features/notifications/domain/usecases/get_notifications_usecase.dart';
export 'package:flowbase/features/notifications/domain/usecases/mark_notifications_read_usecase.dart';
export 'package:flowbase/features/notifications/presentation/cubit/notifications_cubit.dart';
export 'package:flowbase/features/notifications/presentation/cubit/notifications_state.dart';
export 'package:flowbase/features/notifications/presentation/pages/notifications_page.dart';
export 'package:flowbase/features/notifications/presentation/widgets/notification_tile.dart';

// Feature: profile
export 'package:flowbase/features/profile/data/datasources/profile_datasource.dart';
export 'package:flowbase/features/profile/data/models/personal_information_model_response.dart';
export 'package:flowbase/features/profile/data/models/user_profile_model_response.dart';
export 'package:flowbase/features/profile/data/repositories/profile_repository_impl.dart';
export 'package:flowbase/features/profile/domain/repositories/profile_repository.dart';
export 'package:flowbase/features/profile/domain/usecases/get_personal_information_usecase.dart';
export 'package:flowbase/features/profile/domain/usecases/get_user_profile_usecase.dart';
export 'package:flowbase/features/profile/domain/usecases/update_profile_usecase.dart';
export 'package:flowbase/features/profile/presentation/cubit/edit_profile_cubit.dart';
export 'package:flowbase/features/profile/presentation/cubit/edit_profile_state.dart';
export 'package:flowbase/features/profile/presentation/cubit/profile_cubit.dart';
export 'package:flowbase/features/profile/presentation/cubit/profile_state.dart';
export 'package:flowbase/features/profile/presentation/pages/edit_profile_page.dart';
export 'package:flowbase/features/profile/presentation/pages/profile_page.dart';
export 'package:flowbase/features/profile/presentation/widgets/edit_profile_form.dart';
export 'package:flowbase/features/profile/presentation/widgets/profile_header.dart';
export 'package:flowbase/features/profile/presentation/widgets/profile_image_pickers.dart';
export 'package:flowbase/features/profile/presentation/widgets/profile_sections.dart';

// Feature: settings
export 'package:flowbase/features/settings/presentation/pages/settings_page.dart';
export 'package:flowbase/features/settings/presentation/widgets/settings_section_header.dart';

// Feature: onboarding
export 'package:flowbase/features/onboarding/data/datasources/onboarding_datasource.dart';
export 'package:flowbase/features/onboarding/data/repositories/onboarding_repository_impl.dart';
export 'package:flowbase/features/onboarding/domain/repositories/onboarding_repository.dart';
export 'package:flowbase/features/onboarding/domain/usecases/complete_onboarding_usecase.dart';
export 'package:flowbase/features/onboarding/domain/usecases/has_seen_onboarding_usecase.dart';
export 'package:flowbase/features/onboarding/presentation/cubit/onboarding_cubit.dart';
export 'package:flowbase/features/onboarding/presentation/cubit/onboarding_state.dart';
export 'package:flowbase/features/onboarding/presentation/models/onboarding_slide.dart';
export 'package:flowbase/features/onboarding/presentation/pages/onboarding_page.dart';
export 'package:flowbase/features/onboarding/presentation/widgets/onboarding_illustration.dart';
export 'package:flowbase/features/onboarding/presentation/widgets/onboarding_page_indicator.dart';

// Feature: splash
export 'package:flowbase/features/splash/presentation/cubit/splash_cubit.dart';
export 'package:flowbase/features/splash/presentation/cubit/splash_state.dart';
export 'package:flowbase/features/splash/presentation/pages/splash_page.dart';
export 'package:flowbase/features/splash/presentation/widgets/splash_atmosphere.dart';

// Feature: tasks
export 'package:flowbase/features/tasks/data/datasources/tasks_datasource.dart';
export 'package:flowbase/features/tasks/data/models/task_details_model_response.dart';
export 'package:flowbase/features/tasks/data/models/task_model.dart';
export 'package:flowbase/features/tasks/data/models/task_status_request_body.dart';
export 'package:flowbase/features/tasks/data/models/tasks_model_response.dart';
export 'package:flowbase/features/tasks/data/repositories/tasks_repository_impl.dart';
export 'package:flowbase/features/tasks/domain/repositories/tasks_repository.dart';
export 'package:flowbase/features/tasks/domain/usecases/get_task_usecase.dart';
export 'package:flowbase/features/tasks/domain/usecases/get_tasks_usecase.dart';
export 'package:flowbase/features/tasks/domain/usecases/update_task_status_usecase.dart';
export 'package:flowbase/features/tasks/presentation/cubit/task_details_cubit.dart';
export 'package:flowbase/features/tasks/presentation/cubit/task_details_state.dart';
export 'package:flowbase/features/tasks/presentation/cubit/tasks_cubit.dart';
export 'package:flowbase/features/tasks/presentation/cubit/tasks_state.dart';
export 'package:flowbase/features/tasks/presentation/pages/task_details_page.dart';
export 'package:flowbase/features/tasks/presentation/pages/tasks_page.dart';
export 'package:flowbase/features/tasks/presentation/widgets/task_tile.dart';

// Feature: theme
export 'package:flowbase/features/theme/data/datasources/theme_datasource.dart';
export 'package:flowbase/features/theme/data/repositories/theme_repository_impl.dart';
export 'package:flowbase/features/theme/domain/repositories/theme_repository.dart';
export 'package:flowbase/features/theme/domain/usecases/change_theme_usecase.dart';
export 'package:flowbase/features/theme/domain/usecases/get_theme_usecase.dart';
export 'package:flowbase/features/theme/presentation/cubit/theme_cubit.dart';
export 'package:flowbase/features/theme/presentation/cubit/theme_state.dart';
export 'package:flowbase/features/theme/presentation/themes/app_theme.dart';
export 'package:flowbase/features/theme/presentation/widgets/dark_mode_switch_tile.dart';

// Feature: vacations
export 'package:flowbase/features/vacations/data/datasources/vacations_datasource.dart';
export 'package:flowbase/features/vacations/data/models/all_requests_model_response.dart';
export 'package:flowbase/features/vacations/data/models/vacation_balance_model.dart';
export 'package:flowbase/features/vacations/data/models/vacation_request_body.dart';
export 'package:flowbase/features/vacations/data/models/vacation_status_request_body.dart';
export 'package:flowbase/features/vacations/data/models/vacations_model_response.dart';
export 'package:flowbase/features/vacations/data/repositories/vacations_repository_impl.dart';
export 'package:flowbase/features/vacations/domain/repositories/vacations_repository.dart';
export 'package:flowbase/features/vacations/domain/usecases/acknowledge_vacation_policy_usecase.dart';
export 'package:flowbase/features/vacations/domain/usecases/delete_vacation_request_usecase.dart';
export 'package:flowbase/features/vacations/domain/usecases/get_all_requests_usecase.dart';
export 'package:flowbase/features/vacations/domain/usecases/get_vacation_balance_usecase.dart';
export 'package:flowbase/features/vacations/domain/usecases/get_vacations_usecase.dart';
export 'package:flowbase/features/vacations/domain/usecases/review_vacation_request_usecase.dart';
export 'package:flowbase/features/vacations/domain/usecases/send_vacation_request_usecase.dart';
export 'package:flowbase/features/vacations/presentation/cubit/vacation_approvals_cubit.dart';
export 'package:flowbase/features/vacations/presentation/cubit/vacation_approvals_state.dart';
export 'package:flowbase/features/vacations/presentation/cubit/vacation_request_cubit.dart';
export 'package:flowbase/features/vacations/presentation/cubit/vacations_cubit.dart';
export 'package:flowbase/features/vacations/presentation/cubit/vacations_state.dart';
export 'package:flowbase/features/vacations/presentation/pages/vacation_approvals_page.dart';
export 'package:flowbase/features/vacations/presentation/pages/vacation_request_page.dart';
export 'package:flowbase/features/vacations/presentation/pages/vacations_page.dart';
export 'package:flowbase/features/vacations/presentation/widgets/leave_policy_sheet.dart';
export 'package:flowbase/features/vacations/presentation/widgets/vacation_balance_card.dart';
export 'package:flowbase/features/vacations/presentation/widgets/vacation_request_form.dart';
export 'package:flowbase/features/vacations/presentation/widgets/vacation_request_tile.dart';

// Feature: wallet
export 'package:flowbase/features/wallet/data/datasources/wallet_datasource.dart';
export 'package:flowbase/features/wallet/data/models/user_wallet_model_response.dart';
export 'package:flowbase/features/wallet/data/models/wallet_days_model_response.dart';
export 'package:flowbase/features/wallet/data/repositories/wallet_repository_impl.dart';
export 'package:flowbase/features/wallet/domain/repositories/wallet_repository.dart';
export 'package:flowbase/features/wallet/domain/usecases/get_wallet_days_usecase.dart';
export 'package:flowbase/features/wallet/domain/usecases/get_wallet_summary_usecase.dart';
export 'package:flowbase/features/wallet/presentation/cubit/wallet_cubit.dart';
export 'package:flowbase/features/wallet/presentation/cubit/wallet_state.dart';
export 'package:flowbase/features/wallet/presentation/pages/wallet_page.dart';
export 'package:flowbase/features/wallet/presentation/widgets/wallet_balance_card.dart';
export 'package:flowbase/features/wallet/presentation/widgets/wallet_days_section.dart';
