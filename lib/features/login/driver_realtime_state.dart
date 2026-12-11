import 'driver_trip_offer.dart';
import 'driver_vehicle_display.dart';

class DriverRealtimeState {
  final bool online;
  final bool connecting;

  final bool availabilityDesired;

  final String? errorCode;

  final List<DriverTripOffer> pendingOffers;

  final String? processingOfferTripId;

  final bool processingIsAccept;

  final Map<String, String> offersErrorCodeByTripId;
  final Map<String, String> offersErrorMessageByTripId;

  final DriverActiveTrip? activeTrip;

  final DriverActiveTrip? tripPendingRating;

  final String? ignoreActiveTripRestoreTripId;
  final int? ignoreActiveTripRestoreUntilMs;

  final String? lastCompletedTripId;

  final String? processingTripAction;

  final String? tripErrorMessage;

  final String? tripErrorCode;
  final int? arrivalReminderCooldownUntilMs;
  final String? arrivalReminderErrorCode;

  final double? driverLat;
  final double? driverLng;
  final double? driverBearing;

  final String? driverDisplayName;

  final String? driverVehicleLabel;

  final DriverVehicleParts? driverVehicleParts;

  final double? driverRating;

  final String? driverPictureProfile;

  final DateTime? driverPictureExpiresAt;
  final List<DriverTripChatMessage> chatMessages;
  final String? tripChatErrorCode;

  final bool goOnlineBlocked;

  final String? goOnlineBlockReason;
  final bool accountBlocked;
  final String? accountBlockReason;
  final bool insufficientCreditsToGoOnline;
  final double minCreditsToGoOnline;
  final double driverCreditsBalance;

  final bool? hasVehicleRegistered;

  final bool creditsOnlineGateEnabled;

  static const Object copyWithUnset = Object();

  const DriverRealtimeState({
    required this.online,
    required this.connecting,
    this.availabilityDesired = false,
    this.errorCode,
    this.pendingOffers = const [],
    this.processingOfferTripId,
    this.processingIsAccept = true,
    this.offersErrorCodeByTripId = const {},
    this.offersErrorMessageByTripId = const {},
    this.activeTrip,
    this.tripPendingRating,
    this.ignoreActiveTripRestoreTripId,
    this.ignoreActiveTripRestoreUntilMs,
    this.lastCompletedTripId,
    this.processingTripAction,
    this.tripErrorMessage,
    this.tripErrorCode,
    this.arrivalReminderCooldownUntilMs,
    this.arrivalReminderErrorCode,
    this.driverLat,
    this.driverLng,
    this.driverBearing,
    this.driverDisplayName,
    this.driverVehicleLabel,
    this.driverVehicleParts,
    this.driverRating,
    this.driverPictureProfile,
    this.driverPictureExpiresAt,
    this.chatMessages = const [],
    this.tripChatErrorCode,
    this.goOnlineBlocked = false,
    this.goOnlineBlockReason,
    this.accountBlocked = false,
    this.accountBlockReason,
    this.insufficientCreditsToGoOnline = false,
    this.minCreditsToGoOnline = 0,
    this.driverCreditsBalance = 0,
    this.hasVehicleRegistered,
    this.creditsOnlineGateEnabled = false,
  });

