# in_app_purchase_ohos

本项目基于 [in_app_purchase](https://pub.dev/packages/in_app_purchase) 开发，是该插件在 OpenHarmony 平台上的 federated implementation。插件底层对接 OpenHarmony IAP Kit，并将购买能力映射为 Flutter 统一的内购接口。

## 简介

`in_app_purchase_ohos` 用于在 OpenHarmony 设备上提供应用内购买能力。对业务应用来说，通常只需要依赖 `in_app_purchase`，在 OHOS 平台构建时会自动接入当前实现；只有在调试平台实现或需要使用平台扩展 API 时，才需要直接依赖 `in_app_purchase_ohos`。

## 下载安装

推荐接入方式：依赖应用层包 `in_app_purchase`。

```yaml
dependencies:
  in_app_purchase:
    git:
      url: https://gitcode.com/openharmony-tpc/flutter_packages.git
      path: packages/in_app_purchase/in_app_purchase
      ref: br_in_app_purchase-v3.2.3_ohos
```

如果你需要直接调试 OHOS 平台实现，或需要使用平台扩展 API，可以直接依赖当前包：

```yaml
dependencies:
  in_app_purchase_ohos:
    git:
      url: https://gitcode.com/openharmony-tpc/flutter_packages.git
      path: packages/in_app_purchase/in_app_purchase_ohos
      ref: br_in_app_purchase-v3.2.3_ohos
```

执行：

```bash
flutter pub get
```

> 仅在直接依赖 `in_app_purchase_ohos` 时，才需要在应用启动阶段手动调用 `InAppPurchaseOhosPlatform.registerPlatform()` 注册平台实例。

## 约束与限制

### 兼容性

- OpenHarmony：需要设备具备可用的 IAP Kit / AppGallery 支付环境

在以下版本中已测试通过：

1. Flutter: 3.35.8-ohos-0.0.3; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.0.830; ROM: 6.1.0.117 SP6;
2. Flutter: 3.41.4-ohos-1.0.0-6; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.0.830; ROM: 6.1.0.117 SP6;

### 前置条件

- 需要在 AppGallery Connect 中创建商品，并保证商品 ID 与代码中的查询 ID 完全一致。
- 需要完成应用签名、包名、支付环境和测试账号配置，否则 `isAvailable` 可能返回 `false`，或 `queryProductDetails` 返回 `notFoundIDs`。
- 插件模块本身未在 HAR 中声明额外权限；示例应用在 entry module 中声明了 `ohos.permission.INTERNET`，业务应用若未具备联网权限，需要自行补充。

## 支持情况

### 已支持接口

| 接口 | 状态 | 说明 |
| --- | --- | --- |
| `purchaseStream` | 已支持 | 通过观察交易队列持续接收购买更新。 |
| `isAvailable` | 已支持 | 检查当前设备是否可用支付环境。 |
| `queryProductDetails` | 已支持 | 查询商品信息并返回 `ProductDetailsResponse`。 |
| `buyNonConsumable` | 已支持 | 发起非消耗型商品购买。 |
| `buyConsumable` | 已支持 | 发起消耗型商品购买；当前 OHOS 实现始终按自动消耗路径处理。 |
| `completePurchase` | 已支持 | 完成交易并结束待处理订单。 |

### 平台扩展能力

| 接口 | 说明 |
| --- | --- |
| `InAppPurchaseOhosPlatform.registerPlatform()` | 直接依赖实现包时，手动将 OHOS 平台实现注册为默认实例。 |
| `InAppPurchaseOhosPlatformAddition.refreshPurchaseVerificationData()` | 主动刷新并读取收据数据，返回 `PurchaseVerificationData`。 |
| `AppGalleryProductDetails` | OHOS 商品详情类型，额外暴露底层 `IKProductWrapper`。 |
| `AppGalleryPurchaseDetails` | OHOS 购买详情类型，额外暴露底层 `IKPaymentTransactionWrapper`。 |
| `AppGalleryPurchaseParam` | OHOS 购买参数类型，包含 `quantity` 字段。 |

### 当前不支持

- `restorePurchases`
- 恢复历史订单后的统一交付流程
- 订阅升级、降级等高级订阅场景
- 兑换码等平台特有购买流程

> 当前仓库的 Dart 层虽然保留了 `restorePurchases` 入口，但 OHOS 原生侧未实现对应的 `iap#restoreTransactions` 方法调用处理，因此该能力不能视为可用功能。

## 使用示例

### 通过 `in_app_purchase` 使用统一接口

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

### 直接使用 `in_app_purchase_ohos`

```dart
import 'package:flutter/widgets.dart';
import 'package:in_app_purchase_ohos/in_app_purchase_ohos.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  InAppPurchaseOhosPlatform.registerPlatform();
  runApp(const Placeholder());
}
```

### 读取 OHOS 平台扩展收据数据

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

## 使用说明

1. 在应用初始化阶段尽早订阅 `purchaseStream`，避免漏掉前一会话残留的购买更新。
2. 通过 `isAvailable` 先检查支付环境，再执行商品查询与购买流程。
3. 使用 `queryProductDetails` 时，商品 ID 必须与 AppGallery Connect 中配置保持一致。
4. 在收到 `PurchaseStatus.purchased` 后，完成服务端验签和发货逻辑，再调用 `completePurchase` 结束订单。
5. 消耗型商品与非消耗型商品都通过统一购买入口拉起支付，业务层应根据商品类型自行决定发货策略。

## 常见问题

### 1. `isAvailable` 返回 `false`

通常表示当前设备未准备好支付环境，或应用签名、账号、支付能力配置不完整。请优先检查 IAP Kit 环境、沙箱账号和应用配置是否正确。

### 2. `queryProductDetails` 返回空结果或 `notFoundIDs`

请检查商品 ID 是否存在、商品状态是否可售，以及应用当前连接的环境是否与 AppGallery Connect 配置一致。

### 3. 直接依赖 `in_app_purchase_ohos` 后接口无响应

这通常是因为没有调用 `InAppPurchaseOhosPlatform.registerPlatform()`，导致默认平台实例未切换到 OHOS 实现。

### 4. 订单一直处于待完成状态

收到购买成功回调后，如果没有调用 `completePurchase`，订单会保持未完成状态，后续购买与恢复流程也可能受到影响。

## 相关链接

- 应用层包文档：[in_app_purchase](https://pub.dev/packages/in_app_purchase)
- 仓库地址：[flutter_packages/in_app_purchase_ohos](https://gitcode.com/openharmony-tpc/flutter_packages/tree/br_in_app_purchase-v3.2.3_ohos/packages/in_app_purchase/in_app_purchase_ohos)
- 问题反馈：[flutter_packages issues](https://gitcode.com/openharmony-tpc/flutter_packages/issues)

## 开源协议

本项目遵循 [Apache 2.0 License](LICENSE)。
