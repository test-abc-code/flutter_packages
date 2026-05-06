# in_app_purchase_ohos

This project is based on [in_app_purchase](https://pub.dev/packages/in_app_purchase).

## Introduction

in_app_purchase_ohos is the federated implementation of in_app_purchase for the OpenHarmony platform. It connects OpenHarmony IAP Kit to Flutter's unified in-app purchase API. For business applications, depending on in_app_purchase is usually enough because the OHOS implementation is picked up automatically during OHOS builds. Depend on in_app_purchase_ohos directly only when you need to debug the platform implementation or use platform-specific extension APIs.

## Installation

Go to your project directory and add the following dependency in pubspec.yaml. For most apps, it is recommended to depend on the app-facing package in_app_purchase first:

```yaml
dependencies:
  in_app_purchase:
    git:
      url: https://gitcode.com/openharmony-tpc/flutter_packages.git
      path: packages/in_app_purchase/in_app_purchase
      ref: br_in_app_purchase-v3.2.3_ohos-1.0.0
```

If you need to debug the OHOS platform implementation directly, or call OHOS-specific extension APIs, you can also depend on this package explicitly:

```yaml
dependencies:
  in_app_purchase_ohos:
    git:
      url: https://gitcode.com/openharmony-tpc/flutter_packages.git
      path: packages/in_app_purchase/in_app_purchase_ohos
      ref: br_in_app_purchase-v3.2.3_ohos-1.0.0
```

Run the command:

```bash
flutter pub get
```

> Only when your app depends directly on in_app_purchase_ohos do you need to manually call InAppPurchaseOhosPlatform.registerPlatform() during app startup to register the platform instance.

> Version reference rule: this repository maintains the adaptation on OHOS branches that correspond to upstream versions. Prefer actual published branches or tags, for example br_in_app_purchase-v3.2.3_ohos.

| Flutter Framework Version | TAG Name | Notes |
| ------------------------- | -------- | ----- |
| 3.35.8-ohos-0.0.3 | br_in_app_purchase-v3.2.3_ohos-1.0.0 | Verified |
| 3.41.4-ohos-1.0.0-6 | br_in_app_purchase-v3.2.3_ohos-1.0.0 | Verified |

## Constraints And Limitations

### Compatibility

Tested and passed in the following versions

1. Flutter: 3.35.8-ohos-0.0.3; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.0.830; ROM: 6.1.0.117 SP6;
2. Flutter: 3.41.4-ohos-1.0.0-6; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.0.830; ROM: 6.1.0.117 SP6;

### Prerequisites

- You need to create products in AppGallery Connect and ensure the product IDs exactly match the IDs queried in code.
- You need to complete app signing, bundle name, payment environment, and test account configuration. Otherwise isAvailable may return false, or queryProductDetails may return notFoundIDs.
- The device must provide an available IAP Kit / AppGallery payment environment.

### Permission Requirements

The plugin module itself does not declare extra permissions in the HAR. The example app declares ohos.permission.INTERNET in the entry module. If your app does not already have network permission, add the following in entry/src/main/module.json5:

```json5
"requestPermissions": [
  {"name": "ohos.permission.INTERNET"}
]
```

## Usage Example

Use the unified in_app_purchase API. The following snippet shows the most common flow for querying products and starting a purchase:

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

If you depend on in_app_purchase_ohos directly, you can manually register the platform implementation during app startup:

```dart
import 'package:flutter/widgets.dart';
import 'package:in_app_purchase_ohos/in_app_purchase_ohos.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  InAppPurchaseOhosPlatform.registerPlatform();
  runApp(const Placeholder());
}
```

Example of reading OHOS platform-specific receipt data:

> The OHOS native side has not implemented `iap#refreshReceipt` or a valid receipt return path yet. `refreshPurchaseVerificationData` currently only exists as a Dart-side entry point and should not be treated as a production-ready capability. The following code is kept only to show the API shape.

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

## Usage Guide

### 1. Initialize purchase listening

Subscribe to purchaseStream as early as possible during app initialization to avoid missing purchase updates left over from a previous session. If your app depends directly on in_app_purchase_ohos, you need to call InAppPurchaseOhosPlatform.registerPlatform() first to complete platform registration.

### 2. Check the payment environment

Call isAvailable to confirm the current device payment environment is available before querying products or starting a purchase flow.

### 3. Query products

Use queryProductDetails to query product information. The product IDs must match those configured in AppGallery Connect. If productDetails is empty or notFoundIDs is not empty, first check product status, test accounts, and environment configuration.

### 4. Start and complete purchases

You can start purchases through buyNonConsumable or buyConsumable. In the current OHOS implementation, consumable products support only the autoConsume = true path, and product querying should be completed first so the product cache is available. After receiving PurchaseStatus.purchased, complete server-side verification and delivery first, then call completePurchase. Note that the current completePurchase implementation queries and finishes unfinished orders by product type rather than precisely finishing the specific transaction passed in.

### 5. Read platform extension data

The Dart layer reserves the InAppPurchaseOhosPlatformAddition.refreshPurchaseVerificationData entry point, but the current OHOS native side does not implement iap#refreshReceipt and does not provide a working receipt return path. This capability is therefore unavailable and should not be used as a production verification dependency.

## API Reference

### API

> [!TIP]
> In the ohos Support column, yes means the interface is currently supported on OHOS, and no means it is currently unsupported.

#### Unified Interfaces

| Name | Type | Parameter Type | Return Value | ohos Support | Description |
| ---- | ---- | -------------- | ------------ | ------------ | ----------- |
| purchaseStream | Property | / | Stream<List<PurchaseDetails>> | yes | Supports update callbacks during the current purchase flow; full transaction queue query and removal semantics are not implemented. |
| isAvailable() | Method | / | Future<bool> | yes | Checks whether the current device has an available payment environment. |
| queryProductDetails() | Method | Set<String> identifiers | Future<ProductDetailsResponse> | yes | Queries product information and returns ProductDetailsResponse. |
| buyNonConsumable() | Method | PurchaseParam purchaseParam | Future<bool> | yes | Starts the purchase flow for a non-consumable product; relies on product querying having populated the product cache first. |
| buyConsumable() | Method | PurchaseParam purchaseParam, bool autoConsume = true | Future<bool> | yes | Starts the purchase flow for a consumable product; currently only autoConsume = true is supported and the implementation reuses the non-consumable purchase path. |
| completePurchase() | Method | PurchaseDetails purchase | Future<void> | yes | Supports finishing unfinished orders, but currently does so by querying and finishing orders by product type rather than precisely finishing the provided transaction. |
| restorePurchases() | Method | String? applicationUserName | Future<void> | no | The Dart layer keeps the entry point, but the OHOS native side does not implement restore transaction handling. |

#### Platform-specific Interfaces And Types

| Name | Type | Parameter Type | Return Value | ohos Support | Description |
| ---- | ---- | -------------- | ------------ | ------------ | ----------- |
| InAppPurchaseOhosPlatform.registerPlatform() | Static method | / | void | yes | Manually registers the OHOS implementation as the default platform instance. |
| InAppPurchaseOhosPlatformAddition.refreshPurchaseVerificationData() | Method | / | Future<PurchaseVerificationData?> | no | The Dart entry point exists, but the OHOS native side does not yet implement refreshReceipt or return a usable receipt. |
| AppGalleryProductDetails | Type | ProductDetails subclass | / | yes | OHOS product details type that additionally exposes skProduct. |
| AppGalleryPurchaseDetails | Type | PurchaseDetails subclass | / | yes | OHOS purchase details type that additionally exposes ikPaymentTransaction. |
| AppGalleryPurchaseParam | Type | ProductDetails productDetails, int quantity = 1 | PurchaseParam subclass | yes | OHOS Dart-side extended purchase parameter type; the quantity field is not currently forwarded through the native purchase flow. |

## Known Issues

- restorePurchases keeps an entry point in the Dart layer, but the OHOS native side has not yet implemented the corresponding restore transaction handling, so it cannot be treated as an available capability.
- Unified delivery flows for restored historical orders, subscription upgrade and downgrade flows, and platform-specific promo-code purchase scenarios are not supported yet.

## Others

None

## Directory Structure

```text
|---- example                     # Multi-platform example app
|     |---- integration_test      # Integration tests
|     |---- lib                   # Example source code
|     |---- ohos                  # Example OpenHarmony project
|---- lib                         # Dart entry points and platform wrappers
|     |---- src                   # Platform implementation, channels, and type definitions
|     |---- iap_kit_wrappers.dart # Unified entry for IAP Kit wrappers
|     |---- in_app_purchase_ohos.dart # Main library entry file
|---- ohos                        # OpenHarmony native adaptation code
|---- readme                      # Documentation templates and supporting materials
|---- CHANGELOG.md                # Changelog
|---- README.md                   # General documentation
|---- README.OpenHarmony.md       # English OpenHarmony documentation
|---- README.OpenHarmony_CN.md    # Chinese OpenHarmony documentation
|---- pubspec.yaml                # Configuration file
```

## Contributing

If you encounter any issues during use, feel free to submit an [Issue](https://gitcode.com/openharmony-tpc/flutter_packages/issues). Pull requests are also welcome at [PR](https://gitcode.com/openharmony-tpc/flutter_packages/pulls).

## License

This project is based on the [Apache 2.0 License](LICENSE).