  DriverRealtimeState copyWith({
    bool? online,
    bool? connecting,
    bool? availabilityDesired,
    String? errorCode,
    List<DriverTripOffer>? pendingOffers,
    Object? processingOfferTripId = copyWithUnset,
    bool? processingIsAccept,
    Map<String, String>? offersErrorCodeByTripId,
    Map<String, String>? offersErrorMessageByTripId,
    Object? activeTrip = copyWithUnset,
    Object? tripPendingRating = copyWithUnset,
    Object? ignoreActiveTripRestoreTripId = copyWithUnset,
    Object? ignoreActiveTripRestoreUntilMs = copyWithUnset,
    Object? lastCompletedTripId = copyWithUnset,
    Object? processingTripAction = copyWithUnset,
    String? tripErrorMessage,
    String? tripErrorCode,
    Object? arrivalReminderCooldownUntilMs = copyWithUnset,
    String? arrivalReminderErrorCode,
    Object? driverLat = copyWithUnset,
    Object? driverLng = copyWithUnset,
    Object? driverBearing = copyWithUnset,
    Object? driverDisplayName = copyWithUnset,
    Object? driverVehicleLabel = copyWithUnset,
    Object? driverVehicleParts = copyWithUnset,
    Object? driverRating = copyWithUnset,
    Object? driverPictureProfile = copyWithUnset,
    Object? driverPictureExpiresAt = copyWithUnset,
    List<DriverTripChatMessage>? chatMessages,
    String? tripChatErrorCode,
    bool? goOnlineBlocked,
    Object? goOnlineBlockReason = copyWithUnset,
    bool? accountBlocked,
    Object? accountBlockReason = copyWithUnset,
    bool? insufficientCreditsToGoOnline,
    double? minCreditsToGoOnline,
    double? driverCreditsBalance,
    Object? hasVehicleRegistered = copyWithUnset,
    bool? creditsOnlineGateEnabled,
  }) {
    return DriverRealtimeState(
      online: online ?? this.online,
      connecting: connecting ?? this.connecting,
      availabilityDesired: availabilityDesired ?? this.availabilityDesired,
      errorCode: errorCode,
      pendingOffers: pendingOffers ?? this.pendingOffers,
      processingOfferTripId: identical(processingOfferTripId, copyWithUnset)
          ? this.processingOfferTripId
          : processingOfferTripId as String?,
      processingIsAccept: processingIsAccept ?? this.processingIsAccept,
      offersErrorCodeByTripId:
          offersErrorCodeByTripId ?? this.offersErrorCodeByTripId,
      offersErrorMessageByTripId:
          offersErrorMessageByTripId ?? this.offersErrorMessageByTripId,
      activeTrip: identical(activeTrip, copyWithUnset)
          ? this.activeTrip
          : activeTrip as DriverActiveTrip?,
      tripPendingRating: identical(tripPendingRating, copyWithUnset)
          ? this.tripPendingRating
          : tripPendingRating as DriverActiveTrip?,
      ignoreActiveTripRestoreTripId:
          identical(ignoreActiveTripRestoreTripId, copyWithUnset)
          ? this.ignoreActiveTripRestoreTripId
          : ignoreActiveTripRestoreTripId as String?,
      ignoreActiveTripRestoreUntilMs:
          identical(ignoreActiveTripRestoreUntilMs, copyWithUnset)
          ? this.ignoreActiveTripRestoreUntilMs
          : ignoreActiveTripRestoreUntilMs as int?,
      lastCompletedTripId: identical(lastCompletedTripId, copyWithUnset)
          ? this.lastCompletedTripId
          : lastCompletedTripId as String?,
      processingTripAction: identical(processingTripAction, copyWithUnset)
          ? this.processingTripAction
          : processingTripAction as String?,
      tripErrorMessage: tripErrorMessage,
      tripErrorCode: tripErrorCode,
      arrivalReminderCooldownUntilMs:
          identical(arrivalReminderCooldownUntilMs, copyWithUnset)
          ? this.arrivalReminderCooldownUntilMs
          : arrivalReminderCooldownUntilMs as int?,
      arrivalReminderErrorCode: arrivalReminderErrorCode,
      driverLat: identical(driverLat, copyWithUnset)
          ? this.driverLat
          : driverLat as double?,
      driverLng: identical(driverLng, copyWithUnset)
          ? this.driverLng
          : driverLng as double?,
      driverBearing: identical(driverBearing, copyWithUnset)
          ? this.driverBearing
          : driverBearing as double?,
      driverDisplayName: identical(driverDisplayName, copyWithUnset)
          ? this.driverDisplayName
          : driverDisplayName as String?,
      driverVehicleLabel: identical(driverVehicleLabel, copyWithUnset)
          ? this.driverVehicleLabel
          : driverVehicleLabel as String?,
      driverVehicleParts: identical(driverVehicleParts, copyWithUnset)
          ? this.driverVehicleParts
          : driverVehicleParts as DriverVehicleParts?,
      driverRating: identical(driverRating, copyWithUnset)
          ? this.driverRating
          : driverRating as double?,
      driverPictureProfile: identical(driverPictureProfile, copyWithUnset)
          ? this.driverPictureProfile
          : driverPictureProfile as String?,
      driverPictureExpiresAt: identical(driverPictureExpiresAt, copyWithUnset)
          ? this.driverPictureExpiresAt
          : driverPictureExpiresAt as DateTime?,
      chatMessages: chatMessages ?? this.chatMessages,
      tripChatErrorCode: tripChatErrorCode,
      goOnlineBlocked: goOnlineBlocked ?? this.goOnlineBlocked,
      goOnlineBlockReason: identical(goOnlineBlockReason, copyWithUnset)
          ? this.goOnlineBlockReason
          : goOnlineBlockReason as String?,
      accountBlocked: accountBlocked ?? this.accountBlocked,
      accountBlockReason: identical(accountBlockReason, copyWithUnset)
          ? this.accountBlockReason
          : accountBlockReason as String?,
      insufficientCreditsToGoOnline:
          insufficientCreditsToGoOnline ?? this.insufficientCreditsToGoOnline,
      minCreditsToGoOnline: minCreditsToGoOnline ?? this.minCreditsToGoOnline,
      driverCreditsBalance: driverCreditsBalance ?? this.driverCreditsBalance,
      hasVehicleRegistered: identical(hasVehicleRegistered, copyWithUnset)
          ? this.hasVehicleRegistered
          : hasVehicleRegistered as bool?,
      creditsOnlineGateEnabled:
          creditsOnlineGateEnabled ?? this.creditsOnlineGateEnabled,
    );
  }

