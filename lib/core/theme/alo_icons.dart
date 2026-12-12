// ignore_for_file: constant_identifier_names
import 'package:flutter/widgets.dart';

/// Every icon the app draws (design guide §2.5): Phosphor glyphs (MIT, fonts bundled in `assets/fonts`), regular
/// weight, and the fill weight where the glyph is an active or status mark. Screens name icons only through this
/// class; Material `Icons` is not used. The names are those the screens already used, so a glyph can be re-drawn
/// in one place.
abstract final class AloIcons {
  static const _r = 'Phosphor';
  static const _f = 'PhosphorFill';

  /// bank
  static const IconData account_balance_rounded = IconData(0xe0b4, fontFamily: _r);
  /// wallet
  static const IconData account_balance_wallet_rounded = IconData(0xe68a, fontFamily: _r);
  /// phonePlus
  static const IconData add_call = IconData(0xec56, fontFamily: _r);
  /// mapPinPlus
  static const IconData add_location_alt_rounded = IconData(0xe314, fontFamily: _r);
  /// plus
  static const IconData add_rounded = IconData(0xe3d4, fontFamily: _r);
  /// shieldStar
  static const IconData admin_panel_settings_outlined = IconData(0xec34, fontFamily: _r);
  /// shieldStar (fill)
  static const IconData admin_panel_settings_rounded = IconData(0xec34, fontFamily: _f);
  /// arrowLeft
  static const IconData arrow_back_rounded = IconData(0xe058, fontFamily: _r);
  /// arrowRight
  static const IconData arrow_forward_rounded = IconData(0xe06c, fontFamily: _r);
  /// arrowUUpLeft
  static const IconData assignment_return_rounded = IconData(0xe08a, fontFamily: _r);
  /// trash
  static const IconData auto_delete_rounded = IconData(0xe4a6, fontFamily: _r);
  /// backspace
  static const IconData backspace_rounded = IconData(0xe0ae, fontFamily: _r);
  /// identificationCard
  static const IconData badge_rounded = IconData(0xe2c8, fontFamily: _r);
  /// batteryWarning
  static const IconData battery_alert_rounded = IconData(0xe0c8, fontFamily: _r);
  /// batteryCharging
  static const IconData battery_charging_full_rounded = IconData(0xe0ba, fontFamily: _r);
  /// batteryPlus
  static const IconData battery_saver_rounded = IconData(0xe808, fontFamily: _r);
  /// umbrella
  static const IconData beach_access_rounded = IconData(0xe684, fontFamily: _r);
  /// prohibit
  static const IconData block_rounded = IconData(0xe3de, fontFamily: _r);
  /// lightning
  static const IconData bolt_rounded = IconData(0xe2de, fontFamily: _r);
  /// buildings
  static const IconData business_rounded = IconData(0xe102, fontFamily: _r);
  /// calendarDots
  static const IconData calendar_month_rounded = IconData(0xe7b4, fontFamily: _r);
  /// calendarBlank
  static const IconData calendar_today_rounded = IconData(0xe10a, fontFamily: _r);
  /// arrowUpRight
  static const IconData call_made_rounded = IconData(0xe092, fontFamily: _r);
  /// phone
  static const IconData call_rounded = IconData(0xe3b8, fontFamily: _r);
  /// megaphone
  static const IconData campaign_rounded = IconData(0xe324, fontFamily: _r);
  /// xCircle (fill)
  static const IconData cancel_rounded = IconData(0xe4f8, fontFamily: _f);
  /// checkCircle
  static const IconData check_circle_outline_rounded = IconData(0xe184, fontFamily: _r);
  /// checkCircle (fill)
  static const IconData check_circle_rounded = IconData(0xe184, fontFamily: _f);
  /// check
  static const IconData check_rounded = IconData(0xe182, fontFamily: _r);
  /// listChecks
  static const IconData checklist_rounded = IconData(0xeadc, fontFamily: _r);
  /// caretLeft
  static const IconData chevron_left_rounded = IconData(0xe138, fontFamily: _r);
  /// caretRight
  static const IconData chevron_right_rounded = IconData(0xe13a, fontFamily: _r);
  /// circle (fill)
  static const IconData circle = IconData(0xe18a, fontFamily: _f);
  /// x
  static const IconData close_rounded = IconData(0xe4f6, fontFamily: _r);
  /// cloudCheck
  static const IconData cloud_done_rounded = IconData(0xe1b0, fontFamily: _r);
  /// cloudArrowDown
  static const IconData cloud_download_rounded = IconData(0xe1ac, fontFamily: _r);
  /// cloudSlash
  static const IconData cloud_off_rounded = IconData(0xe1b6, fontFamily: _r);
  /// cloudArrowUp
  static const IconData cloud_sync_rounded = IconData(0xe1ae, fontFamily: _r);
  /// cloudArrowUp
  static const IconData cloud_upload_outlined = IconData(0xe1ae, fontFamily: _r);
  /// cloudArrowUp (fill)
  static const IconData cloud_upload_rounded = IconData(0xe1ae, fontFamily: _f);
  /// coffee
  static const IconData coffee_rounded = IconData(0xe1c2, fontFamily: _r);
  /// clipboardText
  static const IconData content_paste_rounded = IconData(0xe198, fontFamily: _r);
  /// moon
  static const IconData dark_mode_rounded = IconData(0xe330, fontFamily: _r);
  /// trash
  static const IconData delete_outline_rounded = IconData(0xe4a6, fontFamily: _r);
  /// bus
  static const IconData directions_bus_rounded = IconData(0xe106, fontFamily: _r);
  /// signpost
  static const IconData directions_rounded = IconData(0xe89c, fontFamily: _r);
  /// personSimpleRun
  static const IconData directions_run_rounded = IconData(0xe730, fontFamily: _r);
  /// personSimpleWalk
  static const IconData directions_walk_rounded = IconData(0xe73a, fontFamily: _r);
  /// hardDrives
  static const IconData dns_rounded = IconData(0xe2a0, fontFamily: _r);
  /// checks
  static const IconData done_all_rounded = IconData(0xe53a, fontFamily: _r);
  /// door
  static const IconData door_front_door_rounded = IconData(0xe61c, fontFamily: _r);
  /// downloadSimple
  static const IconData downloading_rounded = IconData(0xe20c, fontFamily: _r);
  /// mapPinArea
  static const IconData edit_location_alt_rounded = IconData(0xee3a, fontFamily: _r);
  /// notePencil
  static const IconData edit_note_rounded = IconData(0xe34c, fontFamily: _r);
  /// pencilSimple
  static const IconData edit_rounded = IconData(0xe3b4, fontFamily: _r);
  /// trophy
  static const IconData emoji_events_rounded = IconData(0xe67e, fontFamily: _r);
  /// warningCircle
  static const IconData error_outline_rounded = IconData(0xe4e2, fontFamily: _r);
  /// warningCircle (fill)
  static const IconData error_rounded = IconData(0xe4e2, fontFamily: _f);
  /// calendarCheck
  static const IconData event_available_rounded = IconData(0xe712, fontFamily: _r);
  /// calendarX
  static const IconData event_busy_rounded = IconData(0xe10c, fontFamily: _r);
  /// calendarPlus
  static const IconData event_repeat_rounded = IconData(0xe714, fontFamily: _r);
  /// calendar
  static const IconData event_rounded = IconData(0xe108, fontFamily: _r);
  /// caretUp
  static const IconData expand_less_rounded = IconData(0xe13c, fontFamily: _r);
  /// caretDown
  static const IconData expand_more_rounded = IconData(0xe136, fontFamily: _r);
  /// smiley
  static const IconData face_rounded = IconData(0xe436, fontFamily: _r);
  /// flag (fill)
  static const IconData flag_rounded = IconData(0xe244, fontFamily: _f);
  /// gavel
  static const IconData gavel_rounded = IconData(0xea32, fontFamily: _r);
  /// shieldWarning
  static const IconData gpp_maybe_rounded = IconData(0xe412, fontFamily: _r);
  /// gpsFix
  static const IconData gps_fixed_rounded = IconData(0xedd6, fontFamily: _r);
  /// gpsSlash
  static const IconData gps_off_rounded = IconData(0xedd4, fontFamily: _r);
  /// usersThree
  static const IconData groups_rounded = IconData(0xe68e, fontFamily: _r);
  /// handshake
  static const IconData handshake_outlined = IconData(0xe582, fontFamily: _r);
  /// handshake (fill)
  static const IconData handshake_rounded = IconData(0xe582, fontFamily: _f);
  /// heartBreak
  static const IconData heart_broken_rounded = IconData(0xebe8, fontFamily: _r);
  /// clockCounterClockwise
  static const IconData history_rounded = IconData(0xe1a0, fontFamily: _r);
  /// houseLine
  static const IconData home_work_rounded = IconData(0xe2c4, fontFamily: _r);
  /// hourglassLow
  static const IconData hourglass_bottom_rounded = IconData(0xe2b6, fontFamily: _r);
  /// hourglassHigh
  static const IconData hourglass_top_rounded = IconData(0xe2b4, fontFamily: _r);
  /// userCheck
  static const IconData how_to_reg_rounded = IconData(0xeafa, fontFamily: _r);
  /// tray
  static const IconData inbox_rounded = IconData(0xe4aa, fontFamily: _r);
  /// circleHalf
  static const IconData incomplete_circle_rounded = IconData(0xe18c, fontFamily: _r);
  /// info
  static const IconData info_outline_rounded = IconData(0xe2ce, fontFamily: _r);
  /// info (fill)
  static const IconData info_rounded = IconData(0xe2ce, fontFamily: _f);
  /// chartLineUp
  static const IconData insights_rounded = IconData(0xe156, fontFamily: _r);
  /// package
  static const IconData inventory_2_rounded = IconData(0xe390, fontFamily: _r);
  /// key
  static const IconData key_rounded = IconData(0xe2d6, fontFamily: _r);
  /// listBullets
  static const IconData list_alt_rounded = IconData(0xe2f2, fontFamily: _r);
  /// firstAid
  static const IconData local_hospital_rounded = IconData(0xe56e, fontFamily: _r);
  /// gpsSlash
  static const IconData location_disabled_rounded = IconData(0xedd4, fontFamily: _r);
  /// mapPinSimple
  static const IconData location_off_rounded = IconData(0xee3e, fontFamily: _r);
  /// mapPin (fill)
  static const IconData location_on_rounded = IconData(0xe316, fontFamily: _f);
  /// lockKey
  static const IconData lock_clock_rounded = IconData(0xe2fe, fontFamily: _r);
  /// lock
  static const IconData lock_outline_rounded = IconData(0xe2fa, fontFamily: _r);
  /// lockKey
  static const IconData lock_person_rounded = IconData(0xe2fe, fontFamily: _r);
  /// lock (fill)
  static const IconData lock_rounded = IconData(0xe2fa, fontFamily: _f);
  /// signIn
  static const IconData login_rounded = IconData(0xe428, fontFamily: _r);
  /// signOut
  static const IconData logout_rounded = IconData(0xe42a, fontFamily: _r);
  /// mapTrifold
  static const IconData map_outlined = IconData(0xe31a, fontFamily: _r);
  /// mapTrifold (fill)
  static const IconData map_rounded = IconData(0xe31a, fontFamily: _f);
  /// envelopeSimple
  static const IconData mark_email_unread_rounded = IconData(0xe218, fontFamily: _r);
  /// dotsThree
  static const IconData more_horiz_rounded = IconData(0xe1fe, fontFamily: _r);
  /// clockCountdown
  static const IconData more_time_rounded = IconData(0xed2c, fontFamily: _r);
  /// mosque
  static const IconData mosque_rounded = IconData(0xecee, fontFamily: _r);
  /// trendUp
  static const IconData moving_rounded = IconData(0xe4ae, fontFamily: _r);
  /// crosshair
  static const IconData my_location_rounded = IconData(0xe1d6, fontFamily: _r);
  /// navigationArrow
  static const IconData near_me_rounded = IconData(0xeade, fontFamily: _r);
  /// moonStars
  static const IconData nights_stay_rounded = IconData(0xe58e, fontFamily: _r);
  /// cameraSlash
  static const IconData no_photography_rounded = IconData(0xe110, fontFamily: _r);
  /// bellRinging
  static const IconData notifications_active_rounded = IconData(0xe5e8, fontFamily: _r);
  /// bell
  static const IconData notifications_none_rounded = IconData(0xe0ce, fontFamily: _r);
  /// bell
  static const IconData notifications_rounded = IconData(0xe0ce, fontFamily: _r);
  /// arrowSquareOut
  static const IconData open_in_new_rounded = IconData(0xe5de, fontFamily: _r);
  /// arrowsOutCardinal
  static const IconData open_with_rounded = IconData(0xe0a4, fontFamily: _r);
  /// flag
  static const IconData outlined_flag_rounded = IconData(0xe244, fontFamily: _r);
  /// password
  static const IconData password_rounded = IconData(0xe752, fontFamily: _r);
  /// money
  static const IconData payments_outlined = IconData(0xe588, fontFamily: _r);
  /// money (fill)
  static const IconData payments_rounded = IconData(0xe588, fontFamily: _f);
  /// users
  static const IconData people_alt_outlined = IconData(0xe4d6, fontFamily: _r);
  /// users (fill)
  static const IconData people_alt_rounded = IconData(0xe4d6, fontFamily: _f);
  /// user
  static const IconData person_outline_rounded = IconData(0xe4c2, fontFamily: _r);
  /// mapPinArea
  static const IconData person_pin_circle_rounded = IconData(0xee3a, fontFamily: _r);
  /// user (fill)
  static const IconData person_rounded = IconData(0xe4c2, fontFamily: _f);
  /// userFocus
  static const IconData person_search_rounded = IconData(0xe6fc, fontFamily: _r);
  /// deviceMobile
  static const IconData phone_android_rounded = IconData(0xe1e0, fontFamily: _r);
  /// phoneSlash
  static const IconData phone_disabled_rounded = IconData(0xe3c2, fontFamily: _r);
  /// deviceMobile
  static const IconData phone_iphone_rounded = IconData(0xe1e0, fontFamily: _r);
  /// phoneX
  static const IconData phone_locked_rounded = IconData(0xe3c4, fontFamily: _r);
  /// phoneX
  static const IconData phone_missed_rounded = IconData(0xe3c4, fontFamily: _r);
  /// userFocus
  static const IconData photo_camera_front_rounded = IconData(0xe6fc, fontFamily: _r);
  /// camera
  static const IconData photo_camera_rounded = IconData(0xe10e, fontFamily: _r);
  /// filePdf
  static const IconData picture_as_pdf_rounded = IconData(0xe702, fontFamily: _r);
  /// mapPinLine
  static const IconData pin_drop_rounded = IconData(0xe318, fontFamily: _r);
  /// numpad
  static const IconData pin_rounded = IconData(0xe3c8, fontFamily: _r);
  /// mapPin
  static const IconData place_rounded = IconData(0xe316, fontFamily: _r);
  /// play (fill)
  static const IconData play_arrow_rounded = IconData(0xe3d0, fontFamily: _f);
  /// playCircle (fill)
  static const IconData play_circle_rounded = IconData(0xe3d2, fontFamily: _f);
  /// exclamationMark
  static const IconData priority_high_rounded = IconData(0xee44, fontFamily: _r);
  /// shieldCheck
  static const IconData privacy_tip_rounded = IconData(0xe40c, fontFamily: _r);
  /// radioButton (fill)
  static const IconData radio_button_checked_rounded = IconData(0xeb08, fontFamily: _f);
  /// circle
  static const IconData radio_button_unchecked_rounded = IconData(0xe18a, fontFamily: _r);
  /// receipt
  static const IconData receipt_long_outlined = IconData(0xe3ec, fontFamily: _r);
  /// receipt (fill)
  static const IconData receipt_long_rounded = IconData(0xe3ec, fontFamily: _f);
  /// arrowClockwise
  static const IconData refresh_rounded = IconData(0xe036, fontFamily: _r);
  /// arrowCounterClockwise
  static const IconData replay_rounded = IconData(0xe038, fontFamily: _r);
  /// rocketLaunch
  static const IconData rocket_launch_rounded = IconData(0xe3fe, fontFamily: _r);
  /// piggyBank
  static const IconData savings_rounded = IconData(0xea04, fontFamily: _r);
  /// clock
  static const IconData schedule_rounded = IconData(0xe19a, fontFamily: _r);
  /// graduationCap
  static const IconData school_rounded = IconData(0xe62c, fontFamily: _r);
  /// magnifyingGlass
  static const IconData search_rounded = IconData(0xe30c, fontFamily: _r);
  /// paperPlaneRight
  static const IconData send_rounded = IconData(0xe396, fontFamily: _r);
  /// smileySad
  static const IconData sentiment_very_dissatisfied_rounded = IconData(0xe43e, fontFamily: _r);
  /// gearSix
  static const IconData settings_rounded = IconData(0xe272, fontFamily: _r);
  /// gearFine
  static const IconData settings_suggest_rounded = IconData(0xe87c, fontFamily: _r);
  /// mapPinArea
  static const IconData share_location_rounded = IconData(0xee3a, fontFamily: _r);
  /// shareNetwork
  static const IconData share_rounded = IconData(0xe408, fontFamily: _r);
  /// basket
  static const IconData shopping_basket_rounded = IconData(0xe964, fontFamily: _r);
  /// signpost
  static const IconData signpost_rounded = IconData(0xe89c, fontFamily: _r);
  /// deviceMobile
  static const IconData smartphone_rounded = IconData(0xe1e0, fontFamily: _r);
  /// gauge
  static const IconData speed_rounded = IconData(0xe628, fontFamily: _r);
  /// note
  static const IconData sticky_note_2_rounded = IconData(0xe348, fontFamily: _r);
  /// stopCircle (fill)
  static const IconData stop_circle_rounded = IconData(0xe46e, fontFamily: _f);
  /// stop (fill)
  static const IconData stop_rounded = IconData(0xe46c, fontFamily: _f);
  /// storefront
  static const IconData store_rounded = IconData(0xe470, fontFamily: _r);
  /// storefront
  static const IconData storefront_rounded = IconData(0xe470, fontFamily: _r);
  /// arrowsLeftRight
  static const IconData swap_horiz_rounded = IconData(0xe0a0, fontFamily: _r);
  /// arrowsDownUp
  static const IconData swap_vert_rounded = IconData(0xe098, fontFamily: _r);
  /// cloudWarning
  static const IconData sync_problem_rounded = IconData(0xea98, fontFamily: _r);
  /// arrowsClockwise
  static const IconData sync_rounded = IconData(0xe094, fontFamily: _r);
  /// deviceMobileCamera
  static const IconData system_update_rounded = IconData(0xe1e2, fontFamily: _r);
  /// hash
  static const IconData tag_rounded = IconData(0xe2a2, fontFamily: _r);
  /// checkCircle
  static const IconData task_alt_rounded = IconData(0xe184, fontFamily: _r);
  /// timer
  static const IconData timelapse_rounded = IconData(0xe492, fontFamily: _r);
  /// clockAfternoon
  static const IconData timer_off_rounded = IconData(0xe19c, fontFamily: _r);
  /// sunHorizon
  static const IconData today_outlined = IconData(0xe5b6, fontFamily: _r);
  /// sunHorizon (fill)
  static const IconData today_rounded = IconData(0xe5b6, fontFamily: _f);
  /// handTap
  static const IconData touch_app_rounded = IconData(0xec90, fontFamily: _r);
  /// translate
  static const IconData translate_rounded = IconData(0xe4a2, fontFamily: _r);
  /// arrowUUpLeft
  static const IconData undo_rounded = IconData(0xe08a, fontFamily: _r);
  /// sealCheck (fill)
  static const IconData verified_rounded = IconData(0xe606, fontFamily: _f);
  /// shieldCheck (fill)
  static const IconData verified_user_rounded = IconData(0xe40c, fontFamily: _f);
  /// rows
  static const IconData view_list_rounded = IconData(0xe5a2, fontFamily: _r);
  /// eyeSlash
  static const IconData visibility_off_rounded = IconData(0xe224, fontFamily: _r);
  /// eye
  static const IconData visibility_rounded = IconData(0xe220, fontFamily: _r);
  /// warning
  static const IconData warning_amber_rounded = IconData(0xe4e0, fontFamily: _r);
  /// sun
  static const IconData wb_sunny_rounded = IconData(0xe472, fontFamily: _r);
  /// sunHorizon
  static const IconData wb_twilight_rounded = IconData(0xe5b6, fontFamily: _r);
  /// mapPinArea
  static const IconData where_to_vote_outlined = IconData(0xee3a, fontFamily: _r);
  /// mapPinArea (fill)
  static const IconData where_to_vote_rounded = IconData(0xee3a, fontFamily: _f);
  /// wifiSlash
  static const IconData wifi_off_rounded = IconData(0xe4f2, fontFamily: _r);
  /// wifiHigh
  static const IconData wifi_rounded = IconData(0xe4ea, fontFamily: _r);
  /// briefcase
  static const IconData work_history_rounded = IconData(0xe0ee, fontFamily: _r);
  /// briefcaseMetal
  static const IconData work_off_rounded = IconData(0xe5f2, fontFamily: _r);
  /// briefcase (fill)
  static const IconData work_rounded = IconData(0xe0ee, fontFamily: _f);
  /// mapPinSimple
  static const IconData wrong_location_rounded = IconData(0xee3e, fontFamily: _r);
}
