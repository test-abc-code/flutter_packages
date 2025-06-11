> <p align="center">
>   <h1 align="center"> <code>local_auth</code> </h1>
> </p>
>
>
> This project is developed based on [local_auth@2.2.0](https://pub.dev/packages/local_auth/versions/2.2.0).
>
> ## 1. Installation and Usage
>
> ### 1.1 Installation Method
>
> Enter the project directory and add the following dependency in `pubspec.yaml`:
>
> <!-- tabs:start -->
>
> #### pubspec.yaml
>
> ```yaml
> ...
> 
> dependencies:
>   local_auth_ohos:
>     git:
>       url: "https://gitcode.com/openharmony-tpc/flutter_packages.git"
>       path: "packages/local_auth/local_auth_ohos"
> 
> ...
> ```
>
> Execute the command
>
> ```bash
> flutter pub get
> ```
>
> <!-- tabs:end -->
>
> ### 1.2 Usage Example
>
> For usage example, see [ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/blob/br_3.7.12-ohos-1.1.1/packages/local_auth/local_auth_ohos/example/lib/main.dart)
>
> ## 2. Constraints and Limitations
>
> ### 2.1 Compatibility
>
> Tested and passed in the following versions:
>
> 1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;
> 2. Flutter: 3.22.1-ohos-1.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;
>
> ### 2.2 Permission Requirements
>
> #### 2.2.1 Add permissions in module.json5 under the entry directory
>
> Open `entry/src/main/module.json5`, add:
>
> ```diff
> "requestPermissions": [
>       {
>         "name": "ohos.permission.CAMERA",
>         "reason": "$string:reason",
>         "usedScene": {
>           "abilities": [
>             "FormAbility"
>           ],
>           "when": "inuse"
>         }
>       },
>       {
>         "name": "ohos.permission.MICROPHONE",
>         "reason": "$string:reason",
>         "usedScene": {
>           "abilities": [
>             "FormAbility"
>           ],
>           "when": "inuse"
>         }
>       },
>     ]
> ```
>
> #### 2.2.2 Add reasons for applying the above permissions under the entry directory
>
> Open `entry/src/main/resources/base/element/string.json`, add:
>
> ```diff
> {
>   "string": [
>     {
>       "name": "reason",
>       "value": "example"
>     }
>   ]
> }
> ```
>
> ## 3. API
>
> > [!TIP] The "ohos Support" column indicates support on the ohos platform: yes means supported; no means not supported; partially means partially supported. The usage method is consistent across platforms, with effects aligned to iOS or Android.
>
> ### LocalAuthentication API
>
> | Name                     | Return Value                | Description                                      | Type     | OHOS Support |
> | ------------------------ | --------------------------- | ------------------------------------------------ | -------- | ------------ |
> | deviceSupportsBiometrics | Future<bool>                | Check if biometric hardware is supported         | function | yes          |
> | isDeviceSupported        | Future<bool>                | Check if local authentication is supported       | function | yes          |
> | getEnrolledBiometrics    | Future<List<BiometricType>> | Get the types of biometrics registered on device | function | yes          |
> | authenticate             | Future<bool>                | Perform authentication                           | function | yes          |
> | stopAuthentication       | Future<bool>                | Cancel current authentication                    | function | yes          |
>
> ## 4. Properties
>
> > [!TIP] The "ohos Support" column indicates support on the ohos platform: yes means supported; no means not supported; partially means partially supported. The usage method is consistent across platforms, with effects aligned to iOS or Android.
>
> ### BiometricType
>
> | Name        | Description      | Type | OHOS Support |
> | ----------- | ---------------- | ---- | ------------ |
> | face        | Face recognition | enum | yes          |
> | fingerprint | Fingerprint      | enum | yes          |
> | weak        | Weak biometric   | enum | yes          |
> | strong      | Strong biometric | enum | yes          |
>
> ### AuthenticationOptions
>
> | Name            | Description                                               | Type | OHOS Support |
> | --------------- | --------------------------------------------------------- | ---- | ------------ |
> | biometricOnly   | Whether to use biometrics only                            | bool | yes          |
> | useErrorDialogs | Whether to use default error dialog boxes                 | bool | yes          |
> | stickyAuth      | Whether to maintain auth status after app goes background | bool | yes          |
>
> ## 5. Known Issues
>
> None
>
> ## 6. Others
>
> ## 7. License
>
> This project is based on the [BSD 3-Clause License](https://github.com/flutter/packages/blob/main/packages/local_auth/local_auth/LICENSE), please feel free to enjoy and participate in open source.