  static const initial = DriverRealtimeState(
    online: false,
    connecting: false,
    availabilityDesired: false,
    errorCode: null,
    pendingOffers: [],
    processingOfferTripId: null,
    processingIsAccept: true,
    offersErrorCodeByTripId: {},
    offersErrorMessageByTripId: {},
    activeTrip: null,
    tripPendingRating: null,
    ignoreActiveTripRestoreTripId: null,
    ignoreActiveTripRestoreUntilMs: null,
    lastCompletedTripId: null,
    processingTripAction: null,
    tripErrorMessage: null,
    tripErrorCode: null,
    arrivalReminderCooldownUntilMs: null,
    arrivalReminderErrorCode: null,
    driverLat: null,
    driverLng: null,
    driverBearing: null,
    driverDisplayName: null,
    driverVehicleLabel: null,
    driverVehicleParts: null,
    driverRating: null,
    driverPictureProfile: null,
    driverPictureExpiresAt: null,
    chatMessages: [],
    tripChatErrorCode: null,
    goOnlineBlocked: false,
    goOnlineBlockReason: null,
    accountBlocked: false,
    accountBlockReason: null,
    insufficientCreditsToGoOnline: false,
    minCreditsToGoOnline: 0,
    driverCreditsBalance: 0,
    hasVehicleRegistered: null,
    creditsOnlineGateEnabled: false,
  );
}

bool driverTripChatPhaseActive(String? tripStatus) {
  return tripStatus == 'accepted' || tripStatus == 'arrived';
}

class DriverTripChatMessage {
  final String id;
  final String tripId;
  final String senderRole;
  final String messageKind;
  final String? templateCode;
  final String messageText;
  final DateTime? createdAt;

  const DriverTripChatMessage({
    required this.id,
    required this.tripId,
    required this.senderRole,
    required this.messageKind,
    required this.templateCode,
    required this.messageText,
    required this.createdAt,
  });
}

extension DriverRealtimeStateAvailabilityUi on DriverRealtimeState {

  static const double creditsLowWarningRatio = 1.25;

  bool get showDriverCreditsBlockedNotice {
    if (hasVehicleRegistered == false) return false;
    if (creditsOnlineGateEnabled != true) return false;
    if (activeTrip != null) return false;
    return insufficientCreditsToGoOnline ||
        errorCode == 'DRIVER_CREDITS_BELOW_MIN';
  }

  bool get showDriverCreditsLowWarning {
    if (hasVehicleRegistered == false) return false;
    if (creditsOnlineGateEnabled != true) return false;
    if (showDriverCreditsBlockedNotice) return false;
    final min = minCreditsToGoOnline;
    if (min <= 0) return false;
    final bal = driverCreditsBalance;
    if (bal <= min) return false;
    return bal <= min * creditsLowWarningRatio;
  }

  bool get availabilitySwitchVisualOn {
    if ((hasVehicleRegistered == false ||
            errorCode == 'DRIVER_VEHICLE_REQUIRED' ||
            errorCode == 'DRIVER_VEHICLE_SELECTION_REQUIRED' ||
            errorCode == 'DRIVER_VEHICLE_IN_USE' ||
            goOnlineBlocked ||
            errorCode == 'DRIVER_GO_ONLINE_BLOCKED' ||
            accountBlocked ||
            errorCode == 'DRIVER_ACCOUNT_BLOCKED' ||
            insufficientCreditsToGoOnline ||
            errorCode == 'DRIVER_CREDITS_BELOW_MIN' ||
            errorCode == 'DRIVER_REGISTRATION_INCOMPLETE' ||
            errorCode == 'DRIVER_REGISTRATION_NOT_VERIFIED' ||
            errorCode == 'DRIVER_ACCOUNT_NOT_ACTIVE') &&
        activeTrip == null &&
        tripPendingRating == null) {
      return false;
    }
    if (online) return true;
    if (connecting) return true;
    if (activeTrip != null || tripPendingRating != null) return true;
    return availabilityDesired;
  }
}

class DriverActiveTrip {
  final String tripId;

  final String status;
  final double? estimatedPrice;
  final double? pickupLat;
  final double? pickupLng;
  final double? destinationLat;
  final double? destinationLng;
  final String? passengerName;
  final double? passengerRating;
  final String? currencyCode;
  final String? originAddress;
  final String? destinationAddress;
  final double? tripDistanceKm;
  final double? etaToDestinationMinutes;

  final String? routeOverviewEncoded;

