import 'package:flutter_bloc/flutter_bloc.dart';

enum PaymentMethodType { wallet, cashOnArrival, voucher }

class TransactionRecord {
  const TransactionRecord({
    required this.id,
    required this.title,
    required this.date,
    required this.amount,
    required this.status,
    required this.methodLabel,
  });

  final String id;
  final String title;
  final String date;
  final String amount;
  final String status;
  final String methodLabel;
}

class PaymentState {
  const PaymentState({
    required this.selectedMethod,
    required this.transactions,
  });

  final PaymentMethodType selectedMethod;
  final List<TransactionRecord> transactions;

  String get selectedMethodLabel => switch (selectedMethod) {
        PaymentMethodType.wallet => 'محفظة تجريبية',
        PaymentMethodType.cashOnArrival => 'الدفع نقداً عند الوصول',
        PaymentMethodType.voucher => 'قسيمة سفر تجريبية',
      };

  PaymentState copyWith({
    PaymentMethodType? selectedMethod,
    List<TransactionRecord>? transactions,
  }) {
    return PaymentState(
      selectedMethod: selectedMethod ?? this.selectedMethod,
      transactions: transactions ?? this.transactions,
    );
  }
}

class PaymentCubit extends Cubit<PaymentState> {
  PaymentCubit()
      : super(
          const PaymentState(
            selectedMethod: PaymentMethodType.wallet,
            transactions: _initialTransactions,
          ),
        );

  void selectMethod(PaymentMethodType method) {
    emit(state.copyWith(selectedMethod: method));
  }

  static const List<TransactionRecord> _initialTransactions = [
    TransactionRecord(
      id: 'TXN-PAY-2026-8492',
      title: 'رحلة الفلوكة الملكية في النيل',
      date: '14 ديسمبر 2026',
      amount: '4,650 ج.م',
      status: 'مكتملة',
      methodLabel: 'محفظة تجريبية',
    ),
    TransactionRecord(
      id: 'TXN-PAY-2026-7310',
      title: 'مسرح علي لهضبة الجيزة',
      date: '20 نوفمبر 2026',
      amount: '950 ج.م',
      status: 'مكتملة',
      methodLabel: 'الدفع نقداً عند الوصول',
    ),
    TransactionRecord(
      id: 'TXN-PAY-2026-6104',
      title: 'عرض الصوت والضوء بالكرنك',
      date: '28 ديسمبر 2026',
      amount: '650 ج.م',
      status: 'قيد الانتظار',
      methodLabel: 'قسيمة سفر تجريبية',
    ),
    TransactionRecord(
      id: 'TXN-PAY-2026-5021',
      title: 'مخيم واحة سيوة الصحراوي',
      date: '05 أكتوبر 2026',
      amount: '2,800 ج.م',
      status: 'مكتملة',
      methodLabel: 'محفظة تجريبية',
    ),
  ];
}
