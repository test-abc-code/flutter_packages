// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:in_app_purchase_platform_interface/in_app_purchase_platform_interface.dart';

/// Apple AppStore specific parameter object for generating a purchase.
class AppGalleryPurchaseParam extends PurchaseParam {
  final int productType;
  final String? developerPayload;
  final String? promotionalOfferId;
  final String? reservedInfo;
  final String? jwsRepresentation;

  /// Creates a new [AppGalleryPurchaseParam] object with the given data.
  AppGalleryPurchaseParam({
    required super.productDetails,
    this.productType = 0,
    super.applicationUserName,
    this.developerPayload,
    this.quantity = 1,
    this.promotionalOfferId,
    this.reservedInfo,
    this.jwsRepresentation,
  });

  /// Quantity of the product user requested to buy.
  final int quantity;
}