  final String paymentMethod;

  final List<String> tripExtras;

  final List<String> tripSpecials;

  final DateTime? arrivedAt;
  final int? waitSec;
  final int? waitGraceSec;

  final DateTime? passengerEnRouteAt;

  final double? cashDuePassenger;

  final double? companyGuaranteeToDriver;

  final String? supportSource;

  const DriverActiveTrip({
    required this.tripId,
    required this.status,
    this.estimatedPrice,
    this.pickupLat,
    this.pickupLng,
    this.destinationLat,
    this.destinationLng,
    this.passengerName,
    this.passengerRating,
    this.currencyCode,
    this.originAddress,
    this.destinationAddress,
    this.tripDistanceKm,
    this.etaToDestinationMinutes,
    this.routeOverviewEncoded,
    this.paymentMethod = 'cash',
    this.tripExtras = const [],
    this.tripSpecials = const [],
    this.arrivedAt,
    this.waitSec,
    this.waitGraceSec,
    this.passengerEnRouteAt,
    this.cashDuePassenger,
    this.companyGuaranteeToDriver,
    this.supportSource,
  });

  bool get hasPromoBreakdown =>
      cashDuePassenger != null &&
      companyGuaranteeToDriver != null &&
      companyGuaranteeToDriver! > 0;

  bool get isPassengerReferralSupport {
    final src = supportSource?.trim().toLowerCase() ?? '';
    return src == 'passenger_referral' || src == 'passenger_referral_support';
  }

  DriverActiveTrip copyWith({
    String? tripId,
    String? status,
    double? estimatedPrice,
    double? pickupLat,
    double? pickupLng,
    double? destinationLat,
    double? destinationLng,
    String? passengerName,
    double? passengerRating,
    String? currencyCode,
    String? originAddress,
    String? destinationAddress,
    double? tripDistanceKm,
    double? etaToDestinationMinutes,
    String? routeOverviewEncoded,
    String? paymentMethod,
    List<String>? tripExtras,
    List<String>? tripSpecials,
    DateTime? arrivedAt,
    int? waitSec,
    int? waitGraceSec,
    DateTime? passengerEnRouteAt,
    double? cashDuePassenger,
    double? companyGuaranteeToDriver,
    String? supportSource,
  }) {
    return DriverActiveTrip(
      tripId: tripId ?? this.tripId,
      status: status ?? this.status,
      estimatedPrice: estimatedPrice ?? this.estimatedPrice,
      pickupLat: pickupLat ?? this.pickupLat,
      pickupLng: pickupLng ?? this.pickupLng,
      destinationLat: destinationLat ?? this.destinationLat,
      destinationLng: destinationLng ?? this.destinationLng,
      passengerName: passengerName ?? this.passengerName,
      passengerRating: passengerRating ?? this.passengerRating,
      currencyCode: currencyCode ?? this.currencyCode,
      originAddress: originAddress ?? this.originAddress,
      destinationAddress: destinationAddress ?? this.destinationAddress,
      tripDistanceKm: tripDistanceKm ?? this.tripDistanceKm,
      etaToDestinationMinutes:
          etaToDestinationMinutes ?? this.etaToDestinationMinutes,
      routeOverviewEncoded: routeOverviewEncoded ?? this.routeOverviewEncoded,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      tripExtras: tripExtras ?? this.tripExtras,
      tripSpecials: tripSpecials ?? this.tripSpecials,
      arrivedAt: arrivedAt ?? this.arrivedAt,
      waitSec: waitSec ?? this.waitSec,
      waitGraceSec: waitGraceSec ?? this.waitGraceSec,
      passengerEnRouteAt: passengerEnRouteAt ?? this.passengerEnRouteAt,
      cashDuePassenger: cashDuePassenger ?? this.cashDuePassenger,
      companyGuaranteeToDriver:
          companyGuaranteeToDriver ?? this.companyGuaranteeToDriver,
      supportSource: supportSource ?? this.supportSource,
    );
  }
}

class DriverRatingFeedbackItem {
  final String code;
  final String label;
  final int minStars;
  final int maxStars;

  const DriverRatingFeedbackItem({
    required this.code,
    required this.label,
    required this.minStars,
    required this.maxStars,
  });

  factory DriverRatingFeedbackItem.fromJson(Map<String, dynamic> json) {
    final minRaw = json['minStars'];
    final maxRaw = json['maxStars'];
    return DriverRatingFeedbackItem(
      code: json['code']?.toString() ?? '',
      label: json['label']?.toString() ?? '',
      minStars: minRaw is num ? minRaw.toInt() : int.tryParse('$minRaw') ?? 1,
      maxStars: maxRaw is num ? maxRaw.toInt() : int.tryParse('$maxRaw') ?? 5,
    );
  }
}
