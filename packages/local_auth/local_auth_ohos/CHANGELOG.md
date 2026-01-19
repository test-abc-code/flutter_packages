## 2.0.0

**BREAKING CHANGES:**

* **Structured Exception Handling**: Throws `LocalAuthException` instead of `PlatformException` for authentication failures. This provides type-safe error codes through the `LocalAuthExceptionCode` enum.

  **Migration Required**: Update all error handling code:
  ```dart
  // Before (1.x)
  try {
    await authenticate(...);
  } on PlatformException catch (e) {
    if (e.code == 'NotAvailable') { ... }
  }

  // After (2.x)
  try {
    await authenticate(...);
  } on LocalAuthException catch (e) {
    switch (e.code) {
      case LocalAuthExceptionCode.noCredentialsSet: ...
    }
  }
  ```

* **Removed Error Dialog Support**: The `useErrorDialogs` parameter is now ignored. Applications must implement their own error UI instead of relying on native error dialogs.

* **Standardized Error Codes**: Native layer now returns standardized error code strings (e.g., "12500002" for timeout) that are mapped to `LocalAuthExceptionCode` values in the Dart layer.

**Updates:**

* Updates `local_auth_platform_interface` dependency to ^1.1.0 to support structured exceptions.
* Aligns with local_auth 3.0.0 API changes.
* Improves error handling with detailed error descriptions.
* Updates example app to demonstrate new exception handling patterns.

**Error Code Mapping:**

| OHOS Error | Error Code | LocalAuthExceptionCode |
|------------|------------|----------------------|
| CANCELED | 12500001 | userCanceled |
| TIMEOUT | 12500002 | timeout |
| GENERAL_ERROR | 12500003 | unknownError |
| TYPE_NOT_SUPPORT | 12500004 | noBiometricHardware |
| BUSY | 12500006 | biometricHardwareTemporarilyUnavailable |
| LOCKED | 12500009 | temporaryLockout |
| NOT_ENROLLED | 12500010 | noBiometricsEnrolled |
| CANCELED_FROM_WIDGET | 12500011 | userCanceled |

**Documentation:**

* Adds comprehensive migration design document (MIGRATION_DESIGN.md).
* Updates example app with improved error handling demonstrations.

**See Also:**

* [Migration Design Document](MIGRATION_DESIGN.md) for detailed technical specifications.
* [local_auth 3.0.0 changelog](https://pub.dev/packages/local_auth/changelog) for upstream changes.

## NEXT

* Updates compileSdkVersion to 33.

## 1.0.19

* Updates links for the merge of flutter/plugins into flutter/packages.

## 1.0.18

* Updates minimum Flutter version to 3.0.
* Updates androidx.core version to 1.9.0.
* Upgrades compile SDK version to 33.

## 1.0.17

* Adds compatibility with `intl` 0.18.0.

## 1.0.16

* Updates androidx.fragment version to 1.5.5.

## 1.0.15

* Updates androidx.fragment version to 1.5.4.

## 1.0.14

* Fixes device credential authentication for API versions before R.

## 1.0.13

* Updates imports for `prefer_relative_imports`.

## 1.0.12

* Updates androidx.fragment version to 1.5.2.
* Updates minimum Flutter version to 2.10.

## 1.0.11

* Fixes avoid_redundant_argument_values lint warnings and minor typos.

## 1.0.10

* Updates `local_auth_platform_interface` constraint to the correct minimum
  version.

## 1.0.9

* Updates  androidx.fragment version to 1.5.1.

## 1.0.8

* Removes usages of `FingerprintManager` and other `BiometricManager` deprecated method usages.

## 1.0.7

* Updates gradle version to 7.2.1.

## 1.0.6

* Updates androidx.core version to 1.8.0.

## 1.0.5

* Updates references to the obsolete master branch.

## 1.0.4

* Minor fixes for new analysis options.

## 1.0.3

* Removes unnecessary imports.
* Fixes library_private_types_in_public_api, sort_child_properties_last and use_key_in_widget_constructors
  lint warnings.

## 1.0.2

* Fixes `getEnrolledBiometrics` to match documented behaviour:
  Present biometrics that are not enrolled are no longer returned.
* `getEnrolledBiometrics` now only returns `weak` and `strong` biometric types.
* `deviceSupportsBiometrics` now returns the correct value regardless of enrollment state.

## 1.0.1

* Adopts `Object.hash`.

## 1.0.0

* Initial release from migration to federated architecture.
