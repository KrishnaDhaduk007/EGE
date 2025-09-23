import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckOutController extends GetxController {
  final selectedPaymentMethod = ''.obs;
  final selectedBillingAddress = ''.obs;


  // Payment Methods List
  final List<Map<String, dynamic>> paymentMethods = [
    {
      'title': 'UPI',
      'subtitle': 'random123@upi',
      'icon': Icons.account_balance_wallet,
      'image': "upi.svg",
      'iconColor': Colors.orange,
      'bgColor': Colors.orangeAccent.shade100,
    },
    {
      'title': 'Credit/Debit Card',
      'subtitle': 'xxxx 5689',
      'icon': Icons.credit_card,
      'image': "debit_card.svg",
      'iconColor': Colors.blue,
      'bgColor': Colors.blueAccent.shade100,
    },
    // Add more methods here if needed
  ];


  // Payment Methods List
  final List<Map<String, dynamic>> billingAddress = [
    {
      'title': 'Jackson C.',
      'subtitle': '1234 Oakwood Drive,Springfield, IL 62701 - United States',
      // 'icon': "home-address.svg",
      'icon': Icons.home,
      'image': "home-address.svg",
    },
  ];

  final List<Map<String, dynamic>> paymentMethodsList = [
    {
      'title': 'UPI',
      'subtitle': 'random123@upi',
      'icon': "wallet_new.svg",
      // 'icon': "upi.svg",
      'iconColor': Colors.orange,
      'bgColor': Colors.orangeAccent.shade100,
    },
    {
      'title': 'Gpay',
      'subtitle': 'Set Gpay for payment',
      'icon': "Gpay.svg",
      'iconColor': Colors.blue,
      'bgColor': Colors.blueAccent.shade100,
    },
    {
      'title': 'Phonepe',
      'subtitle': 'Set Phonepe for payment',
      'icon': "phonepe.svg",
      'iconColor': Colors.blue,
      'bgColor': Colors.blueAccent.shade100,
    },
    // Add more methods here if needed
  ];

  RxString selectedDebitCard = 'Credit/Debit Card'.obs;
  final List<Map<String, dynamic>> debitCreditCardList = [
    {
      'title': 'Credit/Debit Card',
      'subtitle': 'Add New Card',
      'icon': "card.svg",
    },
    {
      'title': 'Mastercard',
      'subtitle': 'xxx 5689',
      'icon': "mastercard.svg",
    },
    // Add more methods here if needed
  ];

  final TextEditingController cardNumber = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController cardNameController = TextEditingController();

  final TextEditingController upiNameController = TextEditingController();

  RxBool isSelected = false.obs;

  RxBool verifyUPICheck = false.obs;
  RxBool upiCheck = false.obs;

  final TextEditingController promoCodeController = TextEditingController();

  int selectedPromoIndex = 0;

  // Promo data list
  final List<Map<String, dynamic>> promoList = [
    {
      'icon': "money.svg",
      // 'icon': Icons.account_balance_wallet,
      'title': 'Cashback',
      'discount': 'Up to 50%',
      'validity': 'Valid until July 14, 2022',
    },
    {
      'icon': "money.svg",
      'title': 'Free Shipping',
      'discount': 'Up to \$12',
      'validity': 'End in 12 hours',
    },
    {
      'icon': "money.svg",
      'title': 'Discount',
      'discount': 'Up to 20%',
      'validity': 'Valid until July 15, 2022',
    },
    {
      'icon': "money.svg",
      'title': 'Cashback',
      'discount': 'Up to 50%',
      'validity': 'Valid until July 15, 2022',
    },
  ];
}
