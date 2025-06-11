> Template version: v0.0.1

<p align="center">
  <h1 align="center"> <code>local_auth</code> </h1>
</p>

This project is developed based on [local_auth@2.2.0](https://pub.dev/packages/local_auth/versions/2.2.0).

## 1. Installation and Usage

### 1.1 Installation

Go to the project directory and add the following dependencies in pubspec.yaml:

<!-- tabs:start -->

#### pubspec.yaml

```yaml
...

dependencies:
  local_auth_ohos:
    git:
      url: "https://gitcode.com/openharmony-tpc/flutter_packages.git"
      path: "packages/local_auth/local_auth_ohos"

...
```

Execute command

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 Usag

For use cases [ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/blob/br_3.7.12-ohos-1.1.1/packages/local_auth/local_auth_ohos/example/lib/main.dart)

## 2. Constraints

### 2.1 Compatibility

This document is verified based on the following versions:

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;
2. Flutter: 3.22.1-ohos-1.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

### 2.2 **Permission Requirements**

####  2.2.1 **Add permissions to the module.json5 file in the entry directory.**

Open  `entry/src/main/module.json5` and add the following information:

```diff
"requestPermissions": [
      {
        "name": "ohos.permission.CAMERA",
        "reason": "$string:reason",
        "usedScene": {
          "abilities": [
            "FormAbility"
          ],
          "when": "inuse"
        }
      },
      {
        "name": "ohos.permission.MICROPHONE",
        "reason": "$string:reason",
        "usedScene": {
          "abilities": [
            "FormAbility"
          ],
          "when": "inuse"
        }
      },
    ]
```

#### 2.2.2 **Add the reason for applying for the preceding permission to the entry directory.**

Open  `entry/src/main/resources/base/element/string.json` and add the following information:

```diff
{
  "string": [
    {
      "name": "reason",
      "value": "example"
    }
  ]
}
```

## 3. Properties

> > [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.
>
> > [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

### BiometricType

| Name        | Description       | Type | ohos Support |
|-------------|--------------------|-------|--------------|
| face        | Face Recognition   | enum  | yes          |
| fingerprint | Fingerprint        | enum  | yes          |
| weak        | Weak Biometrics    | enum  | yes          |
| strong      | Strong Biometrics  | enum  | yes          |

### AuthenticationOptions

| Name            | Description                                | Type | ohos Support |
|------------------|--------------------------------------------|------|--------------|
| biometricOnly    | Whether to use biometrics only             | bool | yes          |
| useErrorDialogs  | Whether to use default error dialogs       | bool | yes          |
| stickyAuth       | Whether to maintain authentication state after app backgrounding | bool | yes |

## 4. API

> > [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.
>
> > [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

### LocalAuthentication API

| Name                                          | Description                                      | Type     | ohos Support |
|-----------------------------------------------|--------------------------------------------------|----------|--------------|
| canCheckBiometrics / deviceSupportsBiometrics | Check if biometric hardware is supported        | function | yes          |
| isDeviceSupported                             | Check if local authentication is supported      | function | yes          |
| getAvailableBiometrics                        | Get the types of biometrics registered on device| function | yes          |
| authenticate                                  | Perform authentication                          | function | yes          |
| stopAuthentication                            | Cancel current authentication                   | function | yes          |

## 5. Known Issues

None

## 6. Others

## 7. License

This project is licensed under the [BSD 3-Clause License](https://github.com/flutter/packages/blob/main/packages/local_auth/local_auth/LICENSE). Feel free to enjoy and contribute to open-source.