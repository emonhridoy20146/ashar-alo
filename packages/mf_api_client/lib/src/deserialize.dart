import 'package:mf_api_client/src/model/i18n_text.dart';
import 'package:mf_api_client/src/model/map_config.dart';
import 'package:mf_api_client/src/model/map_config_fallback.dart';
import 'package:mf_api_client/src/model/map_config_offline.dart';
import 'package:mf_api_client/src/model/mf_address.dart';
import 'package:mf_api_client/src/model/mf_adjustment.dart';
import 'package:mf_api_client/src/model/mf_adjustment_create.dart';
import 'package:mf_api_client/src/model/mf_app_config.dart';
import 'package:mf_api_client/src/model/mf_app_config_org.dart';
import 'package:mf_api_client/src/model/mf_assignee.dart';
import 'package:mf_api_client/src/model/mf_attendance_correction.dart';
import 'package:mf_api_client/src/model/mf_attendance_day.dart';
import 'package:mf_api_client/src/model/mf_attendance_days200_response.dart';
import 'package:mf_api_client/src/model/mf_attendance_days200_response_summary.dart';
import 'package:mf_api_client/src/model/mf_attendance_event.dart';
import 'package:mf_api_client/src/model/mf_attendance_event_create.dart';
import 'package:mf_api_client/src/model/mf_attendance_event_create201_response.dart';
import 'package:mf_api_client/src/model/mf_attendance_events200_response.dart';
import 'package:mf_api_client/src/model/mf_attendance_month200_response.dart';
import 'package:mf_api_client/src/model/mf_attendance_override.dart';
import 'package:mf_api_client/src/model/mf_audit200_response.dart';
import 'package:mf_api_client/src/model/mf_audit_entry.dart';
import 'package:mf_api_client/src/model/mf_auth_response.dart';
import 'package:mf_api_client/src/model/mf_branch.dart';
import 'package:mf_api_client/src/model/mf_branch_create.dart';
import 'package:mf_api_client/src/model/mf_branch_patch.dart';
import 'package:mf_api_client/src/model/mf_branch_ref.dart';
import 'package:mf_api_client/src/model/mf_branches200_response.dart';
import 'package:mf_api_client/src/model/mf_bulk_assign.dart';
import 'package:mf_api_client/src/model/mf_collection.dart';
import 'package:mf_api_client/src/model/mf_collection_conflicts200_response.dart';
import 'package:mf_api_client/src/model/mf_collection_create.dart';
import 'package:mf_api_client/src/model/mf_collection_customer.dart';
import 'package:mf_api_client/src/model/mf_collection_page.dart';
import 'package:mf_api_client/src/model/mf_collection_page_totals.dart';
import 'package:mf_api_client/src/model/mf_collection_resolution.dart';
import 'package:mf_api_client/src/model/mf_collection_resolve.dart';
import 'package:mf_api_client/src/model/mf_collection_void.dart';
import 'package:mf_api_client/src/model/mf_customer.dart';
import 'package:mf_api_client/src/model/mf_customer_all_of_photo.dart';
import 'package:mf_api_client/src/model/mf_customer_close.dart';
import 'package:mf_api_client/src/model/mf_customer_create.dart';
import 'package:mf_api_client/src/model/mf_customer_create_loan.dart';
import 'package:mf_api_client/src/model/mf_customer_history200_response.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item_activity.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item_location.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item_promise_cycle.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item_totals.dart';
import 'package:mf_api_client/src/model/mf_customer_location_set200_response.dart';
import 'package:mf_api_client/src/model/mf_customer_page.dart';
import 'package:mf_api_client/src/model/mf_customer_page_totals.dart';
import 'package:mf_api_client/src/model/mf_customer_patch.dart';
import 'package:mf_api_client/src/model/mf_customer_phones_add200_response.dart';
import 'package:mf_api_client/src/model/mf_customer_timeline200_response.dart';
import 'package:mf_api_client/src/model/mf_dashboard_overview.dart';
import 'package:mf_api_client/src/model/mf_decision.dart';
import 'package:mf_api_client/src/model/mf_device.dart';
import 'package:mf_api_client/src/model/mf_devices200_response.dart';
import 'package:mf_api_client/src/model/mf_duplicates_check.dart';
import 'package:mf_api_client/src/model/mf_duplicates_result.dart';
import 'package:mf_api_client/src/model/mf_effective_permission.dart';
import 'package:mf_api_client/src/model/mf_export_request.dart';
import 'package:mf_api_client/src/model/mf_flag.dart';
import 'package:mf_api_client/src/model/mf_flag_set.dart';
import 'package:mf_api_client/src/model/mf_flags200_response.dart';
import 'package:mf_api_client/src/model/mf_geo_fix.dart';
import 'package:mf_api_client/src/model/mf_guarantor.dart';
import 'package:mf_api_client/src/model/mf_holiday.dart';
import 'package:mf_api_client/src/model/mf_holiday_create.dart';
import 'package:mf_api_client/src/model/mf_holidays200_response.dart';
import 'package:mf_api_client/src/model/mf_inbox200_response.dart';
import 'package:mf_api_client/src/model/mf_inbox_item.dart';
import 'package:mf_api_client/src/model/mf_inbox_snooze.dart';
import 'package:mf_api_client/src/model/mf_job.dart';
import 'package:mf_api_client/src/model/mf_leave_create.dart';
import 'package:mf_api_client/src/model/mf_leave_request.dart';
import 'package:mf_api_client/src/model/mf_leave_request_branch.dart';
import 'package:mf_api_client/src/model/mf_leave_requests200_response.dart';
import 'package:mf_api_client/src/model/mf_loan.dart';
import 'package:mf_api_client/src/model/mf_loan_create.dart';
import 'package:mf_api_client/src/model/mf_loan_detail.dart';
import 'package:mf_api_client/src/model/mf_loan_lines_inner.dart';
import 'package:mf_api_client/src/model/mf_loan_list_item.dart';
import 'package:mf_api_client/src/model/mf_loan_list_item_all_of_customer.dart';
import 'package:mf_api_client/src/model/mf_loan_patch.dart';
import 'package:mf_api_client/src/model/mf_loan_plan.dart';
import 'package:mf_api_client/src/model/mf_loan_plan_input.dart';
import 'package:mf_api_client/src/model/mf_loans200_response.dart';
import 'package:mf_api_client/src/model/mf_location_latest200_response.dart';
import 'package:mf_api_client/src/model/mf_location_points.dart';
import 'package:mf_api_client/src/model/mf_location_points_points_inner.dart';
import 'package:mf_api_client/src/model/mf_location_result.dart';
import 'package:mf_api_client/src/model/mf_location_result_rejected_inner.dart';
import 'package:mf_api_client/src/model/mf_location_state_request.dart';
import 'package:mf_api_client/src/model/mf_login_request.dart';
import 'package:mf_api_client/src/model/mf_login_request_device.dart';
import 'package:mf_api_client/src/model/mf_logout_request.dart';
import 'package:mf_api_client/src/model/mf_map_pins.dart';
import 'package:mf_api_client/src/model/mf_map_pins_pins_inner.dart';
import 'package:mf_api_client/src/model/mf_me.dart';
import 'package:mf_api_client/src/model/mf_media_confirm200_response.dart';
import 'package:mf_api_client/src/model/mf_media_purge.dart';
import 'package:mf_api_client/src/model/mf_media_upload.dart';
import 'package:mf_api_client/src/model/mf_media_upload_request.dart';
import 'package:mf_api_client/src/model/mf_media_url.dart';
import 'package:mf_api_client/src/model/mf_member_ref.dart';
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:mf_api_client/src/model/mf_note.dart';
import 'package:mf_api_client/src/model/mf_note_write.dart';
import 'package:mf_api_client/src/model/mf_notes200_response.dart';
import 'package:mf_api_client/src/model/mf_notice.dart';
import 'package:mf_api_client/src/model/mf_notice_audience.dart';
import 'package:mf_api_client/src/model/mf_notice_create.dart';
import 'package:mf_api_client/src/model/mf_notice_created_by.dart';
import 'package:mf_api_client/src/model/mf_notice_recipients200_response.dart';
import 'package:mf_api_client/src/model/mf_notice_recipients200_response_items_inner.dart';
import 'package:mf_api_client/src/model/mf_notices200_response.dart';
import 'package:mf_api_client/src/model/mf_notification.dart';
import 'package:mf_api_client/src/model/mf_notifications200_response.dart';
import 'package:mf_api_client/src/model/mf_notifications_read.dart';
import 'package:mf_api_client/src/model/mf_override.dart';
import 'package:mf_api_client/src/model/mf_override_bulk.dart';
import 'package:mf_api_client/src/model/mf_override_bulk_items_inner.dart';
import 'package:mf_api_client/src/model/mf_password_change.dart';
import 'package:mf_api_client/src/model/mf_permission_def.dart';
import 'package:mf_api_client/src/model/mf_phone.dart';
import 'package:mf_api_client/src/model/mf_phones_write.dart';
import 'package:mf_api_client/src/model/mf_phones_write_numbers_inner.dart';
import 'package:mf_api_client/src/model/mf_pin_decision.dart';
import 'package:mf_api_client/src/model/mf_pin_proposal.dart';
import 'package:mf_api_client/src/model/mf_pin_proposal_create.dart';
import 'package:mf_api_client/src/model/mf_pin_proposal_result.dart';
import 'package:mf_api_client/src/model/mf_pin_proposals200_response.dart';
import 'package:mf_api_client/src/model/mf_pin_proposals_mine200_response.dart';
import 'package:mf_api_client/src/model/mf_place.dart';
import 'package:mf_api_client/src/model/mf_place_create.dart';
import 'package:mf_api_client/src/model/mf_place_patch.dart';
import 'package:mf_api_client/src/model/mf_places200_response.dart';
import 'package:mf_api_client/src/model/mf_point.dart';
import 'package:mf_api_client/src/model/mf_promise.dart';
import 'package:mf_api_client/src/model/mf_promise_cancel.dart';
import 'package:mf_api_client/src/model/mf_promise_create.dart';
import 'package:mf_api_client/src/model/mf_promise_customer.dart';
import 'package:mf_api_client/src/model/mf_promise_detail.dart';
import 'package:mf_api_client/src/model/mf_promise_resolve.dart';
import 'package:mf_api_client/src/model/mf_promise_summary.dart';
import 'package:mf_api_client/src/model/mf_promises200_response.dart';
import 'package:mf_api_client/src/model/mf_push_token.dart';
import 'package:mf_api_client/src/model/mf_rbac_effective200_response.dart';
import 'package:mf_api_client/src/model/mf_rbac_override_branch_bulk200_response.dart';
import 'package:mf_api_client/src/model/mf_rbac_overrides_branch_list200_response.dart';
import 'package:mf_api_client/src/model/mf_rbac_overrides_branch_list200_response_items_inner.dart';
import 'package:mf_api_client/src/model/mf_rbac_overrides_branch_list200_response_items_inner_updated_by.dart';
import 'package:mf_api_client/src/model/mf_rbac_permissions200_response.dart';
import 'package:mf_api_client/src/model/mf_reason.dart';
import 'package:mf_api_client/src/model/mf_reason_required.dart';
import 'package:mf_api_client/src/model/mf_receipt_block.dart';
import 'package:mf_api_client/src/model/mf_receipt_block_request.dart';
import 'package:mf_api_client/src/model/mf_refresh_request.dart';
import 'package:mf_api_client/src/model/mf_report_portfolio_trend200_response.dart';
import 'package:mf_api_client/src/model/mf_report_portfolio_trend200_response_items_inner.dart';
import 'package:mf_api_client/src/model/mf_report_rows.dart';
import 'package:mf_api_client/src/model/mf_samities200_response.dart';
import 'package:mf_api_client/src/model/mf_samity.dart';
import 'package:mf_api_client/src/model/mf_samity_create.dart';
import 'package:mf_api_client/src/model/mf_samity_patch.dart';
import 'package:mf_api_client/src/model/mf_samity_ref.dart';
import 'package:mf_api_client/src/model/mf_schedule.dart';
import 'package:mf_api_client/src/model/mf_search_result.dart';
import 'package:mf_api_client/src/model/mf_session.dart';
import 'package:mf_api_client/src/model/mf_sessions200_response.dart';
import 'package:mf_api_client/src/model/mf_settings.dart';
import 'package:mf_api_client/src/model/mf_settings_branch_overrides_inner.dart';
import 'package:mf_api_client/src/model/mf_settings_patch.dart';
import 'package:mf_api_client/src/model/mf_shift.dart';
import 'package:mf_api_client/src/model/mf_shift_write.dart';
import 'package:mf_api_client/src/model/mf_shifts200_response.dart';
import 'package:mf_api_client/src/model/mf_sync_bootstrap.dart';
import 'package:mf_api_client/src/model/mf_sync_item.dart';
import 'package:mf_api_client/src/model/mf_sync_mutation.dart';
import 'package:mf_api_client/src/model/mf_sync_pull.dart';
import 'package:mf_api_client/src/model/mf_sync_pull_changes_inner.dart';
import 'package:mf_api_client/src/model/mf_sync_push.dart';
import 'package:mf_api_client/src/model/mf_sync_push_response.dart';
import 'package:mf_api_client/src/model/mf_sync_push_response_results_inner.dart';
import 'package:mf_api_client/src/model/mf_system_health.dart';
import 'package:mf_api_client/src/model/mf_system_health_jobs_inner.dart';
import 'package:mf_api_client/src/model/mf_temporary_password.dart';
import 'package:mf_api_client/src/model/mf_timeline_item.dart';
import 'package:mf_api_client/src/model/mf_tracking_token.dart';
import 'package:mf_api_client/src/model/mf_transfer.dart';
import 'package:mf_api_client/src/model/mf_user.dart';
import 'package:mf_api_client/src/model/mf_user_create.dart';
import 'package:mf_api_client/src/model/mf_user_create201_response.dart';
import 'package:mf_api_client/src/model/mf_user_device.dart';
import 'package:mf_api_client/src/model/mf_user_patch.dart';
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:mf_api_client/src/model/mf_users200_response.dart';
import 'package:mf_api_client/src/model/mf_visit.dart';
import 'package:mf_api_client/src/model/mf_visit_write.dart';
import 'package:mf_api_client/src/model/mf_visits200_response.dart';
import 'package:mf_api_client/src/model/mf_visits_summary200_response.dart';
import 'package:mf_api_client/src/model/problem.dart';

