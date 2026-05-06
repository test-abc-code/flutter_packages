# in_app_purchase_ohos

This project is based on [in_app_purchase](https://pub.dev/packages/in_app_purchase) and provides the federated OpenHarmony implementation for that plugin. It bridges the Flutter in-app purchase API to OpenHarmony IAP Kit and AppGallery capabilities.

## Introduction

`in_app_purchase_ohos` enables in-app purchases on OpenHarmony devices. In most apps you should depend on `in_app_purchase` only; this package is picked up automatically as the OHOS implementation. Add `in_app_purchase_ohos` directly only when you are debugging the platform layer or need the OHOS-specific extension API.

## Installation

Recommended app-level integration: depend on `in_app_purchase`.

```yaml
dependencies:
  in_app_purchase:
    git:
      url: https://gitcode.com/openharmony-tpc/flutter_packages.git
      path: packages/in_app_purchase/in_app_purchase
      ref: br_in_app_purchase-v3.2.3_ohos
```

If you need to debug the OHOS implementation package directly, or use OHOS-specific extension APIs, depend on this package explicitly:

```yaml
dependencies:
  in_app_purchase_ohos:
    git:
      url: https://gitcode.com/openharmony-tpc/flutter_packages.git
      path: packages/in_app_purchase/in_app_purchase_ohos
      ref: br_in_app_purchase-v3.2.3_ohos
```

Then run:

```bash
flutter pub get
```

> You only need to call `InAppPurchaseOhosPlatform.registerPlatform()` manually when your app depends on `in_app_purchase_ohos` directly.

## Constraints And Limitations

### Compatibility

- OpenHarmony: a device with an available IAP Kit / AppGallery payment environment

Tested and passed in the following versions:

1. Flutter: 3.35.8-ohos-0.0.3; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.0.830; ROM: 6.1.0.117 SP6;
2. Flutter: 3.41.4-ohos-1.0.0-6; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.0.830; ROM: 6.1.0.117 SP6;

### Prerequisites

- Create the products in AppGallery Connect and keep product identifiers exactly the same as the IDs queried from Dart.
- Complete app signing, bundle identity, payment environment, and test account configuration before testing purchases. Otherwise `isAvailable` may return `false`, or `queryProductDetails` may report `notFoundIDs`.
- The HAR module itself does not declare additional permissions. The example app declares `ohos.permission.INTERNET` in the entry module; add network permission in your app if it is not already available.

## Support Matrix

1. Flutter: 3.35.8-ohos-0.0.3; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.0.830; ROM: 6.1.0.117 SP6;
2. Flutter: 3.41.4-ohos-1.0.0-6; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.0.830; ROM: 6.1.0.117 SP6;

### Supported APIs

| API | Status | Notes |
| --- | --- | --- |
| `purchaseStream` | Supported | Receives purchase updates from the transaction observer. |
| `isAvailable` | Supported | Checks whether the payment environment is available on the current device. |
| `queryProductDetails` | Supported | Queries products and returns a `ProductDetailsResponse`. |
| `buyNonConsumable` | Supported | Starts the purchase flow for non-consumable products. |
| `buyConsumable` | Supported | Starts the purchase flow for consumables; the OHOS implementation always follows the auto-consume path. |
| `completePurchase` | Supported | Finishes a pending transaction. |

### OHOS-specific Extensions

| API | Description |
| --- | --- |
| `InAppPurchaseOhosPlatform.registerPlatform()` | Registers the OHOS implementation as the default platform instance when this package is used directly. |
| `InAppPurchaseOhosPlatformAddition.refreshPurchaseVerificationData()` | Refreshes and reads receipt data, returning `PurchaseVerificationData`. |
| `AppGalleryProductDetails` | Product details type that exposes the underlying `IKProductWrapper`. |
| `AppGalleryPurchaseDetails` | Purchase details type that exposes the underlying `IKPaymentTransactionWrapper`. |
| `AppGalleryPurchaseParam` | OHOS purchase parameter type with the `quantity` field. |

### Currently Unsupported

- `restorePurchases`
- Unified delivery flows based on restored historical orders
- Advanced subscription flows such as upgrades and downgrades
- Store-specific redemption or promo-code purchase flows

> The Dart platform class still exposes a `restorePurchases` entry, but the current OHOS native handler does not implement the corresponding `iap#restoreTransactions` method call. Treat restore as unsupported in the current implementation.

## Usage Example

### Use the unified `in_app_purchase` API

```dart
import 'dart:async';

import 'package:in_app_purchase/in_app_purchase.dart';

final InAppPurchase _inAppPurchase = InAppPurchase.instance;
late final StreamSubscription<List<PurchaseDetails>> _subscription;

Future<void> initIap() async {
  _subscription = _inAppPurchase.purchaseStream.listen(
    (List<PurchaseDetails> purchases) {
      for (final PurchaseDetails purchase in purchases) {
        if (purchase.status == PurchaseStatus.purchased &&
            purchase.pendingCompletePurchase) {
          _inAppPurchase.completePurchase(purchase);
        }
      }
    },
  );

  final bool available = await _inAppPurchase.isAvailable();
  if (!available) {
    return;
  }

  final ProductDetailsResponse response =
      await _inAppPurchase.queryProductDetails({'consumable', 'upgrade'});
  if (response.productDetails.isEmpty) {
    return;
  }

  final ProductDetails product = response.productDetails.first;
  await _inAppPurchase.buyConsumable(
    purchaseParam: PurchaseParam(productDetails: product),
  );
}
```

### Use `in_app_purchase_ohos` directly

```dart
import 'package:flutter/widgets.dart';
import 'package:in_app_purchase_ohos/in_app_purchase_ohos.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  InAppPurchaseOhosPlatform.registerPlatform();
  runApp(const Placeholder());
}
```

### Read OHOS-specific receipt data

```dart
import 'package:in_app_purchase_platform_interface/in_app_purchase_platform_interface.dart';
import 'package:in_app_purchase_ohos/in_app_purchase_ohos.dart';

Future<void> refreshReceipt() async {
  final InAppPurchaseOhosPlatformAddition addition =
    InAppPurchasePlatformAddition.instance
          as InAppPurchaseOhosPlatformAddition;
  final PurchaseVerificationData? data =
      await addition.refreshPurchaseVerificationData();
  if (data == null) {
    return;
  }
  print(data.serverVerificationData);
}
```

## Notes

1. Subscribe to `purchaseStream` as early as possible during app startup so you do not miss purchase updates from a previous session.
2. Call `isAvailable` before querying products or starting a purchase flow.
3. Make sure queried product IDs are exactly the same as those configured in AppGallery Connect.
4. After your server-side verification and delivery logic succeeds, call `completePurchase` to finish the order.
5. Consumables and non-consumables share the same purchase entry at the platform layer; your business logic should decide how to deliver the item.

## FAQ

### 1. `isAvailable` returns `false`

This usually means the device payment environment is not ready, or app signing, account, or store configuration is incomplete. Check IAP Kit availability, sandbox account setup, and app configuration first.

### 2. `queryProductDetails` returns an empty list or `notFoundIDs`

Verify that the product IDs exist, are saleable, and belong to the same environment your app is currently using.

### 3. Calls do not work after depending on `in_app_purchase_ohos` directly

This usually means `InAppPurchaseOhosPlatform.registerPlatform()` was not called, so the default platform instance was never switched to the OHOS implementation.

### 4. The order stays pending

If you do not call `completePurchase` after a successful purchase callback, the order stays unfinished and may block later purchase flows.

## Related Links

- App-facing package docs: [in_app_purchase](https://pub.dev/packages/in_app_purchase)
- Repository: [flutter_packages/in_app_purchase_ohos](https://gitcode.com/openharmony-tpc/flutter_packages/tree/master/packages/in_app_purchase/in_app_purchase_ohos)
- Issue tracker: [flutter_packages issues](https://gitcode.com/openharmony-tpc/flutter_packages/issues)

## License

This project is distributed under the [Apache 2.0 License](LICENSE).
