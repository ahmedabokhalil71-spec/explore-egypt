import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationsState {
  const NotificationsState({
    required this.instantAlerts,
    required this.tripReminders,
    required this.bookingUpdates,
    required this.promotionalOffers,
    required this.reminderTitle,
    required this.reminderDate,
    required this.reminderTime,
    required this.reminderType,
  });

  final bool instantAlerts;
  final bool tripReminders;
  final bool bookingUpdates;
  final bool promotionalOffers;
  final String reminderTitle;
  final String reminderDate;
  final String reminderTime;
  final String reminderType;

  NotificationsState copyWith({
    bool? instantAlerts,
    bool? tripReminders,
    bool? bookingUpdates,
    bool? promotionalOffers,
    String? reminderTitle,
    String? reminderDate,
    String? reminderTime,
    String? reminderType,
  }) {
    return NotificationsState(
      instantAlerts: instantAlerts ?? this.instantAlerts,
      tripReminders: tripReminders ?? this.tripReminders,
      bookingUpdates: bookingUpdates ?? this.bookingUpdates,
      promotionalOffers: promotionalOffers ?? this.promotionalOffers,
      reminderTitle: reminderTitle ?? this.reminderTitle,
      reminderDate: reminderDate ?? this.reminderDate,
      reminderTime: reminderTime ?? this.reminderTime,
      reminderType: reminderType ?? this.reminderType,
    );
  }
}

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit()
      : super(
          const NotificationsState(
            instantAlerts: true,
            tripReminders: true,
            bookingUpdates: true,
            promotionalOffers: false,
            reminderTitle: 'جولة شروق الشمس في الجيزة',
            reminderDate: '15/12/2026',
            reminderTime: '07:30 AM',
            reminderType: 'موعد انطلاق الرحلة',
          ),
        );

  void toggleInstantAlerts(bool value) =>
      emit(state.copyWith(instantAlerts: value));
  void toggleTripReminders(bool value) =>
      emit(state.copyWith(tripReminders: value));
  void toggleBookingUpdates(bool value) =>
      emit(state.copyWith(bookingUpdates: value));
  void togglePromotionalOffers(bool value) =>
      emit(state.copyWith(promotionalOffers: value));

  void updateReminder({
    String? title,
    String? date,
    String? time,
    String? type,
  }) {
    emit(
      state.copyWith(
        reminderTitle: title,
        reminderDate: date,
        reminderTime: time,
        reminderType: type,
      ),
    );
  }
}