final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

  ReturnType deserialize<ReturnType, BaseType>(dynamic value, String targetType, {bool growable= true}) {
      switch (targetType) {
        case 'String':
          return '$value' as ReturnType;
        case 'int':
          return (value is int ? value : int.parse('$value')) as ReturnType;
        case 'bool':
          if (value is bool) {
            return value as ReturnType;
          }
          final valueString = '$value'.toLowerCase();
          return (valueString == 'true' || valueString == '1') as ReturnType;
        case 'double':
          return (value is double ? value : double.parse('$value')) as ReturnType;
        case 'I18nText':
          return I18nText.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MapConfig':
          return MapConfig.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MapConfigFallback':
          return MapConfigFallback.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MapConfigOffline':
          return MapConfigOffline.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MapProviderId':
          
          
        case 'MfAddress':
          return MfAddress.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAdjustment':
          return MfAdjustment.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAdjustmentCreate':
          return MfAdjustmentCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAppConfig':
          return MfAppConfig.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAppConfigOrg':
          return MfAppConfigOrg.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAssignee':
          return MfAssignee.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAttendanceCorrection':
          return MfAttendanceCorrection.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAttendanceDay':
          return MfAttendanceDay.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAttendanceDays200Response':
          return MfAttendanceDays200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAttendanceDays200ResponseSummary':
          return MfAttendanceDays200ResponseSummary.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAttendanceEvent':
          return MfAttendanceEvent.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAttendanceEventCreate':
          return MfAttendanceEventCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAttendanceEventCreate201Response':
          return MfAttendanceEventCreate201Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAttendanceEvents200Response':
          return MfAttendanceEvents200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAttendanceMonth200Response':
          return MfAttendanceMonth200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAttendanceOverride':
          return MfAttendanceOverride.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAudit200Response':
          return MfAudit200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAuditEntry':
          return MfAuditEntry.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfAuthResponse':
          return MfAuthResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfBranch':
          return MfBranch.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfBranchCreate':
          return MfBranchCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfBranchPatch':
          return MfBranchPatch.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfBranchRef':
          return MfBranchRef.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfBranches200Response':
          return MfBranches200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfBulkAssign':
          return MfBulkAssign.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCollection':
          return MfCollection.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCollectionConflicts200Response':
          return MfCollectionConflicts200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCollectionCreate':
          return MfCollectionCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCollectionCustomer':
          return MfCollectionCustomer.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCollectionFlag':
          
          
        case 'MfCollectionPage':
          return MfCollectionPage.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCollectionPageTotals':
          return MfCollectionPageTotals.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCollectionResolution':
          return MfCollectionResolution.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCollectionResolve':
          return MfCollectionResolve.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCollectionStatus':
          
          
        case 'MfCollectionVoid':
          return MfCollectionVoid.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomer':
          return MfCustomer.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerAllOfPhoto':
          return MfCustomerAllOfPhoto.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerClose':
          return MfCustomerClose.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerCreate':
          return MfCustomerCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerCreateLoan':
          return MfCustomerCreateLoan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerHistory200Response':
          return MfCustomerHistory200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerListItem':
          return MfCustomerListItem.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerListItemActivity':
          return MfCustomerListItemActivity.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerListItemLocation':
          return MfCustomerListItemLocation.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerListItemPromiseCycle':
          return MfCustomerListItemPromiseCycle.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerListItemTotals':
          return MfCustomerListItemTotals.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerLocationSet200Response':
          return MfCustomerLocationSet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerPage':
          return MfCustomerPage.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerPageTotals':
          return MfCustomerPageTotals.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerPatch':
          return MfCustomerPatch.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerPhonesAdd200Response':
          return MfCustomerPhonesAdd200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfCustomerTimeline200Response':
          return MfCustomerTimeline200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfDashboardOverview':
          return MfDashboardOverview.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfDecision':
          return MfDecision.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfDevice':
          return MfDevice.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfDevices200Response':
          return MfDevices200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfDuplicatesCheck':
          return MfDuplicatesCheck.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfDuplicatesResult':
          return MfDuplicatesResult.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfEffectivePermission':
          return MfEffectivePermission.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfEnumWeeklyOffDays':
          
          
        case 'MfExportRequest':
          return MfExportRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfFlag':
          return MfFlag.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfFlagSet':
          return MfFlagSet.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfFlags200Response':
          return MfFlags200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfGeoFix':
          return MfGeoFix.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfGuarantor':
          return MfGuarantor.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfHoliday':
          return MfHoliday.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfHolidayCreate':
          return MfHolidayCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfHolidays200Response':
          return MfHolidays200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfInbox200Response':
          return MfInbox200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfInboxItem':
          return MfInboxItem.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfInboxSnooze':
          return MfInboxSnooze.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfJob':
          return MfJob.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLeaveCreate':
          return MfLeaveCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLeaveRequest':
          return MfLeaveRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLeaveRequestBranch':
          return MfLeaveRequestBranch.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLeaveRequests200Response':
          return MfLeaveRequests200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLoan':
          return MfLoan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLoanCreate':
          return MfLoanCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLoanDetail':
          return MfLoanDetail.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLoanLinesInner':
          return MfLoanLinesInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLoanListItem':
          return MfLoanListItem.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLoanListItemAllOfCustomer':
          return MfLoanListItemAllOfCustomer.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLoanPatch':
          return MfLoanPatch.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLoanPlan':
          return MfLoanPlan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLoanPlanInput':
          return MfLoanPlanInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLoans200Response':
          return MfLoans200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLocationLatest200Response':
          return MfLocationLatest200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLocationPoints':
          return MfLocationPoints.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLocationPointsPointsInner':
          return MfLocationPointsPointsInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLocationResult':
          return MfLocationResult.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLocationResultRejectedInner':
          return MfLocationResultRejectedInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLocationStateRequest':
          return MfLocationStateRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLoginRequest':
          return MfLoginRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLoginRequestDevice':
          return MfLoginRequestDevice.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfLogoutRequest':
          return MfLogoutRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfMapPins':
          return MfMapPins.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfMapPinsPinsInner':
          return MfMapPinsPinsInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfMe':
          return MfMe.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfMediaConfirm200Response':
          return MfMediaConfirm200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfMediaPurge':
          return MfMediaPurge.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfMediaUpload':
          return MfMediaUpload.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfMediaUploadRequest':
          return MfMediaUploadRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfMediaUrl':
          return MfMediaUrl.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfMemberRef':
          return MfMemberRef.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfName':
          return MfName.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfNote':
          return MfNote.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfNoteWrite':
          return MfNoteWrite.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfNotes200Response':
          return MfNotes200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfNotice':
          return MfNotice.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfNoticeAudience':
          return MfNoticeAudience.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfNoticeCreate':
          return MfNoticeCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfNoticeCreatedBy':
          return MfNoticeCreatedBy.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfNoticeRecipients200Response':
          return MfNoticeRecipients200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfNoticeRecipients200ResponseItemsInner':
          return MfNoticeRecipients200ResponseItemsInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfNotices200Response':
          return MfNotices200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfNotification':
          return MfNotification.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfNotifications200Response':
          return MfNotifications200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfNotificationsRead':
          return MfNotificationsRead.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfOverride':
          return MfOverride.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfOverrideBulk':
          return MfOverrideBulk.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfOverrideBulkItemsInner':
          return MfOverrideBulkItemsInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPasswordChange':
          return MfPasswordChange.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPayState':
          
          
        case 'MfPermissionDef':
          return MfPermissionDef.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPhone':
          return MfPhone.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPhonesWrite':
          return MfPhonesWrite.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPhonesWriteNumbersInner':
          return MfPhonesWriteNumbersInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPinDecision':
          return MfPinDecision.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPinProposal':
          return MfPinProposal.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPinProposalCreate':
          return MfPinProposalCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPinProposalResult':
          return MfPinProposalResult.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPinProposals200Response':
          return MfPinProposals200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPinProposalsMine200Response':
          return MfPinProposalsMine200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPlace':
          return MfPlace.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPlaceCreate':
          return MfPlaceCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPlacePatch':
          return MfPlacePatch.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPlaces200Response':
          return MfPlaces200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPoint':
          return MfPoint.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPromise':
          return MfPromise.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPromiseCancel':
          return MfPromiseCancel.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPromiseCreate':
          return MfPromiseCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPromiseCustomer':
          return MfPromiseCustomer.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPromiseDetail':
          return MfPromiseDetail.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPromiseResolve':
          return MfPromiseResolve.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPromiseSummary':
          return MfPromiseSummary.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPromises200Response':
          return MfPromises200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfPushToken':
          return MfPushToken.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfRbacEffective200Response':
          return MfRbacEffective200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfRbacOverrideBranchBulk200Response':
          return MfRbacOverrideBranchBulk200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfRbacOverridesBranchList200Response':
          return MfRbacOverridesBranchList200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfRbacOverridesBranchList200ResponseItemsInner':
          return MfRbacOverridesBranchList200ResponseItemsInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfRbacOverridesBranchList200ResponseItemsInnerUpdatedBy':
          return MfRbacOverridesBranchList200ResponseItemsInnerUpdatedBy.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfRbacPermissions200Response':
          return MfRbacPermissions200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfReason':
          return MfReason.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfReasonRequired':
          return MfReasonRequired.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfReceiptBlock':
          return MfReceiptBlock.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfReceiptBlockRequest':
          return MfReceiptBlockRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfRefreshRequest':
          return MfRefreshRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfReportPortfolioTrend200Response':
          return MfReportPortfolioTrend200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfReportPortfolioTrend200ResponseItemsInner':
          return MfReportPortfolioTrend200ResponseItemsInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfReportRows':
          return MfReportRows.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSamities200Response':
          return MfSamities200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSamity':
          return MfSamity.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSamityCreate':
          return MfSamityCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSamityPatch':
          return MfSamityPatch.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSamityRef':
          return MfSamityRef.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSchedule':
          return MfSchedule.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSearchResult':
          return MfSearchResult.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSession':
          return MfSession.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSessions200Response':
          return MfSessions200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSettings':
          return MfSettings.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSettingsBranchOverridesInner':
          return MfSettingsBranchOverridesInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSettingsPatch':
          return MfSettingsPatch.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfShift':
          return MfShift.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfShiftWrite':
          return MfShiftWrite.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfShifts200Response':
          return MfShifts200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSyncBootstrap':
          return MfSyncBootstrap.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSyncItem':
          return MfSyncItem.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSyncItemEntity':
          
          
        case 'MfSyncMutation':
          return MfSyncMutation.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSyncMutationEntity':
          
          
        case 'MfSyncPull':
          return MfSyncPull.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSyncPullChangesInner':
          return MfSyncPullChangesInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSyncPush':
          return MfSyncPush.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSyncPushResponse':
          return MfSyncPushResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSyncPushResponseResultsInner':
          return MfSyncPushResponseResultsInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSystemHealth':
          return MfSystemHealth.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfSystemHealthJobsInner':
          return MfSystemHealthJobsInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfTemporaryPassword':
          return MfTemporaryPassword.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfTimelineItem':
          return MfTimelineItem.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfTrackingToken':
          return MfTrackingToken.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfTransfer':
          return MfTransfer.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfUser':
          return MfUser.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfUserCreate':
          return MfUserCreate.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfUserCreate201Response':
          return MfUserCreate201Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfUserDevice':
          return MfUserDevice.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfUserPatch':
          return MfUserPatch.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfUserRef':
          return MfUserRef.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfUsers200Response':
          return MfUsers200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfVisit':
          return MfVisit.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfVisitWrite':
          return MfVisitWrite.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfVisits200Response':
          return MfVisits200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MfVisitsSummary200Response':
          return MfVisitsSummary200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PayState':
          
          
        case 'Problem':
          return Problem.fromJson(value as Map<String, dynamic>) as ReturnType;
        default:
          RegExpMatch? match;

          if (value is List && (match = _regList.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toList(growable: growable) as ReturnType;
          }
          if (value is Set && (match = _regSet.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toSet() as ReturnType;
          }
          if (value is Map && (match = _regMap.firstMatch(targetType)) != null) {
            targetType = match![1]!.trim(); // ignore: parameter_assignments
            return Map<String, BaseType>.fromIterables(
              value.keys as Iterable<String>,
              value.values.map((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable)),
            ) as ReturnType;
          }
          break;
    }
    throw Exception('Cannot deserialize');
  }