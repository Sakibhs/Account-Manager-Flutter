import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GetProController extends GetxController {
  // Pro status observable
  final RxBool isPro = false.obs;
  final RxString proStatus = 'Upgrade to Pro Version'.obs;

  // Subscription options
  final List<SubscriptionOption> subscriptions = [
    SubscriptionOption(
      title: '1 Week Subscription',
      description: 'Pro version for 1 week',
      price: '\$0.49',
      duration: '1 Week',
      isLifetime: false,
    ),
    SubscriptionOption(
      title: '1 Month Subscription',
      description: 'Pro version for 1 month',
      price: '\$0.99',
      duration: '1 Month',
      isLifetime: false,
    ),
    SubscriptionOption(
      title: '3 Months Subscription',
      description: 'Pro version for 3 months',
      price: '\$2.49',
      duration: '3 Months',
      isLifetime: false,
    ),
    SubscriptionOption(
      title: '6 Months Subscription',
      description: 'Pro version for 6 months',
      price: '\$4.49',
      duration: '6 Months',
      isLifetime: false,
    ),
    SubscriptionOption(
      title: '1 Year Subscription',
      description: 'Pro version for 1 year',
      price: '\$8.00',
      duration: '1 Year',
      isLifetime: false,
    ),
  ];

  final SubscriptionOption lifetimeOption = SubscriptionOption(
    title: '👑 Lifetime Pro Access',
    description: 'Buy the Pro version for lifetime',
    price: '\$16.00',
    duration: 'Lifetime',
    isLifetime: true,
  );

  @override
  void onInit() {
    super.onInit();
    checkProStatus();
  }

  void checkProStatus() {
    // TODO: Check actual pro status from shared preferences or billing
    isPro.value = false;
    if (isPro.value) {
      proStatus.value = 'You are a Pro Member! 👑';
    } else {
      proStatus.value = 'Upgrade to Pro Version';
    }
  }

  void purchaseSubscription(SubscriptionOption option) {
    // TODO: Implement actual purchase logic with in-app billing
    Get.snackbar(
      'Purchase',
      'Processing purchase of ${option.title}...',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );

    // Simulate purchase
    Future.delayed(const Duration(seconds: 2), () {
      Get.snackbar(
        'Success',
        'Successfully purchased ${option.title}! 🎉',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF10B981),
        colorText: const Color(0xFFFFFFFF),
      );
      isPro.value = true;
      proStatus.value = 'You are a Pro Member! 👑';
    });
  }

  void restorePurchase() {
    // TODO: Implement restore purchase logic
    Get.snackbar(
      'Restore',
      'Checking for previous purchases...',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}

class SubscriptionOption {
  final String title;
  final String description;
  final String price;
  final String duration;
  final bool isLifetime;

  SubscriptionOption({
    required this.title,
    required this.description,
    required this.price,
    required this.duration,
    required this.isLifetime,
  });
}
