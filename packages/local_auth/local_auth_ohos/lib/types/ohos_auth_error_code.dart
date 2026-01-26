// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

/// OHOS authentication error codes.
///
/// These error codes correspond to the OHOS UserAuth API error codes.
class OhosAuthErrorCode {
  const OhosAuthErrorCode._();

  static const String generalError = '12500002';

  static const String canceled = '12500003';

  static const String timeout = '12500004';

  static const String typeNotSupport = '12500005';

  static const String trustLevelNotSupport = '12500006';

  static const String busy = '12500007';

  static const String locked = '12500009';

  static const String notEnrolled = '12500010';

  static const String canceledFromWidget = '12500011';

  static const String authInProgress = 'auth_in_progress';

  static const String noAbility = 'no_ability';

  static const String notAvailable = 'NotAvailable';
}
