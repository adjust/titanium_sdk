# Adjust SDK for Titanium

This is the [Adjust](https://adjust.com)™ SDK for Titanium. It lets you measure attribution, events, and much more in your Titanium app. You can check out how to use it in the [example app](example).

If you're updating from the SDK v4, follow the [migration guide](MIGRATION.md).

## Table of contents

* [Integration guide](#page-integration)
   * [Add the SDK to your project](#add-the-sdk-to-your-project)
   * [Set up Android devices](#set-up-android-devices)
   * [Add iOS frameworks](#add-ios-frameworks)
   * [Set up SDK Signature](#set-up-sdk-signature)
   * [Initialize the Adjust SDK](#initialize-the-adjust-sdk)
   * [Build your app](#build-your-app)
   * [Test your integration](#test-your-integration)
* [Configuration](#page-configuration)
   * [Instantiate your config object](#instantiate-your-config-object)
   * [Read-only configuration](#readonly-configuration)
   * [Dynamic configuration](#dynamic-configuration)
* [Get attribution information](#page-attribution)
   * [AdjustAttribution class properties](#adjustattribution-class-properties)
   * [Trigger a function when attribution changes](#trigger-a-function-when-attribution-changes)
   * [Get current attribution information](#get-current-attribution-information)
   * [Get current attribution information with timeout](#get-current-attribution-information-timeout)
* [Set up callbacks](#page-callbacks)
   * [Session callbacks](#session-callbacks)
   * [Event callbacks](#event-callbacks)
* [Send event information](#page-events)
   * [Instantiate an AdjustEvent object](#instantiate-an-adjustevent-object)
   * [Send an event](#send-an-event)
   * [Record event revenue](#record-event-revenue)
   * [Deduplicate revenue events](#deduplicate-revenue-events)
   * [Add callback parameters](#add-callback-parameters)
   * [Add partner parameters](#add-partner-parameters)
   * [Add a callback identifier](#add-a-callback-identifier)
* [Global parameters](#page-session-parameters)
   * [Global callback parameters](#global-callback-parameters)
   * [Global partner parameters](#global-partner-parameters)
* [Deep linking](#page-deep-links)
   * [Set up deep linking](#set-up-deep-linking)
   * [Deferred deep linking](#deferred-deep-linking)
   * [Reattribution via deep links](#reattribution-via-deep-links)
   * [Enable LinkMe](#enable-linkme)
   * [Handling Deeplinks with Referrer](#handling-deeplinks-with-referrer)
* [Resolve short branded links](#page-short-links)
   * [Set up deep linking in the Adjust SDK](#set-up-deep-linking-in-the-adjust-sdk)
   * [Set up the Adjust SDK to resolve short links](#set-up-the-adjust-sdk-to-resolve-short-links)
* [Get device information](#page-device-info)
   * [Adjust device identifier](#adjust-device-identifier)
   * [Adjust device identifier with timeout](#adjust-device-identifier-timeout)
   * [ID For Advertisers](#id-for-advertisers)
   * [ID For Vendors](#id-for-vendors)
   * [Google Play Services Advertising ID](#google-play-services-advertising-id)
   * [Amazon Advertiser ID](#amazon-advertiser-id)
* [Set up privacy features](#page-privacy)
   * [Send erasure request](#send-erasure-request)
   * [Third-party sharing for specific users](#third-party-sharing-for-specific-users)
   * [Data residency](#data-residency)
   * [Consent measurement for specific users](#consent-measurement-for-specific-users)
   * [COPPA compliance](#coppa-compliance)
   * [Play Store Kids Apps (Android only)](#play-store-kids-apps-android-only)
   * [Disable device IDs reading](#disable-device-ids-reading)
* [Set up App Tracking Transparency](#page-att)
   * [Authorization statuses](#authorization-statuses)
   * [ATT authorization wrapper](#att-authorization-wrapper)
   * [Get current authorization status](#get-current-authorization-status)
   * [Custom prompt timing](#custom-prompt-timing)
   * [Disable the usage of App Tracking Transparency](#disable-att-framework)
* [Set up SKAdNetwork and conversion values](#page-skad)
   * [Disable SKAdNetwork communication](#disable-skadnetwork-communication)
   * [Update conversion values](#update-conversion-values)
   * [Listen for changes to conversion values](#listen-for-changes-to-conversion-values)
   * [Set up direct install postbacks](#set-up-direct-install-postbacks)
* [Record ad revenue information](#page-ad-revenue)
   * [Instantiate an AdjustAdRevenue object](#instantiate-an-adjustadrevenue-object)
   * [Send ad revenue](#send-ad-revenue)
   * [Record ad revenue amount](#record-ad-revenue-amount)
   * [Record ad campaign details](#record-ad-campaign-details)
   * [Add callback parameters](#ad-revenue-add-callback-parameters)
   * [Add partner parameters](#ad-revenue-add-partner-parameters)
   * [Example](#ad-revenue-example)
* [Send subscription information](#page-subscriptions)
   * [1. Instantiate a subscription object](#instantiate-a-subscription-object)
   * [2. Record subscription information](#record-subscription-information)
* [Send preinstalled app activity](#page-preinstalled)
   * [Default link token](#default-link-token)
* [First session delay](#page-first-session-delay)
   * [When and Why to Use First Session Delay](#when-to-use-first-session-delay)
   * [Enabling First Session Delay](#enabling-first-session-delay)
   * [Configuration changing while on delay](#configuration-changing-on-delay)
* [Remote Trigger Callback](#page-remote-trigger)
   * [Remote trigger object](#remote-trigger-object)
   * [Configure the remote trigger callback](#configure-remote-trigger-callback)
* [Store information](#page-store-type)
   * [Manifest metadata](#manifest-metadata)
   * [Configuration object](#configuration-object)
* [External user ID](#page-external-user-id)
   * [Set external user ID](#set-external-user-id)
   * [Get external user ID](#get-external-user-id)
   * [Remove external user ID](#remove-external-user-id)
* [License](#license)

## <a id="page-integration"></a>Integration guide

Follow the steps in this guide to set up your Titanium app to work with the Adjust SDK. The Adjust SDK requires Titanium SDK `14.0.1.GA` or later.

### <a id="add-the-sdk-to-your-project"></a>1. Add the SDK to your project

The Adjust Titanium SDK consists of a native Titanium module called `ti.adjust` and of JavaScript classes which wrap it. You can get both from the [releases page](https://github.com/adjust/titanium_sdk/releases).

1. Unzip `ti.adjust-android-<version>.zip` and `ti.adjust-iphone-<version>.zip` into the root folder of your app. This creates the `modules/android/ti.adjust` and `modules/iphone/ti.adjust` folders.
1. Add the module to the `<modules>` section of your `tiapp.xml` file:

   ```xml
   <modules>
      <module platform="android">ti.adjust</module>
      <module platform="iphone">ti.adjust</module>
   </modules>
   ```

1. Copy the JavaScript files from the `js` folder of the release's source code into the `app/lib` folder of your Alloy app (or into the `Resources` folder of a classic app):

   - `adjust.js`
   - `adjust_ad_revenue.js`
   - `adjust_app_store_purchase.js`
   - `adjust_app_store_subscription.js`
   - `adjust_config.js`
   - `adjust_deeplink.js`
   - `adjust_event.js`
   - `adjust_play_store_purchase.js`
   - `adjust_play_store_subscription.js`
   - `adjust_store_info.js`
   - `adjust_third_party_sharing.js`

1. Require the classes you need in the files where you use them. The code examples in this README use these names:

   ```js
   var Adjust = require("adjust");
   var AdjustConfig = require("adjust_config");
   var AdjustEvent = require("adjust_event");
   var AdjustAdRevenue = require("adjust_ad_revenue");
   var AdjustDeeplink = require("adjust_deeplink");
   var AdjustThirdPartySharing = require("adjust_third_party_sharing");
   var AdjustAppStoreSubscription = require("adjust_app_store_subscription");
   var AdjustPlayStoreSubscription = require("adjust_play_store_subscription");
   var AdjustAppStorePurchase = require("adjust_app_store_purchase");
   var AdjustPlayStorePurchase = require("adjust_play_store_purchase");
   var AdjustStoreInfo = require("adjust_store_info");
   ```

> **Important:** With each SDK update, update both the module and the JavaScript files.

You don't need to add the native Adjust SDKs yourself:

- On Android, the module pulls the native Adjust SDK from Maven when you build your app. You add the Google Play Services Advertising ID library and the Google Play Install Referrer library yourself (see [Set up Android devices](#set-up-android-devices)).
- On iOS, Titanium adds the native Adjust SDK as a Swift package (`https://github.com/adjust/ios_sdk`) to the Xcode project of your app when you build it.

### <a id="set-up-android-devices"></a>2. Set up Android devices

#### <a id="add-google-play-services"></a>Add Google Play Services

Apps that target the Google Play Store must use the `gps_adid` (Google Advertising ID) to identify devices. To let the Adjust SDK read it, add the Google Play Services Advertising ID library to the Gradle dependencies of your app. Create the file `app/platform/android/build.gradle` in your Alloy app (or `platform/android/build.gradle` in a classic app) with this content:

```groovy
dependencies {
   implementation 'com.google.android.gms:play-services-ads-identifier:18.2.0'
}
```

Titanium adds this file to the Android project of your app when you build it.

#### <a id="add-permissions"></a>Add permissions

The Adjust SDK includes the `com.google.android.gms.permission.AD_ID` and `android.permission.INTERNET` permissions by default. You can remove the `AD_ID` permission by adding a `remove` directive to the `<android>` section of your `tiapp.xml` file if you need to make your app COPPA-compliant or if you don't target the Google Play Store.

```xml
<android xmlns:android="http://schemas.android.com/apk/res/android">
   <manifest xmlns:tools="http://schemas.android.com/tools">
      <uses-permission android:name="com.google.android.gms.permission.AD_ID" tools:node="remove" />
   </manifest>
</android>
```

> **See also:** See Google's [`AdvertisingIdClient.Info documentation`](https://developers.google.com/android/reference/com/google/android/gms/ads/identifier/AdvertisingIdClient.Info#public-string-getid) for more information about this permission.

#### <a id="set-up-install-referrer"></a>Set up install referrer

An install referrer is a unique identifier used to attribute an install to a source. The Adjust SDK requires this information to perform attribution. To support the [Google Play Referrer API](https://developer.android.com/google/play/installreferrer), add the Google Play Install Referrer library to the same `build.gradle` file:

```groovy
dependencies {
   implementation 'com.google.android.gms:play-services-ads-identifier:18.2.0'
   implementation 'com.android.installreferrer:installreferrer:2.2'
}
```

### <a id="add-ios-frameworks"></a>3. Add iOS frameworks

The Adjust module links the frameworks listed below on iOS devices. You don't need to add them yourself.

| Framework                           | Description                                                                                                                           |
| ----------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `AdSupport.framework`               | Enables access to the device's IDFA. Also enables access to LAT information on devices running iOS 14 or earlier                      |
| `AdServices.framework`              | Handles Apple Search Ads attribution                                                                                                  |
| `StoreKit.framework`                | Enables access to the SKAdNetwork framework. Required to allow the Adjust SDK to handle communication with SKAdNetwork                |
| `AppTrackingTransparency.framework` | Required to allow the Adjust SDK to wrap user tracking consent dialog and access consent responses on devices running iOS 14 or later |

### <a id="set-up-sdk-signature"></a>4. Set up SDK Signature

If you want to use the SDK signature library to secure communications between the Adjust SDK and Adjust's servers, follow the instructions in the [SDK signature guide on the Adjust Help Center](https://help.adjust.com/en/article/sdk-signature).

### <a id="initialize-the-adjust-sdk"></a>5. Initialize the Adjust SDK

> **Important:** When running tests you should ensure that your environment is set to `AdjustConfig.EnvironmentSandbox`. Change this to `AdjustConfig.EnvironmentProduction` before you submit your application to the app store.

Make sure you initialize the Adjust SDK as soon as possible in your Titanium app, for example in `app/alloy.js`. To do this:

1. Instantiate an `AdjustConfig` object with the following information:
   - `appToken`: Your [Adjust app token](https://help.adjust.com/en/article/app-settings#view-your-app-token).
   - `environment`: The environment your app is running in. Set this to `AdjustConfig.EnvironmentSandbox` to test your app locally.
1. Pass your `AdjustConfig` instance to the `Adjust.initSdk` method to initialize the SDK.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
Adjust.initSdk(adjustConfig);
```

### <a id="build-your-app"></a>6. Build your app

Well done! You should now be able to build and run your Titanium app. Enable logging to check for any issues. Check your logs to see the `Install tracked` message.

You are ready to start attributing your users with the Adjust SDK.

### <a id="test-your-integration"></a>7. Test your integration

The Adjust SDK provides tools for testing and troubleshooting issues with your integration. To test your setup:

- Set your environment to `AdjustConfig.EnvironmentSandbox`.
- Add a sandbox filter to your Adjust dashboard results.
- Set your log level to `AdjustConfig.LogLevelVerbose`.

If you encounter any issues, email support@adjust.com with all details and logs.

#### <a id="test-google-play-services-integration"></a>Test Google Play Services integration

To test that the Adjust SDK can receive a device's Google Advertising ID, set the log level to **verbose** and the environment to **Sandbox**. Start your app and measure a session or an event. The SDK logs the `gps_adid` (Google Play Services Advertiser ID) parameter if it has read the advertising ID.

If you're experiencing issues retrieving the Google Advertising ID, open an issue in the SDK [GitHub repository](https://github.com/adjust/titanium_sdk) or contact support@adjust.com.


## <a id="page-configuration"></a>Configuration

Use the methods in this document to configure the behavior of the Adjust SDK.

### <a id="instantiate-your-config-object"></a>Instantiate your config object

```ts
constructor(appToken: string, environment: AdjustEnvironment)
```

To configure the Adjust SDK, you need to instantiate an `AdjustConfig` object. This object contains the **read-only** configuration options that you need to pass to the Adjust SDK.

To instantiate your config object, create a new `AdjustConfig` instance and pass the following arguments:

- `appToken` (`string`): Your [Adjust app token](https://help.adjust.com/en/article/app-token-and-reporting-currency#view-your-app-details).
- `environment` (`AdjustEnvironment`): The environment you want to run the SDK in. Pass ` AdjustConfig.EnvironmentSandbox` to run the SDK in sandbox mode for testing. Pass ` AdjustConfig.EnvironmentProduction` to run the SDK in production mode for release.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
Adjust.initSdk(adjustConfig);
```

### <a id="readonly-configuration"></a>Read-only configuration

**Read-only** configuration options are set in your `AdjustConfig` instance **before** the initialization of the SDK. They can't be changed while the SDK is running. You MUST configure any options you want to use before running `Adjust.initSdk`.

#### <a id="set-your-logging-level"></a>Set your logging level

```ts
setLogLevel(logLevel: AdjustLogLevel): void
```

The Adjust SDK provides configurable log levels to return different amounts of information. The following log levels are available:

| Log level                 | Description                                |
| ------------------------- | ------------------------------------------ |
| `AdjustLogLevel.Verbose`  | Enable all logging                         |
| `AdjustLogLevel.Debug`    | Enable debug logging                       |
| `AdjustLogLevel.Info`     | Only show info level logs (default option) |
| `AdjustLogLevel.Warn`     | Disable info logging                       |
| `AdjustLogLevel.Error`    | Disable warning level logging and below    |
| `AdjustLogLevel.Assert`   | Disable error level logging and below      |
| `AdjustLogLevel.Suppress` | Suppress all logging                       |

You can set your log level by calling the `setLogLevel` method with the following argument:

- `logLevel` (`AdjustLogLevel`): The log level you want to use.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.setLogLevel(AdjustLogLevel.Verbose);
Adjust.initSdk(adjustConfig);
```

#### <a id="set-external-device-identifier"></a>Set external device identifier

```ts
setExternalDeviceId(externalDeviceId: string): void
```

An external device identifier is a custom value that you can assign to a device or user. They help you recognize users across sessions and platforms. They can also help you deduplicate installs by user so that a user isn't counted as duplicate new installs. Contact your Adjust representative to get started with external device IDs.

You can use an external device ID as a custom identifier for a device. This helps you keep continuity with your other systems. Assign your external device ID by calling the `setExternalDeviceId` method with the following argument:

- `externalDeviceId` (`string`): Your external device identifier. This value is **case sensitive**. If you have imported external device IDs, make sure the value you pass matches the imported value.

> **See also:** See the [External device identifiers article](https://help.adjust.com/en/article/external-device-identifiers) in the Adjust help center for more information.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.setExternalDeviceId("{Your-External-Device-Id}");
Adjust.initSdk(adjustConfig);
```

If you want to use the external device ID in your business analytics, you can pass it as a [global callback parameter](#page-session-parameters).

You can import existing external device IDs into Adjust. This ensures that the Adjust servers match future data to your existing device records. Contact your Adjust representative for more information.

#### <a id="set-default-link-token"></a>Set default link token

```ts
setDefaultTracker(defaultTracker: string): void
```

You can configure a default link token if your app is preinstalled on a device. When a user opens the preinstalled app for the first time, the install is attributed to the default link token. To set your default link token, call the `setDefaultTracker` method with the following argument:

- `defaultTracker` (`string`): The [Adjust link token](https://help.adjust.com/en/article/links#adjust-link-token) you want to record preinstalled installs against.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.setDefaultTracker("{LinkToken}");
Adjust.initSdk(adjustConfig);
```

#### <a id="receive-ad-spend-data"></a>Receive ad spend data in attribution

```ts
enableCostDataInAttribution(): void
```

By default, the Adjust SDK doesn’t receive ad spend data as part of a user’s attribution. You can configure the SDK to request this information by calling the `enableCostDataInAttribution` method of your `AdjustConfig` instance.

Ad spend data is accessible in the user's [attribution information](#page-attribution).

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.enableCostDataInAttribution();
Adjust.initSdk(adjustConfig);
```

#### <a id="enable-background-recording"></a>Enable sending in background

```ts
enableSendingInBackground(): void
```

By default, the Adjust SDK pauses the sending of requests when your app is running in the background. You can configure the SDK to send requests in the background by enabling the background recording. To enable background recording, call the `enableSendingInBackground` method of your `AdjustConfig` instance.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.enableSendingInBackground();
Adjust.initSdk(adjustConfig);
```

#### <a id="disable-adservices-handling"></a>Disable AdServices handling (iOS only)

```ts
disableAdServices(): void
```

By default, the Adjust SDK communicates with Apple's `AdServices.framework` to retrieve Apple Search Ads attribution information. You can configure the SDK to disable this behavior by calling the `disableAdServices` method on your `AdjustConfig` instance.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.disableAdServices();
Adjust.initSdk(adjustConfig);
```

### <a id="dynamic-configuration"></a>Dynamic configuration

**Dynamic** configuration options may be changed during the SDK's lifecycle in response to events or actions taken by the user.

#### <a id="activate-offline-mode"></a>Activate offline mode

```ts
switchToOfflineMode(): void
```

> **Important:** The offline mode setting isn't remembered between sessions. Offline mode is disabled at the start of each new session.

The Adjust SDK sends event and session data to Adjust's servers in real time. You can pause the sending of information by putting the SDK in offline mode. In offline mode the SDK stores all data in a local file on the device. The SDK sends this information to Adjust's servers when you disable offline mode.

You can toggle offline mode at any time by calling the `Adjust.switchToOfflineMode` method.

```js
Adjust.switchToOfflineMode();
```

#### <a id="deactivate-offline-mode"></a>Deactivate offline mode

```ts
switchBackToOnlineMode(): void
```

You can re-enable the SDK by calling the `Adjust.switchBackToOnlineMode` method. This prompts the SDK to resume sending information.

```js
Adjust.switchBackToOnlineMode();
```

#### <a id="set-push-tokens"></a>Set push tokens

```ts
setPushToken(pushToken: string): void
```

Push tokens are used for [Audiences](https://help.adjust.com/en/article/audiences) and client callbacks. They're also required for [Uninstall and reinstall tracking](https://help.adjust.com/en/article/uninstalls-reinstalls).

Your config object contains a string `pushToken` property that you can use to store your push token. You can update this property at any time by calling the `Adjust.setPushToken` method and passing the following argument:

- `token` (`string`): Your push token.

```js
Adjust.setPushToken("{PushNotificationsToken}");
```

#### <a id="disable-the-sdk"></a>Disable the SDK

```ts
disable(): void
```

The Adjust SDK runs by default when your app is open. You can disable the Adjust SDK to stop sending information to Adjust by calling the `Adjust.disable` method. When you disable the Adjust SDK, no data is sent to Adjust and no information is recorded by the SDK. This means that any Adjust method called when the SDK is disabled won’t record anything.

```js
Adjust.disable();
```

#### <a id="enable-the-sdk"></a>Enable the SDK

```ts
enable(): void
```

If you've disabled the SDK and want to re-enable it, call the `Adjust.enable` method. When the SDK is enabled, it sends information to Adjust's servers.

```js
Adjust.enable();
```

##### <a id="check-enabled-status"></a>Check enabled status

```ts
isEnabled(callback: (isEnabled: boolean) => void): void
```

You can check if the Adjust SDK is enabled at any time by calling the `Adjust.isEnabled` method with a callback function. The status is returned to the callback function as a `boolean` value indicating if the SDK is **enabled** (`true`) or **disabled** (`false`).

```js
Adjust.isEnabled(function (isEnabled) {
   if (isEnabled) {
      console.log("SDK is enabled");
   } else {
      console.log("SDK is disabled");
   }
});
```

## <a id="page-attribution"></a>Get attribution information

When a user interacts with an Adjust link, their attribution information updates. This can happen if the user interacts with a [deep link](https://help.adjust.com/en/article/deep-links). Information about a user's attribution is represented in the `AdjustAttribution` class.

### <a id="adjustattribution-class-properties"></a>AdjustAttribution class properties

The `AdjustAttribution` class contains details about the current attribution status of the device. Any values that aren't populated for the user are returned as a `null` value.

> **Note:** The following values can only be accessed if you have called the [`enableCostDataInAttribution` method](#receive-ad-spend-data) on your `AdjustConfig` class:
>
> - `costType`
> - `costAmount`
> - `costCurrency`

| Values              | Data type | Description                                                                                                      |
| ------------------- | --------- | ---------------------------------------------------------------------------------------------------------------- |
| `trackerToken`      | `string`  | The token of the link to which the device is currently attributed                                                |
| `trackerName`       | `string`  | The name of the link to which the device is currently attributed                                                 |
| `network`           | `string`  | The name of the network to which the device is currently attributed                                              |
| `campaign`          | `string`  | The name of the campaign to which the device is currently attributed                                             |
| `adgroup`           | `string`  | The name of the adgroup to which the device is currently attributed                                              |
| `creative`          | `string`  | The name of the creative to which the device is currently attributed                                             |
| `clickLabel`        | `string`  | The [click label](https://help.adjust.com/en/article/user-rewards) that the install is tagged with               |
| `costType`          | `string`  | The campaign pricing model (for example cpi)                                                                     |
| `costAmount`        | `double`  | The cost of the install.                                                                                         |
| `costCurrency`      | `string`  | The [3 character ISO 4217 code](https://www.iban.com/currency-codes) of the currency associated with the cost.   |
| `fbInstallReferrer` | `string`  | The [Facebook install referrer](https://developers.facebook.com/docs/app-ads/install-referrer/). _Android only_. |
| `jsonResponse`      | `string`  | The attribution response that the backend sends to the SDK.                                                      |

### <a id="trigger-a-function-when-attribution-changes"></a>Trigger a function when attribution changes

```ts
setAttributionCallback(attributionCallback: (attribution: AdjustAttribution) => void): void
```

The SDK can listen for attribution changes and call a function when it detects an update. To configure your callback function, call the `setAttributionCallback` method with your function as an argument.

> **Important:** You must call the `setAttributionCallback` method **before** initializing the Adjust SDK in your app.

```js
const adjustConfig = new AdjustConfig(appToken, environment);

adjustConfig.setAttributionCallback(function (attribution) {
   // Printing all attribution properties.
   console.log("Attribution changed!");
   console.log(attribution.trackerToken);
   console.log(attribution.trackerName);
   console.log(attribution.network);
   console.log(attribution.campaign);
   console.log(attribution.adgroup);
   console.log(attribution.creative);
   console.log(attribution.clickLabel);
   console.log(attribution.costType);
   console.log(attribution.costAmount);
   console.log(attribution.costCurrency);
   console.log(attribution.fbInstallReferrer);
   console.log(attribution.jsonResponse);
});

Adjust.initSdk(adjustConfig);
```

### <a id="get-current-attribution-information"></a>Get current attribution information

```ts
getAttribution(callback: (attribution: AdjustAttribution) => void): void
```

When a user installs your app, Adjust attributes the install to a campaign. The Adjust SDK gives you access to campaign attribution details for your install. To return this information, call the `getAttribution` method to return the attribution information as an `AdjustAttribution` object.

```js
Adjust.getAttribution(function (attribution) {
   console.log("Tracker token = " + attribution.trackerToken);
   console.log("Tracker name = " + attribution.trackerName);
   console.log("Network = " + attribution.network);
   console.log("Campaign = " + attribution.campaign);
   console.log("Adgroup = " + attribution.adgroup);
   console.log("Creative = " + attribution.creative);
   console.log("Click label = " + attribution.clickLabel);
});
```

### <a id="get-current-attribution-information-timeout"></a>Get current attribution information with timeout

```ts
getAttributionWithTimeout(timeoutInMilliseconds: number, callback: (attribution: AdjustAttribution | null) => void): void
```

You can also request the current attribution information with a timeout by calling the `getAttributionWithTimeout` method. Pass a timeout in milliseconds and a callback function.

If the SDK retrieves the attribution data within the specified timeout, it supplies the value to your callback as an `AdjustAttribution` object. Otherwise, it passes `null`.

```js
Adjust.getAttributionWithTimeout(timeoutMs, function (attribution) {
   console.log("Tracker token = " + attribution.trackerToken);
   console.log("Tracker name = " + attribution.trackerName);
   console.log("Network = " + attribution.network);
   console.log("Campaign = " + attribution.campaign);
   console.log("Adgroup = " + attribution.adgroup);
   console.log("Creative = " + attribution.creative);
   console.log("Click label = " + attribution.clickLabel);
});
```

## <a id="page-callbacks"></a>Set up callbacks

Set up callbacks to trigger functions when the SDK sends information to Adjust. You can set up callbacks for **sessions** and **events**.

> **Important:** You must register your callbacks **before** initializing the SDK.

### <a id="session-callbacks"></a>Session callbacks

Set up session callbacks to trigger functions when the SDK sends session information. You can create **success** callbacks and **failure** callbacks. **Success** callbacks trigger when the SDK sends information to Adjust's servers. **Failure** callbacks trigger when the SDK encounters a problem while sending the information.

Session callbacks have access to a response data object. You can use its properties in your callback function.

| Property       | Data type | Description                                                            |
| -------------- | --------- | ---------------------------------------------------------------------- |
| `message`      | `string`  | The message from the server or the error logged by the SDK.            |
| `timestamp`    | `string`  | The timestamp from Adjust's servers.                                   |
| `adid`         | `string`  | A unique device identifier provided by Adjust.                         |
| `jsonResponse` | `string`  | The JSON string with the response from the server.                     |
| `willRetry`    | `boolean` | Indicates whether there will be an attempt to resend a failed package. |

#### <a id="success-callbacks"></a>Success callbacks

```ts
setSessionTrackingSucceededCallback(sessionTrackingSucceededCallback: (session: AdjustSessionSuccess) => void): void
```

Set up success callbacks to trigger functions when the SDK records a session.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.setSessionTrackingSucceededCallback(function (sessionSuccess) {
   // Printing all session success properties.
   console.log("Session recording succeeded!");
   console.log(sessionSuccess.message);
   console.log(sessionSuccess.timestamp);
   console.log(sessionSuccess.adid);
   console.log(sessionSuccess.jsonResponse);
});

Adjust.initSdk(adjustConfig);
```

##### <a id="example"></a>Example

This example shows how to create a callback function `sessionSuccess` and register it as a **success** callback. The function logs the timestamp at which the SDK recorded the session.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.setSessionTrackingSucceededCallback(function (sessionSuccess) {
   console.log(sessionSuccess.timestamp);
});

Adjust.initSdk(adjustConfig);
```

#### <a id="failure-callbacks"></a>Failure callbacks

```ts
setSessionTrackingFailedCallback(sessionTrackingFailedCallback: (session: AdjustSessionFailure) => void): void
```

Set up failure callbacks to trigger functions when the SDK fails to record a session.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.setSessionTrackingFailedCallback(function (sessionFailure) {
   // Printing all session failure properties.
   console.log("Session recording failed!");
   console.log(sessionFailure.message);
   console.log(sessionFailure.timestamp);
   console.log(sessionFailure.adid);
   console.log(sessionFailure.willRetry);
   console.log(sessionFailure.jsonResponse);
});

Adjust.initSdk(adjustConfig);
```

##### <a id="example-1"></a>Example

This example shows how to create a callback function `sessionFailure` and register it as a **failure** callback. The function logs the session failure message.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.setSessionTrackingFailedCallback(function (sessionFailure) {
   console.log(sessionFailure.message);
});

Adjust.initSdk(adjustConfig);
```

### <a id="event-callbacks"></a>Event callbacks

Set up event callbacks to trigger functions when the SDK sends event information. You can create **success** callbacks and **failure** callbacks. **Success** callbacks trigger when the SDK sends information to Adjust's servers. **Failure** callbacks trigger when the SDK encounters a problem while sending the information.

Event callbacks have access to a response data object. You can use its properties in your callback function.

| Property       | Data type | Description                                                            |
| -------------- | --------- | ---------------------------------------------------------------------- |
| `message`      | `string`  | The message from the server or the error logged by the SDK.            |
| `timestamp`    | `string`  | The timestamp from Adjust's servers.                                   |
| `adid`         | `string`  | A unique device identifier provided by Adjust.                         |
| `eventToken`   | `string`  | The event token                                                        |
| `callbackId`   | `string`  | The custom callback ID set on the event object                         |
| `jsonResponse` | `string`  | The JSON string with the response from the server.                     |
| `willRetry`    | `boolean` | Indicates whether there will be an attempt to resend a failed package. |

#### <a id="success-callbacks-1"></a>Success callbacks

```ts
setEventTrackingSucceededCallback(eventTrackingSucceededCallback: (event: AdjustEventSuccess) => void): void
```

Set up success callbacks to trigger functions when the SDK records an event.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.setEventTrackingSucceededCallback(function (eventSuccess) {
   // Printing all event success properties.
   console.log("Event recording succeeded!");
   console.log(eventSuccess.message);
   console.log(eventSuccess.timestamp);
   console.log(eventSuccess.adid);
   console.log(eventSuccess.eventToken);
   console.log(eventSuccess.callbackId);
   console.log(eventSuccess.jsonResponse);
});

Adjust.initSdk(adjustConfig);
```

##### <a id="example-2"></a>Example

This example shows how to create a callback function `eventSuccess` and register it as a **success** callback. The function logs the timestamp at which the SDK recorded the event.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.setEventTrackingSucceededCallback(function (eventSuccess) {
   console.log(eventSuccess.timestamp);
});

Adjust.initSdk(adjustConfig);
```

#### <a id="failure-callbacks-1"></a>Failure callbacks

```ts
setEventTrackingFailedCallback(eventTrackingFailedCallback: (event: AdjustEventFailure) => void): void
```

Set up failure callbacks to trigger functions when the SDK fails to record an event.

```js
const adjustConfig = new AdjustConfig(
   "{Your App Token}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.setLogLevel(AdjustLogLevel.Verbose);
adjustConfig.setEventTrackingFailedCallback(function (eventFailure) {
   // Printing all event failure properties.
   console.log("Event recording failed!");
   console.log(eventFailure.message);
   console.log(eventFailure.timestamp);
   console.log(eventFailure.adid);
   console.log(eventFailure.eventToken);
   console.log(eventFailure.callbackId);
   console.log(eventFailure.willRetry);
   console.log(eventFailure.jsonResponse);
});

Adjust.initSdk(adjustConfig);
```

##### <a id="example-3"></a>Example

This example shows how to create a callback function `eventFailure` and register it as a **failure** callback. The function logs the event failure message.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.setEventTrackingFailedCallback(function (eventFailure) {
   console.log(eventFailure.message);
});

Adjust.initSdk(adjustConfig);
```

## <a id="page-events"></a>Send event information

The Adjust SDK provides an `AdjustEvent` object which can be used to structure and send event information from your app to Adjust's servers.

### <a id="instantiate-an-adjustevent-object"></a>Instantiate an AdjustEvent object

```ts
constructor(eventToken: string)
```

To send event information with the Adjust SDK, you need to instantiate an `AdjustEvent` object. This object contains variables that are sent to Adjust when an event occurs in your app.

To instantiate an event object, create a new `AdjustEvent` instance and pass the following parameters:

- `eventToken` (`string`): Your Adjust [event token](https://help.adjust.com/en/article/add-events#manage-your-events).

```js
var adjustEvent = new AdjustEvent("abc123");
Adjust.trackEvent(adjustEvent);
```

### <a id="send-an-event"></a>Send an event

```js
trackEvent(adjustEvent: AdjustEvent): void
```

You can associate your [Adjust event tokens](https://help.adjust.com/en/article/add-events#add-event) to actions in your app to record them. To record an event:

- Create a new Adjust event instance and pass your event token as a string argument.
- Call the `trackEvent` method with your event instance as an argument.

```js
var adjustEvent = new AdjustEvent("abc123");
Adjust.trackEvent(adjustEvent);
```

#### <a id="events-example"></a>Example

This example shows how to record an event with the token _`g3mfiw`_ whenever a user interacts with a button.

```js
var adjustConfig = new AdjustConfig(
   "YourAppToken",
   AdjustConfig.EnvironmentSandbox,
);
Adjust.initSdk(adjustConfig);

var button = Ti.UI.createButton({ title: "Record event" });
button.addEventListener("click", function () {
   var adjustEvent = new AdjustEvent("g3mfiw");
   Adjust.trackEvent(adjustEvent);
});
```

```txt
Path:      /event
ClientSdk: titanium5.9.0
Parameters:
  android_uuid     781f17d5-5048-4fae-a4e5-77b58bab62b9
  api_level        34
  app_token        2fm9gkqubvpc
  app_version      1.0
  attribution_deeplink 1
  connectivity_type 1
  country          US
  cpu_type         arm64-v8a
  created_at       2024-01-25T14:13:16.151Z+0100
  device_manufacturer Google
  device_name      sdk_gphone64_arm64
  device_type      phone
  display_height   2205
  display_width    1080
  environment      sandbox
  event_buffering_enabled 0
  event_count      3
  event_token      g3mfiw
  gps_adid         5962dfc1-3a53-4692-850b-22c4bf4311a5
  gps_adid_attempt 2
  gps_adid_src     service
  hardware_name    UE1A.230829.036
  language         en
  mcc              310
  mnc              260
  needs_response_details 1
  os_build         UE1A.230829.036
  os_name          android
  os_version       14
  package_name     com.adjust.examples
  screen_density   high
  screen_format    long
  screen_size      normal
  session_count    2
  session_length   23
  subsession_count 1
  time_spent       23
  tracking_enabled 1
  ui_mode          1
```

### <a id="record-event-revenue"></a>Record event revenue

```ts
setRevenue(revenue: number, currency: string): void
```

You can record revenue associated with an event by setting the revenue and currency properties on your event instance. Use this feature to record revenue-generating actions in your app.

To set these properties, call the `setRevenue` method and pass the following arguments:

- `revenue` (`number`): The amount of revenue generated by the event
- `currency` (`string`): The [ISO 4217 code](https://www.iban.com/currency-codes) of the event currency.

> **See also:** Check the guide to [tracking purchases in different currencies](https://help.adjust.com/en/article/currency-conversion) for more information.

```js
var adjustEvent = new AdjustEvent("abc123");
adjustEvent.setRevenue(0.01, "EUR");
Adjust.trackEvent(adjustEvent);
```

#### <a id="events-example-1"></a>Example

This example shows how to record an event with the token _`g3mfiw`_ whenever a user interacts with a button. The function sets the `revenue` property of this event to _`0.25`_ and the `currency` property to _`EUR`_.

```js
var adjustConfig = new AdjustConfig(
   "YourAppToken",
   AdjustConfig.EnvironmentSandbox,
);
Adjust.initSdk(adjustConfig);

var button = Ti.UI.createButton({ title: "Record event" });
button.addEventListener("click", function () {
   var adjustEvent = new AdjustEvent("g3mfiw");
   adjustEvent.setRevenue(0.25, "EUR");
   Adjust.trackEvent(adjustEvent);
});
```

```txt
Path:      /event
ClientSdk: titanium5.9.0
Parameters:
  environment      sandbox
  event_count      3
  event_token      g3mfiw
  revenue          0.25
  currency         EUR
```

### <a id="deduplicate-revenue-events"></a>Deduplicate revenue events

```ts
setDeduplicationId(deduplicationId: string): void
```

You can pass an optional identifier to avoid recording duplicate events. The SDK stores the last ten identifiers and skips revenue events with duplicate transaction IDs.

To set the identifier, call the `setDeduplicationId` method and pass your deduplication ID as a `string` argument.

```js
var adjustEvent = new AdjustEvent("abc123");
adjustEvent.setDeduplicationId(deduplicationId);
Adjust.trackEvent(adjustEvent);
```

#### <a id="events-example-2"></a>Example

This example shows how to record an event with the token _`g3mfiw`_ whenever a user interacts with a button. The function sets the `deduplicationId` to _`5e85484b-1ebc-4141-aab7-25b869e54c49`_ using the `setDeduplicationId` method.

```js
var adjustConfig = new AdjustConfig(
   "YourAppToken",
   AdjustConfig.EnvironmentSandbox,
);
Adjust.initSdk(adjustConfig);

var button = Ti.UI.createButton({ title: "Record event" });
button.addEventListener("click", function () {
   var adjustEvent = new AdjustEvent("g3mfiw");
   adjustEvent.setDeduplicationId(
      "5e85484b-1ebc-4141-aab7-25b869e54c49",
   );
   Adjust.trackEvent(adjustEvent);
});
```

```txt
Path:      /event
ClientSdk: titanium5.9.0
Parameters:
  environment      sandbox
  event_count      3
  event_token      g3mfiw
  deduplication_id   5e85484b-1ebc-4141-aab7-25b869e54c49
```

### <a id="add-callback-parameters"></a>Add callback parameters

```ts
addCallbackParameter(key: string, value: string): void
```

If you [register a callback URL](https://help.adjust.com/en/article/set-up-callbacks) in the Adjust dashboard, the SDK sends a GET request to your callback URL when it records an event.

You can configure callback parameters to send to your servers. Once you configure parameters on an event, the SDK appends them to your [callback URL](https://help.adjust.com/en/article/raw-data-exports). You can use this information to analyze your users' in-app behavior with your BI system.

Add callback parameters to your event by calling the `addCallbackParameter` method with **string** key-value arguments. You can add multiple parameters by calling this method multiple times.

```js
var adjustEvent = new AdjustEvent("abc123");
adjustEvent.addCallbackParameter("key", "value");
adjustEvent.addCallbackParameter("foo", "bar");
Adjust.trackEvent(adjustEvent);
```

The Adjust SDK measures the event and sends a request to your URL with the callback parameters. For example, if you register the URL `https://www.mydomain.com/callback`, your callback looks like this:

```http
https://www.mydomain.com/callback?key=value&foo=bar
```

> **Note:** Adjust doesn't store your custom callback parameters. Custom parameters are only appended to your callback URL.

If you're using CSV uploads, make sure to add the parameters to your CSV definition.

Adjust supports many placeholders which you can use to pass information from the SDK to your URL. For example, the `{idfa}` placeholder for iOS and the `{gps_adid}` placeholder for Android. The `{publisher_parameter}` placeholder presents all callback parameters in a single string.

> **See also:** You can read more about using URL callbacks, including a full list of available values, in the [callbacks guide](https://help.adjust.com/en/article/callbacks).

#### <a id="events-example-3"></a>Example

This example shows how to record an event with the token `g3mfiw` whenever a user interacts with a button. The following callback parameters are added:

- The `event_token`
- The `revenue_amount` generated by the event

The resulting callback URL looks like this:

```http
http://www.mydomain.com/callback?event_token=g3mfiw&revenue_amount=0.05
```

```js
var adjustConfig = new AdjustConfig(
   "YourAppToken",
   AdjustConfig.EnvironmentSandbox,
);
Adjust.initSdk(adjustConfig);

var button = Ti.UI.createButton({ title: "Record event" });
button.addEventListener("click", function () {
   var adjustEvent = new AdjustEvent("g3mfiw");
   adjustEvent.addCallbackParameter("event_token", "g3mfiw");
   adjustEvent.addCallbackParameter("revenue_amount", "0.05");
   Adjust.trackEvent(adjustEvent);
});
```

```txt
Path:      /event
ClientSdk: titanium5.9.0
Parameters:
  callback_params  {"event_token":"g3mfiw","revenue_amount":"0.05"}
  environment      sandbox
  event_count      1
  event_token      g3mfiw
```

### <a id="add-partner-parameters"></a>Add partner parameters

```ts
addPartnerParameter(key: string, value: string): void
```

You can send extra information to your network partners by adding [partner parameters](https://help.adjust.com/en/article/data-sharing-ad-network#map-parameters).

Adjust sends partner parameters to [external partners](https://help.adjust.com/en/partner-setup) you have set up. This information is useful for more granular analysis and retargeting purposes. Adjust's servers forward these parameters once you have set them up and enabled them for a partner.

> **Note:** Partner parameters don't appear in raw data by default. You can add the `{partner_parameters}` placeholder to receive them as a single string.

Add partner parameters to your event by calling the `addPartnerParameter` method with **string** key-value arguments. You can add multiple parameters by calling this method multiple times.

```js
var adjustEvent = new AdjustEvent("abc123");
adjustEvent.addPartnerParameter("key", "value");
adjustEvent.addPartnerParameter("foo", "bar");
Adjust.trackEvent(adjustEvent);
```

#### <a id="events-example-4"></a>Example

This example shows how to record an event with the token `g3mfiw` whenever a user interacts with a button. The following partner parameters are added:

- The `product_id` of the associated product
- The `user_id` of the user who triggered the event

```js
var adjustConfig = new AdjustConfig(
   "YourAppToken",
   AdjustConfig.EnvironmentSandbox,
);
Adjust.initSdk(adjustConfig);

var button = Ti.UI.createButton({ title: "Record event" });
button.addEventListener("click", function () {
   var adjustEvent = new AdjustEvent("g3mfiw");
   adjustEvent.addPartnerParameter("product_id", "29");
   adjustEvent.addPartnerParameter("user_id", "835");
   Adjust.trackEvent(adjustEvent);
});
```

```txt
Path:      /event
ClientSdk: titanium5.9.0
Parameters:
  partner_params  {"product_id":"29","user_id":"835"}
  environment      sandbox
  event_count      1
  event_token      g3mfiw
```

### <a id="add-a-callback-identifier"></a>Add a callback identifier

```ts
setCallbackId(callbackId: string): void
```

You can add a custom string identifier to each event you want to measure. Adjust's servers can report on this identifier in event callbacks. This enables you to keep track of which events have been successfully measured.

Set up this identifier by calling the `setCallbackId` method with the following argument:

- `callbackId` (`string`): your unique callback ID.

```js
var adjustEvent = new AdjustEvent("abc123");
adjustEvent.setCallbackId("Your-Custom-Id");
Adjust.trackEvent(adjustEvent);
```

#### <a id="events-example-5"></a>Example

This example shows how to record an event with the token `g3mfiw` whenever a user interacts with a button. In this example, the `callbackId` is set to `f2e728d8-271b-49ab-80ea-27830a215147`.

```js
var adjustConfig = new AdjustConfig(
   "YourAppToken",
   AdjustConfig.EnvironmentSandbox,
);
Adjust.initSdk(adjustConfig);

var button = Ti.UI.createButton({ title: "Record event" });
button.addEventListener("click", function () {
   var adjustEvent = new AdjustEvent("g3mfiw");
   adjustEvent.setCallbackId("f2e728d8-271b-49ab-80ea-27830a215147");
   Adjust.trackEvent(adjustEvent);
});
```

```txt
Path:      /event
ClientSdk: titanium5.9.0
Parameters:
  environment      sandbox
  event_count      3
  event_token      g3mfiw
  callback_id      f2e728d8-271b-49ab-80ea-27830a215147
```

## <a id="page-session-parameters"></a>Global parameters

If you [register a callback URL](https://help.adjust.com/en/article/recommended-placeholders-callbacks) in the Adjust dashboard, Adjust sends a GET request to your callback URL when the SDK measures a session.

### <a id="global-callback-parameters"></a>Global callback parameters

> **Note:** The Adjust SDK merges global callback parameters with event callback parameters. Event callback parameters take priority over global callback parameters. This means that if you add a parameter key to both an event and a global callback, the SDK sends the event parameter.

You can configure callback parameters to your servers. Once you configure global parameters, the SDK appends them to your callback URL. You can use this information to analyze your users' in-app behavior with your BI system.

#### <a id="add-global-callback-parameters"></a>Add global callback parameters

```ts
addGlobalCallbackParameter(key: string, value: string): void
```

Add callback parameters to your event by calling the `addGlobalCallbackParameter` method with `string` key-value arguments. You can add multiple parameters by calling this method multiple times.

```js
Adjust.addGlobalCallbackParameter("key", "value");
```

#### <a id="remove-global-callback-parameters"></a>Remove global callback parameters

```ts
removeGlobalCallbackParameter(key: string): void
```

You can remove specific global callback parameters if they're no longer required. To do this, pass the parameter `key` to the `removeGlobalCallbackParameter` method.

```js
Adjust.removeGlobalCallbackParameter("key");
```

#### <a id="reset-global-callback-parameters"></a>Reset global callback parameters

```ts
removeGlobalCallbackParameters(): void
```

You can remove all global parameters if they're no longer required. To do this, call the `removeGlobalCallbackParameters` method.

```js
Adjust.removeGlobalCallbackParameters();
```

### <a id="global-partner-parameters"></a>Global partner parameters

You can send extra information to your network partners by adding [partner parameters](https://help.adjust.com/en/article/data-sharing-ad-network#map-parameters).

Adjust sends partner parameters to [external partners](https://help.adjust.com/en/partner-setup) you've set up. This information is useful for more granular analysis and retargeting purposes. Adjust's servers forward these parameters once you've set them up and enabled them for a partner.

> **Note:** Partner parameters don't appear in raw data by default. You can add the `{partner_parameters}` placeholder to receive them as a single string.

#### <a id="add-global-partner-parameters"></a>Add global partner parameters

```ts
addGlobalPartnerParameter(key: string, value: string): void
```

Send partner parameters with your session by calling the `addGlobalPartnerParameter` method with `string` key-value arguments. You can add multiple parameters by calling this method multiple times.

```js
Adjust.addGlobalCallbackParameter("key", "value");
```

#### <a id="remove-global-partner-parameters"></a>Remove global partner parameters

```ts
removeGlobalPartnerParameter(key: string): void
```

You can remove specific global partner parameters if they're no longer required. To do this, pass the parameter key to the `removeGlobalPartnerParameter` method.

```js
Adjust.removeGlobalPartnerParameter("key");
```

#### <a id="reset-global-partner-parameters"></a>Reset global partner parameters

```ts
removeGlobalPartnerParameters(): void
```

You can remove all global partner parameters if they're no longer required. To do this, call the `resetGlobalPartnerParameters` method.

```js
Adjust.removeGlobalPartnerParameters();
```

## <a id="page-deep-links"></a>Deep linking

You can create deep links to take users to specific pages in your app. The Adjust SDK uses different logic depending on if the user already has your app installed on their device:

- Direct deep linking: occurs if the user already has your app installed. The link takes the user to the page specified in the link
- Deferred deep linking: occurs if the user doesn't have your app installed. The link takes the user to a storefront to install your app first. After the user installs the app, it opens to the page specified in the link.

The SDK can read deep link data after a user opens your app from a link.

### <a id="set-up-deep-linking"></a>Set up deep linking

To use deep links with the Adjust SDK, you first need to enable the opening and reading of deep link information in your app.

#### <a id="android-url-scheme"></a>Android: custom URL scheme

Add an `intent-filter` with your custom URL scheme to the main activity of your app in the `<android>` section of your `tiapp.xml` file:

```xml
<android xmlns:android="http://schemas.android.com/apk/res/android">
   <manifest>
      <application>
         <activity android:name=".YourAppActivity">
            <intent-filter>
               <action android:name="android.intent.action.MAIN" />
               <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
            <intent-filter>
               <data android:scheme="your-scheme" />
               <action android:name="android.intent.action.VIEW" />
               <category android:name="android.intent.category.DEFAULT" />
               <category android:name="android.intent.category.BROWSABLE" />
            </intent-filter>
         </activity>
      </application>
   </manifest>
</android>
```

Replace `YourAppActivity` with the name of your main activity and `your-scheme` with your custom URL scheme.

#### <a id="ios-url-scheme"></a>iOS: custom URL scheme

Add your custom URL scheme to the `<plist>` section of your `tiapp.xml` file:

```xml
<ios>
   <plist>
      <dict>
         <key>CFBundleURLTypes</key>
         <array>
            <dict>
               <key>CFBundleURLName</key>
               <string>your.bundle.id</string>
               <key>CFBundleURLSchemes</key>
               <array>
                  <string>your-scheme</string>
               </array>
            </dict>
         </array>
      </dict>
   </plist>
</ios>
```

#### <a id="ios-universal-links"></a>iOS: universal links

Enable universal links for your app in the Adjust dashboard as described in the [iOS SDK guide](https://dev.adjust.com/en/sdk/ios/features/deep-links/direct). Then add the associated domain from the dashboard to the `<entitlements>` section of your `tiapp.xml` file:

```xml
<ios>
   <entitlements>
      <dict>
         <key>com.apple.developer.associated-domains</key>
         <array>
            <string>applinks:example.adj.st</string>
         </array>
      </dict>
   </entitlements>
</ios>
```

Replace `example.adj.st` with the universal link domain from the dashboard.

#### <a id="read-deep-links"></a>Read deep links in your app

When a user opens your app from a deep link, read the link with Titanium's APIs and pass it to the Adjust SDK:

```js
function handleDeeplink(url) {
   if (url) {
      Adjust.processDeeplink(new AdjustDeeplink(url));
   }
}

if (OS_IOS) {
   // App launched from a link
   handleDeeplink(Ti.App.arguments.url);
   // App already running and opened from a custom URL scheme link
   Ti.App.iOS.addEventListener("handleurl", function (e) {
      handleDeeplink(e.launchOptions.url);
   });
   // Universal links
   Ti.App.iOS.addEventListener("continueactivity", function (e) {
      if (e.activityType === "NSUserActivityTypeBrowsingWeb") {
         handleDeeplink(e.webpageURL);
      }
   });
} else if (OS_ANDROID) {
   var rootActivity = Ti.Android.rootActivity;
   // App launched from a link
   handleDeeplink(rootActivity.intent.data);
   // App already running and opened from a link
   rootActivity.addEventListener("newintent", function (e) {
      handleDeeplink(e.intent.data);
   });
}
```

`OS_IOS` and `OS_ANDROID` are Alloy constants. In a classic app, check `Ti.Platform.osname` instead.

### <a id="deferred-deep-linking"></a>Deferred deep linking

#### <a id="disable-deferred-deep-linking"></a>Disable deferred deep linking

```ts
disableDeferredDeeplinkOpening(): void
```

The SDK opens deferred deep links by default. You can configure this by calling the `disableDeferredDeeplinkOpening` method.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.disableDeferredDeeplinkOpening();

Adjust.initSdk(adjustConfig);
```

#### <a id="set-up-a-deferred-deep-link-delegate"></a>Set up a deferred deep link delegate

```ts
setDeferredDeeplinkCallback(deferredDeeplinkCallback: (deeplink: string) => void): void
```

You can configure the Adjust SDK to call a delegate function when it receives a deferred deep link. This delegate function receives the deep link as a `string` argument.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.setDeferredDeeplinkCallback(function (deeplink) {
   console.log("Deferred deep link URL content: " + deeplink);
});

Adjust.initSdk(adjustConfig);
```

#### <a id="deep-links-example"></a>Example

This example shows how to log a deep link address when the user opens a deferred deep link.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.setDeferredDeeplinkCallback(function(deeplink) {
    console.log("Deferred deep link URL: " + deeplink);
});

Adjust.initSdk(adjustConfig);
```

### <a id="reattribution-via-deep-links"></a>Reattribution via deep links

```ts
processDeeplink(adjustDeeplink: AdjustDeeplink): void
```

Adjust enables you to run re-engagement campaigns using deep links. For more information, check out how to set up [Deep links in Campaign Lab](https://help.adjust.com/en/article/deep-links).

To reattribute your user, you need to call the `processDeeplink` method when the app receives deep link content. The Adjust SDK then looks for new attribution data within the deep link. If the SDK finds new information, it forwards the information to Adjust's servers for reattribution. See [Read deep links in your app](#read-deep-links) for how to get the link in Titanium.

```js
Adjust.processDeeplink(new AdjustDeeplink(url));
```

### <a id="enable-linkme"></a>Enable LinkMe

```ts
enableLinkMe(): void
```

The Adjust SDK lets you copy deep link information from the device pasteboard. When combined with Adjust’s LinkMe solution, this feature enables deferred deep linking on devices running iOS 15 and above.

> **Important:** The Adjust SDK checks the pasteboard when a user opens the app for the first time. The device displays a dialog asking if the user wants to allow the app to read the pasteboard.

When a user clicks on a LinkMe URL they have the option to copy the link information to their system pasteboard. You can use the Adjust SDK to read the system pasteboard for deep link information. If deep link information is present, the SDK forwards the user to the correct page in your app.

To enable pasteboard checking in your app, call the `enableLinkMe` method on your config object:

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.enableLinkMe();

Adjust.initSdk(adjustConfig);
```

### <a id="handling-deeplinks-with-referrer"></a>Handling Deeplinks with Referrer

An optional referrer URL used to track source of the deeplink or app open for better attribution or reattribution and deep linking. For example, channels like SEO / Organic Search, Adjust links are not directly used. If the client's root domain has Android App Links implemented and triggers an app opening, For such channels, we may have to rely on signals coming from the referrer URL to attribute or reattribute users.

If your app is able to obtain this information internally (see how it's done on [iOS](https://dev.adjust.com/en/sdk/ios/features/deep-links/direct#handling-deeplinks-with-referrer) and [Android](https://dev.adjust.com/en/sdk/android/features/deep-links#handling-deeplinks-with-referrer)), you can pass the referrer information to the SDK as described below:

```js
var adjustDeeplink = new AdjustDeeplink("DeepLinkThatLaunchedAnApp");
adjustDeeplink.setReferrer("Referrer");

Adjust.processDeeplink(adjustDeeplink);
```

## <a id="page-short-links"></a>Resolve short branded links

Adjust's [link shortener solution](https://help.adjust.com/en/article/short-branded-links) converts your complex and long links into cleaner and shorter links. The shortened links retain deep link and campaign information, and route users to the app store, if they don't have your app installed.

Use the method described in this section to resolve your short links.

### <a id="set-up-deep-linking-in-the-adjust-sdk"></a>Set up deep linking in the Adjust SDK

In the Adjust SDK, add support for the following:

- [URI schemes](#page-deep-links)
- [Deferred deep linking](#deferred-deep-linking)

> **Note:** You don't need to set up LinkMe or Link resolution to use Adjust’s link shortener solution.

### <a id="set-up-the-adjust-sdk-to-resolve-short-links"></a>Set up the Adjust SDK to resolve short links

```ts
processAndResolveDeeplink(adjustDeeplink: AdjustDeeplink, callback: (resolvedLink: string) => void): void
```

Call the `processAndResolveDeeplink` method to resolve a short Adjust link URL that deep linked users into your app.

```js
Adjust.processAndResolveDeeplink(
   new AdjustDeeplink("url"),
   function (resolvedLink) {
      console.log("Resolved link = " + resolvedLink);
   },
);
```

In case the link you sent to `processAndResolveDeeplink` method was shortened, `resolvedLink` returns the extended original link. In case the link you passed to the method wasn't shortened, then `resolvedLink` contains the same link you have passed.

## <a id="page-device-info"></a>Get device information

The Adjust SDK contains helper methods that return device information. Use these methods to add details to your callbacks and improve your reporting.

### <a id="adjust-device-identifier"></a>Adjust device identifier

```js
getAdid(callback: (adid: string) => void): void
```

Adjust generates a unique Adjust Device ID (ADID) for each device. Call the `getAdid` method to return this ID as a `string`.

```js
Adjust.getAdid(function (adid) {
   // Use adid value.
});
```

### <a id="adjust-device-identifier-timeout"></a>Adjust device identifier with timeout

```ts
getAdidWithTimeout(timeoutInMilliseconds: number, callback: (adid: string | null) => void): void
```

You can also request the ADID asynchronously by calling the `getAdidWithTimeout` method. Pass a timeout in milliseconds and a callback function.

If the SDK retrieves the ADID within the specified timeout, it supplies the value to your callback as a `string`. Otherwise, it passes `null`.

```js
Adjust.getAdidWithTimeout(timeoutMs, function (adid) {
   // Use adid value.
});
```

### <a id="id-for-advertisers"></a>ID For Advertisers

```js
getIdfa(callback: (idfa: string) => void): void
```

The ID for Advertisers (IDFA) is a device-specific identifier for Apple devices. Call the `getIdfa` method to return this ID as a `string`.

```js
Adjust.getIdfa(function (idfa) {
   // Use idfa value.
});
```

### <a id="id-for-vendors"></a>ID For Vendors

```js
getIdfv(callback: (idfv: string) => void): void
```

The ID for Vendors (IDFV) is a vendor-specific identifier for Apple devices. Call the `getIdfv` method to return this ID as a `string`.

```js
Adjust.getIdfv(function (idfv) {
   // Use idfv value.
});
```

### <a id="google-play-services-advertising-id"></a>Google Play Services Advertising ID

```js
getGoogleAdId(callback: (googleAdId: string) => void): void
```

The Google Play Services Advertising ID (GPS ADID) is a device-specific identifier for Android devices.

Users can opt out of sharing their GPS ADID by toggling the "Opt out of Ads Personalization" setting on their device. When a user enables this setting, the Adjust SDK returns a string of zeros when trying to read the GPS ADID.

You can access this value by calling the `getGoogleAdId` method in a background thread. Assign a delegate function to access the GPS ADID value.

```js
Adjust.getGoogleAdId(function (googleAdId) {
   // Use googleAdId string value.
});
```

### <a id="amazon-advertiser-id"></a>Amazon Advertiser ID

```js
getAmazonAdId(callback: (amazonAdId: string) => void): void
```

The Amazon Advertising ID (Amazon Ad ID) is a device-specific identifier for Android devices. Call the `getAmazonAdId` method to return this ID as a `string`.

```js
Adjust.getAmazonAdId(function (amazonAdId) {
   // Use amazonAdId string value.
});
```

## <a id="page-privacy"></a>Set up privacy features

The Adjust SDK contains features that you can use to handle user privacy in your app.

### <a id="send-erasure-request"></a>Send erasure request

```ts
gdprForgetMe(): void
```

The EU’s General Data Protection Regulation (GDPR) and similar privacy laws worldwide (CCPA, LGPD, etc.) grant data subjects comprehensive rights when it comes to the processing of their personal data. These rights include, among others, the right to erasure (see [Art. 17 GDPR](https://gdpr.eu/article-17-right-to-be-forgotten/))([1](https://help.adjust.com/en/article/gdpr#ref-1)). As a data processor, Adjust is obliged to support you (the data controller) in the processing of such requests from your (app) users.

You can send the user's erasure request to Adjust by calling the `gdprForgetMe` method. Once Adjust has been notified:

- Adjust will permanently delete all of the user’s historical personal data from its internal systems and database.
- Adjust will no longer receive data from this user/device via the Adjust SDK.([2](https://help.adjust.com/en/article/gdpr#ref-2))

```js
Adjust.gdprForgetMe();
```

### <a id="third-party-sharing-for-specific-users"></a>Third-party sharing for specific users

You can use the Adjust SDK to record when a user changes their third-party sharing settings. Third party sharing settings are configured using the `AdjustThirdPartySharing` class.

> **Important:** In order to record the third-party sharing settings since the beginning, you need to call the `Adjust.trackThirdPartySharing` API before SDK initialization.

#### <a id="instantiate-an-adjustthirdpartysharing-object"></a>Instantiate an AdjustThirdPartySharing object

```ts
constructor(isEnabled: boolean | null)
```

To enable or disable third party sharing with the Adjust SDK, you need to instantiate an `AdjustThirdPartySharing` object. This object contains variables that control how third party sharing is handled by Adjust.

To instantiate a third party sharing object, create a new `AdjustThirdPartySharing` instance and pass the following parameters:

- `isEnabled` (`boolean` or `null`): Whether third party sharing is enabled. Pass `true` to enable third party sharing or `false` to disable third party sharing. If you just want to adjust partner sharing settings for the current state of `isEnabled` toggle, pass `null`.

```js
var adjustThirdPartySharing = new AdjustThirdPartySharing(true);

Adjust.trackThirdPartySharing(adjustThirdPartySharing);
```

> **Note:** If you set the `isEnabled` property to `false`, Adjust stops sharing the user's data with third parties. The Adjust SDK continues to work as expected.

Once you've instantiated your `AdjustThirdPartySharing` object, you can send the information to Adjust by calling the `Adjust.trackThirdPartySharing` method with your `AdjustThirdPartySharing` instance as an argument.

```js
var adjustThirdPartySharing = new AdjustThirdPartySharing(false);

Adjust.trackThirdPartySharing(adjustThirdPartySharing);
```

#### <a id="send-granular-information"></a>Send granular information

```ts
addGranularOption(partnerName: string, key: string, value: string): void
```

You can attach granular information when a user updates their third-party sharing preferences. Use this information to communicate more detail about a user's decision. To do this, call the `addGranularOption` method with the following parameters:

- `partnerName` (`string`): The name of the partner for whom the granular option applies.
- `key` (`string`): The option key.
- `value` (`string`): The option value.

```js
var adjustThirdPartySharing = new AdjustThirdPartySharing(null);

adjustThirdPartySharing.addGranularOption("PartnerA", "key", "value");

Adjust.trackThirdPartySharing(adjustThirdPartySharing);
```

##### <a id="manage-facebook-limited-data-use"></a>Manage Facebook Limited Data Use

> **Important:** The Adjust SDK sends information to Facebook as soon as the app is installed. You need to make sure you call this method **before** initializing the SDK.

Facebook provides a feature called Limited Data Use (LDU) to comply with the California Consumer Privacy Act (CCPA). This feature enables you to notify Facebook when a California-based user is opted out of the sale of data. You can also use it if you want to opt all users out by default.

You can update the Facebook LDU status by passing the following arguments to the `addGranularOption` method:

| Parameter                         | Description                                                                                                                                                                                         |
| --------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `partner_name`                    | Use `facebook` to toggle LDU.                                                                                                                                                                       |
| `data_processing_options_country` | The country in which the user is located.<ul><li>`0`: Request that Facebook use geolocation.</li><li>`1`: United States of America.</li></ul>                                                       |
| `data_processing_options_state`   | Notifies Facebook in which state the user is located.<ul><li>`0`: Request that Facebook use geolocation.</li><li>`1000`: California.</li><li>`1001`: Colorado</li><li>`1002`: Connecticut</li></ul> |

> **Note:** If you call this method with a `0` value for **either** `data_processing_options_country` or `data_processing_options_state`, the Adjust SDK passes **both** fields back as `0`.

```js
var adjustThirdPartySharing = new AdjustThirdPartySharing(null);

adjustThirdPartySharing.addGranularOption(
   "facebook",
   "data_processing_options_country",
   "1",
);
adjustThirdPartySharing.addGranularOption(
   "facebook",
   "data_processing_options_state",
   "1000",
);

Adjust.trackThirdPartySharing(adjustThirdPartySharing);
```

##### <a id="provide-consent-data-to-google-digital-markets-act-compliance"></a>Provide consent data to Google (Digital Markets Act compliance)

> **Important:** Passing these options is required if you use Google Ads or Google Marketing Platform and have users located in the European Economic Area (EEA).

To comply with the EU's Digital Markets Act (DMA), Google Ads and the Google Marketing Platform require explicit consent to receive Adjust’s attribution requests to their APIs. To communicate this consent, you need to add the following granular options to your third party sharing instance for the partner `google_dma`.

| Key                  | Value                            | Description                                                                                                                                                                                                             |
| -------------------- | -------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `eea`                | `1` (positive) \| `0` (negative) | Informs Adjust whether users installing the app are within the European Economic Area.<br />This includes EU member states, Switzerland, Norway, Iceland and Slovenia.                                                  |
| `ad_personalization` | `1` (positive) \| `0` (negative) | Informs Adjust whether users consented with being served personalized ads via Google Ads and/or Google Marketing Platform.<br />This parameter also informs the `npa` parameter reserved for Google Marketing Platform. |
| `ad_user_data`       | `1` (positive) \| `0` (negative) | Informs Adjust whether users consented with their advertiser ID being leveraged for attribution purposes.                                                                                                               |

```js
var adjustThirdPartySharing = new AdjustThirdPartySharing(null);
adjustThirdPartySharing.addGranularOption("google_dma", "eea", "1");
adjustThirdPartySharing.addGranularOption(
   "google_dma",
   "ad_personalization",
   "1",
);
adjustThirdPartySharing.addGranularOption("google_dma", "ad_user_data", "1");
Adjust.trackThirdPartySharing(adjustThirdPartySharing);
```

##### <a id="provide-consent-data-to-amazon-ads-digital-markets-act-compliance"></a>Provide consent data to Amazon Ads (Digital Markets Act compliance)

> **Important:** Passing these options is required if you use Amazon Ads and have users located in the European Economic Area (EEA).

To comply with the EU's Digital Markets Act (DMA), Amazon Ads requires explicit consent to receive Adjust’s attribution requests to their APIs. To communicate this consent, you need to add the following granular options to your third party sharing instance for the partner `amazon_dma`.

| Key            | Value                            | Description                                                                                                                                                                                                                    |
| -------------- | -------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `ad_user_data` | `1` (positive) \| `0` (negative) | Informs Amazon Ads whether users granted consent to personal data being shared for measurement purposes or not. The consent applies to all the Core Platform Services (CPS) advertisers have specified in their Amazon Ads UI. |
| `ad_storage`   | `1` (positive) \| `0` (negative) | Informs whether users consented to Amazon Ads with storage related to advertising                                                                                                                                              |

```js
var adjustThirdPartySharing = new AdjustThirdPartySharing(null);
adjustThirdPartySharing.addGranularOption("amazon_dma", "ad_user_data", "1");
adjustThirdPartySharing.addGranularOption("amazon_dma", "ad_storage", "1");
Adjust.trackThirdPartySharing(adjustThirdPartySharing);
```

#### <a id="update-partner-settings"></a>Update partner sharing settings

```ts
addPartnerSharingSetting(partnerName: string, key: string, value: boolean): void
```

By default, Adjust shares all metrics with any partners you've configured in your app settings. You can use the Adjust SDK to update your third party sharing settings on a per-partner basis. To do this, call the `addPartnerSharingSetting` method with the following arguments:

| Argument      | Data type | Description                                                                                                                                                                                  |
| ------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `partnerName` | `String`  | The partner ID. [Download the full list of available partners](https://assets.ctfassets.net/5s247im0esyq/5jhb3a1HH9BhVcxnfAuxWK/2ed006a17111c589a3e20c93595d2d4f/adjust-partner-modules.csv) |
| `key`         | `String`  | The metric to share with the partner                                                                                                                                                         |
| `value`       | `Boolean` | The user's decision                                                                                                                                                                          |

Use the `partnerName` argument to choose the partner scope whose metric sharing settings you want to disable or re-enable:

- Pass `all` to update sharing for all partners, including SAN partners, module partners, and dynamic callbacks.
- Pass the partner ID to update sharing for a specific partner. Partner IDs are supported for SAN and non-SAN partners, and are recommended.
- Pass `dynamic_callbacks` to update sharing for dynamic callbacks.

> **Note:** For SAN modules, you can use the partner name instead of the partner ID. `partnerName` is kept for backward compatibility.

> **Note:** Partner Sharing Settings are also controlled with dynamic callbacks that Adjust can receive from the tracker link parameters like `install_callback`, `event_callback`, etc. For dynamic callbacks there exist a special partner selector key: `dynamic_callbacks`, which can be used to enable/disable dynamic callbacks sending.

You can use the `key` to specify which metrics you want to disable or re-enable. If you want to enable/disable sharing all metrics, you can use the `all` key. The full list of available metrics is available below:

- `ad_revenue`
- `all`
- `update`
- `att_update`
- `event`
- `install`
- `reattribution`
- `reattribution_reinstall`
- `reinstall`
- `rejected_install`
- `rejected_reattribution`
- `sdk_click`
- `sdk_info`
- `session`
- `subscription`
- `uninstall`

##### <a id="metrics-group"></a>Metrics group

When you set a `false` value against a metric for a partner, Adjust stops sharing the metric along with all the child metrics under the group with the partner. These nested groups are:

- session
   - install
      - rejected_install
   - reinstall
   - reattribution
   - rejected_reattribution
   - reattribution_reinstall

Here,

- If you disable sharing of `session`, all its child metrics will also be disabled.
- If you disable sharing of `session` but enable `reattribution`, all its child metrics except `reattribution` will be disabled.
- If you disable sharing of `session` but enable `install`, all the child metrics of `session` except `install` will be disabled. Child metrics of `install` will remain enabled.
- If you enable sharing of `session` but disable `install`, all its child metrics of `session` except `install` will be enabled. Child metrics of `install` will remain disabled.

> **Tip:** If you only want to share a few metrics with a partner, you can pass the `all` key with a `false` value to disable all sharing and then pass individual metrics with a `true` value to limit what you share.

##### <a id="examples"></a>Examples

If you want to stop sharing all metrics with a specific partner, pass the `all` key with a `false` value.

```js
var adjustThirdPartySharing = new AdjustThirdPartySharing(null);
adjustThirdPartySharing.addPartnerSharingSetting("partner_id", "all", false);
Adjust.trackThirdPartySharing(adjustThirdPartySharing);
```

To re-enable sharing with a specific partner, pass the `all` key with a `true` value.

```js
var adjustThirdPartySharing = new AdjustThirdPartySharing(null);
adjustThirdPartySharing.addPartnerSharingSetting("partner_id", "all", true);
Adjust.trackThirdPartySharing(adjustThirdPartySharing);
```

If you want to share data only with `partner_id`, you need to pass:

- `all` key for `all` partners with a `false` value to disable sharing all information for all the partners.
- `all` key for `partner_id` with a `true` value to enable sharing all information for that partner explicitly.

```js
var adjustThirdPartySharing = new AdjustThirdPartySharing(null);
adjustThirdPartySharing.addPartnerSharingSetting("all", "all", false);
adjustThirdPartySharing.addPartnerSharingSetting("partner_id", "all", true);
Adjust.trackThirdPartySharing(adjustThirdPartySharing);
```

If you want to share only `session` data with `all` the partners, you need to pass:

- `all` key for `all` partners with a `false` value to disable sharing all information for all the partners.
- `session` key for `all` partners with a `true` value to enable sharing `session` data and all its related "child" metrics for `all` the partners.

```js
var adjustThirdPartySharing = new AdjustThirdPartySharing(null);
adjustThirdPartySharing.addPartnerSharingSetting("all", "all", false);
adjustThirdPartySharing.addPartnerSharingSetting("all", "session", true);
Adjust.trackThirdPartySharing(adjustThirdPartySharing);
```

If you want to share only `session` data with `partner_id`, you need to pass:

- `all` key for `all` partners with a `false` value to disable sharing all information for all the partners.
- `session` key for `partner_id` with a `true` value to enable sharing `session` data and all its related "child" metrics for that partner.

```js
var adjustThirdPartySharing = new AdjustThirdPartySharing(null);
adjustThirdPartySharing.addPartnerSharingSetting("all", "all", false);
adjustThirdPartySharing.addPartnerSharingSetting("partner_id", "session", true);
Adjust.trackThirdPartySharing(adjustThirdPartySharing);
```

If you want to disable `dynamic_callbacks`, pass the `all` key with a `false` value.

```js
var adjustThirdPartySharing = new AdjustThirdPartySharing(null);
adjustThirdPartySharing.addPartnerSharingSetting(
   "dynamic_callbacks",
   "all",
   false,
);
Adjust.trackThirdPartySharing(adjustThirdPartySharing);
```

You can stop or start sharing specific metrics by calling the `addPartnerSharingSetting` method multiple times with different keys. For example, if you only want to share event information with a partner, you can pass:

- `all` with a `false` value to disable sharing all information.
- `event` with a `true` value to enable event sharing

> **Note:** Specific keys always take priority over `all`. If you pass `all` with other keys, the individual key values override the `all` setting.

```js
var adjustThirdPartySharing = new AdjustThirdPartySharing(null);
adjustThirdPartySharing.addPartnerSharingSetting("partner_id", "all", false);
adjustThirdPartySharing.addPartnerSharingSetting("partner_id", "event", true);
Adjust.trackThirdPartySharing(adjustThirdPartySharing);
```

#### <a id="get-current-third-party-sharing-settings"></a>Get current third-party sharing settings

After you send third-party sharing settings to Adjust, the response contains the current overall settings from the Adjust backend. You can access this information by calling a getter method or configuring a change callback.

##### <a id="getter-method-third-party-sharing-settings-timeout"></a>Getter method for third-party sharing settings with timeout

```ts
getThirdPartySharingSettingsWithTimeout(timeoutInMilliseconds: number, callback: (thirdPartySharingSettingsJson: string | null) => void): void
```

You can request the current third-party sharing settings with a timeout by calling `Adjust.getThirdPartySharingSettingsWithTimeout`, providing a timeout (in milliseconds) and a callback function. If the SDK has the settings available or receives them within the specified timeout, it passes a JSON string containing the third-party sharing settings to your callback. Otherwise, it passes `null`.

```js
Adjust.getThirdPartySharingSettingsWithTimeout(
   timeoutInMilliseconds,
   function (thirdPartySharingSettingsJson) {
      // read thirdPartySharingSettingsJson
   },
);
```

##### <a id="trigger-a-function-when-third-party-sharing-settings-changes"></a>Trigger a function when third-party sharing settings change

```ts
setThirdPartySharingSettingsChangedCallback(callback: (thirdPartySharingSettings: AdjustThirdPartySharingSettings) => void): void
```

The SDK can listen for third-party sharing settings updates and call a function when it receives changed settings from the backend. The callback is triggered when the received settings differ from the latest cached settings.

To configure this, set your callback function on your `AdjustConfig` instance before initializing the SDK.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.setThirdPartySharingSettingsChangedCallback(
   function (thirdPartySharingSettings) {
      // read thirdPartySharingSettings.thirdPartySharingSettingsJson
   },
);

Adjust.initSdk(adjustConfig);
```

### <a id="data-residency"></a>Data residency

```ts
setUrlStrategy(urlStrategyDomains: string[], useSubdomains: boolean, isDataResidency: boolean): void
```

The URL strategy feature allows you to set either:

- The country in which Adjust stores your data (data residency).
- The endpoint to which the Adjust SDK sends traffic (URL strategy).

This is useful if you're operating in a country with strict privacy requirements. When you set your URL strategy, Adjust stores data in the selected data residency region or sends traffic to the chosen domain.

To set your country of data residency, call the `setUrlStrategy` method on your `AdjustConfig` instance with the following parameter:

- `urlStrategyDomains` (`string[]`): The array of the endpoints to which you want to send SDK traffic.
- `useSubdomains` (`boolean`): Whether the domain should be treated as an Adjust domain. If `true`, the SDK will prefix the domains with Adjust-specific subdomains. If `false`, the SDK will use the provided domain as-is, without adding any prefixes.
- `isDataResidency` (`boolean`): Whether the domain should be used for data residency.

| IR: strategy              | Main and fallback domain          | Use sub domains | Is Data Residency |
| ------------------------- | --------------------------------- | --------------- | ----------------- |
| EU data residency         | `"eu.adjust.com"`                 | `true`          | `true`            |
| Turkish data residency    | `"tr.adjust.com"`                 | `true`          | `true`            |
| US data residency         | `"us.adjust.com"`                 | `true`          | `true`            |
| China global URL strategy | `"adjust.world"`, `"adjust.com"`  | `true`          | `false`           |
| China URL strategy        | `"adjust.cn"`, `"adjust.com"`     | `true`          | `false`           |
| China only URL strategy   | `"adjust.cn"`                     | `true`          | `false`           |
| India URL strategy        | `"adjust.net.in"`, `"adjust.com"` | `true`          | `false`           |

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.setUrlStrategy(["eu.adjust.com"], true, true);
Adjust.initSdk(adjustConfig);
```

### <a id="consent-measurement-for-specific-users"></a>Consent measurement for specific users

```ts
trackMeasurementConsent(measurementConsent: boolean): void
```

If you're using [Data Privacy settings](https://help.adjust.com/en/article/manage-data-collection-and-retention) in your Adjust dashboard, you need to set up the Adjust SDK to work with them. This includes settings such as consent expiry period and user data retention period.

To toggle this feature, call the `trackMeasurementConsent` method with the following argument:

- `consentMeasurement` (`boolean`): Whether consent measurement is enabled (`true`) or not (`false`).

When enabled, the SDK communicates the data privacy settings to Adjust's servers. Adjust's servers then applies your data privacy rules to the user. The Adjust SDK continues to work as expected.

```js
Adjust.trackMeasurementConsent(true);
```

### <a id="coppa-compliance"></a>COPPA compliance

```ts
enableCoppaCompliance(): void
```

If you need your app to be compliant with the Children's Online Privacy Protection Act (COPPA), call the `enableCoppaCompliance` method. This method performs the following actions:

1. Disables third-party sharing **before** the user launches their first `session`.
2. Prevents the SDK from reading device and advertising IDs (for example: `gps_adid` and `android_id`).

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.enableCoppaCompliance();
Adjust.initSdk(adjustConfig);
```

### <a id="play-store-kids-apps-android-only"></a>Play Store Kids Apps (Android only)

```ts
enablePlayStoreKidsCompliance(): void
```

If your app targets users under the age of 13, and the install region **isn't** the USA, you need to mark it as a Kids App. This prevents the SDK from reading device and advertising IDs (for example: `gps_adid` and `android_id`).

To mark your app as a Kids App, call the `enablePlayStoreKidsCompliance` method.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.enablePlayStoreKidsCompliance();

Adjust.initSdk(adjustConfig);
```

### <a id="disable-device-ids-reading"></a>Disable device IDs reading

The SDK provides several methods to restrict reading and tracking of various device identifiers. You can use these methods to comply with privacy regulations.

> **Important:** Contact your Adjust representative to make sure that disabling any of these identifiers doesn't interfere with the features you rely on.

#### <a id="disable-app-set-id-reading"></a>Disable App Set ID reading

```ts
disableAppSetIdReading(): void
```

By default, the Adjust SDK reads the App Set ID using the Google Play Services API if available. You can configure the SDK to disable reading of the App Set ID. To disable App Set ID reading, call the `disableAppSetIdReading` method on your `AdjustConfig` instance.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.disableAppSetIdReading();
Adjust.initSdk(adjustConfig);
```

#### <a id="disable-google-advertising-id-reading"></a>Disable Google Advertising ID reading

```ts
disableGoogleAdIdReading(): void
```

By default, the Adjust SDK reads the Google Advertising ID using the Google Play Services API if available. You can configure the SDK to disable reading of the Google Advertising ID. To disable Google Advertising ID reading, call the `disableGoogleAdIdReading` method on your `AdjustConfig` instance.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.disableGoogleAdIdReading();
Adjust.initSdk(adjustConfig);
```

#### <a id="disable-android-id-reading"></a>Disable Android ID reading

```ts
disableAndroidIdReading(): void
```

By default, the Adjust SDK reads the Android ID when needed. You can configure the SDK to disable reading of the Android ID. To disable Android ID reading, call the `disableAndroidIdReading` method on your `AdjustConfig` instance.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.disableAndroidIdReading();
Adjust.initSdk(adjustConfig);
```

#### <a id="disable-facebook-id-reading"></a>Disable Facebook ID reading

```ts
disableFbIdReading(): void
```

By default, the Adjust SDK reads the Facebook ID if available. You can configure the SDK to disable reading of the Facebook ID. To disable Facebook ID reading, call the `disableFbIdReading` method on your `AdjustConfig` instance.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.disableFbIdReading();
Adjust.initSdk(adjustConfig);
```

#### <a id="disable-fire-advertising-id-reading"></a>Disable Fire Advertising ID reading

```ts
disableFireAdIdReading(): void
```

By default, the Adjust SDK reads the Fire Advertising ID if available. You can configure the SDK to disable reading of the Fire Advertising ID. To disable Fire Advertising ID reading, call the `disableFireAdIdReading` method on your `AdjustConfig` instance.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.disableFireAdIdReading();
Adjust.initSdk(adjustConfig);
```

#### <a id="disable-device-ids-from-plugin-reading"></a>Disable device IDs reading from the plugins

```ts
disableDeviceIdsFromPluginsReading(): void
```

By default, the Adjust SDK reads device IDs using plugins when available. You can configure the SDK to disable reading of device IDs from plugins. To disable device IDs reading from plugins, call the `disableDeviceIdsFromPluginsReading` method on your `AdjustConfig` instance.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.disableDeviceIdsFromPluginsReading();
Adjust.initSdk(adjustConfig);
```

#### <a id="disable-reading-of-idfa"></a>Disable reading of IDFA

```ts
disableIdfaReading(): void
```

You can prevent the Adjust SDK from reading a device's IDFA by calling the `disableIdfaReading` method on your `AdjustConfig` instance. When you call this method, the Adjust SDK is prevented from reading the device's IDFA and sending it to Adjust.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.disableIdfaReading();
Adjust.initSdk(adjustConfig);
```

#### <a id="disable-reading-of-idfv"></a>Disable reading of IDFV

```ts
disableIdfvReading(): void
```

You can prevent the Adjust SDK from reading a device's IDFV by calling the `disableIdfvReading` method on your `AdjustConfig` instance. When you call this method, the Adjust SDK is prevented from reading the device's IDFV and sending it to Adjust.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.disableIdfvReading();
Adjust.initSdk(adjustConfig);
```

#### <a id="disable-reading-of-all-device-ids"></a>Disable reading of all device IDs

```ts
disableDeviceIdsReading(): void
```

You can also configure the SDK to disable reading of all device IDs at once. To disable reading of all device IDs, call the `disableDeviceIdsReading` method on your `AdjustConfig` instance.

This disables reading of all device IDs on both iOS and Android.

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.disableDeviceIdsReading();
Adjust.initSdk(adjustConfig);
```

> **Important:** Contact your Adjust representative to make sure that disabling any of these identifiers doesn't interfere with the features you rely on.

## <a id="page-att"></a>Set up App Tracking Transparency

If you want to record the device's ID for Advertisers (IDFA), you must display a prompt to get your user's authorization. To do this, you need to include Apple's App Tracking Transparency (ATT) framework in your app. The Adjust SDK stores the user's authorization status and sends it to Adjust's servers with each request.

### <a id="authorization-statuses"></a>Authorization statuses

| Status                                              | Code | Description                                                             |
| --------------------------------------------------- | ---- | ----------------------------------------------------------------------- |
| `ATTrackingManagerAuthorizationStatusNotDetermined` | `0`  | The user hasn't responded to the access prompt yet                      |
| `ATTrackingManagerAuthorizationStatusRestricted`    | `1`  | Access to app-related data is blocked at the device level               |
| `ATTrackingManagerAuthorizationStatusDenied`        | `2`  | The user has denied access to app-related data for device measurement   |
| `ATTrackingManagerAuthorizationStatusAuthorized`    | `3`  | The user has approved access to app-related data for device measurement |

> **Note:** You might receive a status code of `-1` if the SDK is unable to retrieve the ATT (App Tracking Transparency) status.

### <a id="att-authorization-wrapper"></a>ATT authorization wrapper

```ts
requestAppTrackingAuthorization(callback: (status: number) => void): void
```

The Adjust SDK contains a wrapper around [Apple's `requestTrackingAuthorizationWithCompletionHandler:` method](https://developer.apple.com/documentation/apptrackingtransparency/attrackingmanager/3547037-requesttrackingauthorizationwith). You can use this wrapper if you don't want to customize the ATT prompt.

The callback method triggers when your user responds to the consent dialog. This method sends the user's consent status code to Adjust's servers. You can define responses to each status code within the callback function.

iOS shows the dialog only while your app is active. If you call this method before that, for example in `alloy.js`, the SDK shows the dialog as soon as your app becomes active.

You must specify text content for the ATT. To do this, add your text to the `NSUserTrackingUsageDescription` key in the `<plist>` section of your `tiapp.xml` file:

```xml
<ios>
   <plist>
      <dict>
         <key>NSUserTrackingUsageDescription</key>
         <string>Your text</string>
      </dict>
   </plist>
</ios>
```

> **Tip:** The Adjust SDK also records the consent status if you use a custom prompt. If you show your prompt before initialization, the SDK sends the status with the install event. If you show it after initialization, the SDK sends the status to Adjust's servers as soon as the user updates it.

```js
Adjust.requestAppTrackingAuthorization(function (status) {
   console.log("Authorization status update!");
   switch (status) {
      case 0:
         // ATTrackingManagerAuthorizationStatusNotDetermined case
         break;
      case 1:
         // ATTrackingManagerAuthorizationStatusRestricted case
         break;
      case 2:
         // ATTrackingManagerAuthorizationStatusDenied case
         break;
      case 3:
         // ATTrackingManagerAuthorizationStatusAuthorized case
         break;
   }
});
```

#### <a id="att-example"></a>Example

This example shows how to log a human-readable description of the user's authorization status when they interact with a prompt.

```js
Adjust.requestAppTrackingAuthorization(function (status) {
   console.log("Authorization status update!");
   switch (status) {
      case 0:
         console.log("The user has not responded to the access prompt yet.");
         break;
      case 1:
         console.log(
            "Access to app-related data is blocked at the device level.",
         );
         break;
      case 2:
         console.log(
            "The user has denied access to app-related data for device measurement.",
         );
         break;
      case 3:
         console.log(
            "The user has approved access to app-related data for device measurement.",
         );
         break;
   }
});
```

### <a id="get-current-authorization-status"></a>Get current authorization status

```ts
getAppTrackingAuthorizationStatus(callback: (status: number) => void): void
```

You can retrieve a user's current authorization status at any time. Call the `getAppTrackingAuthorizationStatus` method to return the authorization status code as a `number`.

```js
Adjust.getAppTrackingAuthorizationStatus(function (status) {
   // check status value
});
```

### <a id="custom-prompt-timing"></a>Custom prompt timing

```ts
setAttConsentWaitingInterval(attConsentWaitingInterval: number): void
```

If your app includes an onboarding process or a tutorial, you may want to delay sending your user's ATT consent status until after the user has completed this process. To do this, you can set the `attConsentWaitingInterval` property to delay the sending of data for **up to 360 seconds** to give the user time to complete the initial onboarding. After the timeout ends or the user sets their consent status, the SDK sends all information it has recorded during the delay to Adjust's servers along with the user's consent status.

> **Note:** If the user closes the app before the timeout ends, or before they select their consent status, the timeout restarts when they reopen the app.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.setAttConsentWaitingInterval(30);

Adjust.initSdk(adjustConfig);
```

### <a id="disable-att-framework"></a>Disable the usage of App Tracking Transparency

```ts
disableAppTrackingTransparencyUsage(): void
```

In case you want to disable Adjust SDK's automatic interaction with `AppTrackingTransparency.framework`, call the `disableAppTrackingTransparencyUsage` method of your `AdjustConfig` instance before SDK initialization.

> **Note:** Even with this setup, the SDK will still allow you to use **requestAppTrackingAuthorization** and **getAppTrackingAuthorizationStatus** methods.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.disableAppTrackingTransparencyUsage();

Adjust.initSdk(adjustConfig);
```

## <a id="page-skad"></a>Set up SKAdNetwork and conversion values

> **Important:** This feature is only available on devices running iOS 14 and above.

StoreKit Ad Network (SKAdNetwork) is Apple's attribution framework for
app install and reinstall attribution. The SKAdNetwork workflow goes like this:

1. Apple gathers attribution information and notifies the relevant ad network.
2. The network sends a postback with this information to Adjust.
3. Adjust displays SKAdNetwork data in [Datascape](https://help.adjust.com/en/suite/article/datascape).

### <a id="disable-skadnetwork-communication"></a>Disable SKAdNetwork communication

```ts
disableSkanAttribution(): void
```

Your config object contains a `boolean` `isSkanAttributionEnabled` property that controls this behavior. You can disable SKAdNetwork communication by calling the `disableSkanAttribution` method.

> **Important:** You must call the `disableSkanAttribution` method _before_ initializing the Adjust SDK.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.disableSkanAttribution();

Adjust.initSdk(adjustConfig);
```

### <a id="update-conversion-values"></a>Update conversion values

```ts
updateSkanConversionValue(conversionValue: number, coarseValue: string, lockWindow: boolean, callback: (error: string) => void): void
```

Conversion values are a mechanism used to measure user behavior in SKAdNetwork. You can map 64 conditions to values from `0` through `63` and send this integer value to SKAdNetwork on user install. This gives you insight into how your users interact with your app in the first few days.

If you manage your conversion values with Adjust, the servers update this value in the SDK. You can also update this value by using the `updateSkanConversionValue` method. It accepts the following arguments:

| Argument          | Data type                                                                                                                            | Description                                                                                                                                                                                                                                                                                                                       |
| ----------------- | ------------------------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `conversionValue` | number                                                                                                                               | Your conversion value. Must be between `0` and `63`.                                                                                                                                                                                                                                                                              |
| `coarseValue`     | string ([`SKAdNetwork.CoarseConversionValue`](https://developer.apple.com/documentation/storekit/skadnetwork/coarseconversionvalue)) | The coarse conversion value. This value is used if your app doesn't have sufficient installs to reach the privacy threshold.<ul><li>`'low'` (for `SKAdNetworkCoarseConversionValueLow`)</li><li>`'medium'` (for `SKAdNetworkCoarseConversionValueMedium`)</li><li>`'high'` (for `SKAdNetworkCoarseConversionValueHigh`)</li></ul> |
| `lockWindow`      | boolean                                                                                                                              | Whether to send the postback before the conversion window ends.<br/>Use `true` to tell the system to send the postback without waiting for the end of the conversion window. Defaults to `false`.                                                                                                                                 |

```js
Adjust.updateSkanConversionValue(6, "low", true, function (error) {
   // error is present in case it happened
});
```

### <a id="listen-for-changes-to-conversion-values"></a>Listen for changes to conversion values

```ts
setSkanUpdatedCallback(skanUpdatedCallback: (skanData: AdjustSkanData) => void): void
```

If you use Adjust to manage conversion values, the Adjust's servers send conversion value updates to the SDK. You can set up a delegate function to listen for these changes using the `setSkanUpdatedCallback` method. Pass your function as an argument.

```js
const adjustConfig = new AdjustConfig(appToken, environment);

adjustConfig.setSkanUpdatedCallback(function (skanData) {
   console.log("Conversion value: " + skanData.conversionValue);
   console.log("Coarse value: " + skanData.coarseValue);
   console.log("Lock window: " + skanData.lockWindow);
   console.log("Error: " + skanData.error);
});

Adjust.initSdk(adjustConfig);
```

### <a id="set-up-direct-install-postbacks"></a>Set up direct install postbacks

> **Note:** Direct install postbacks contain only **SKAdNetwork** and **AdAttributionKit** information. Information such as campaign data isn't included in these postbacks.

You can configure your app to send a copy of winning **SKAdNetwork** and **AdAttributionKit** callbacks to Adjust. This enables you to use both sources of attribution information in your analytics.

To set up direct install postbacks, add the Adjust callback URL to the `<plist>` section of your `tiapp.xml` file. `NSAdvertisingAttributionReportEndpoint` is for SKAdNetwork and `AttributionCopyEndpoint` is for AdAttributionKit:

```xml
<ios>
   <plist>
      <dict>
         <key>NSAdvertisingAttributionReportEndpoint</key>
         <string>https://adjust-skadnetwork.com</string>
         <key>AttributionCopyEndpoint</key>
         <string>https://adjust-skadnetwork.com</string>
      </dict>
   </plist>
</ios>
```

> **See also:** See Apple guides on [SKAdNetwork - Configuring an Advertised App](https://developer.apple.com/documentation/storekit/skadnetwork/configuring_an_advertised_app) and [AdAttributionKit - Configuring an Advertised App](https://developer.apple.com/documentation/adattributionkit/configuring-an-advertised-app) for more information.

## <a id="page-ad-revenue"></a>Record ad revenue information

You can record ad revenue for [supported network partners](https://help.adjust.com/en/article/ad-revenue) using the Adjust SDK.

> **Important:** You need to perform some extra setup steps in your Adjust dashboard to measure ad revenue. Contact your Technical Account Manager or support@adjust.com to get started.

### <a id="instantiate-an-adjustadrevenue-object"></a>Instantiate an AdjustAdRevenue object

```ts
constructor(source: string)
```

To send ad revenue information with the Adjust SDK, you need to instantiate an `AdjustAdRevenue` object. This object contains variables that are sent to Adjust when ad revenue is recorded in your app.

To instantiate an ad revenue object, create a new `AdjustAdRevenue` instance and pass the following parameters:

- `source` (`string`): The source of the ad revenue. See the table below for available sources

| Parameter                 | Source            |
| ------------------------- | ----------------- |
| `"applovin_max_sdk"`      | AppLovin MAX      |
| `"admob_sdk"`             | AdMob             |
| `"ironsource_sdk"`        | ironSource        |
| `"admost_sdk"`            | AdMost            |
| `"unity_sdk"`             | Unity             |
| `"helium_chartboost_sdk"` | Helium Chartboost |
| `"adx_sdk"`               | Ad(X)             |
| `"publisher_sdk"`         | Generic source    |
| `"tradplus_sdk"`          | TradPlus          |
| `"topon_sdk"`             | TopOn             |

```js
var adjustAdRevenue = new AdjustAdRevenue("source");

Adjust.trackAdRevenue(adjustAdRevenue);
```

### <a id="send-ad-revenue"></a>Send ad revenue

```ts
trackAdRevenue(adjustAdRevenue: AdjustAdRevenue): void
```

To send ad revenue to Adjust, call the `trackAdRevenue` method with your ad revenue instance as an argument.

```js
var adjustAdRevenue = new AdjustAdRevenue("source");

Adjust.trackAdRevenue(adjustAdRevenue);
```

### <a id="record-ad-revenue-amount"></a>Record ad revenue amount

```ts
setRevenue(revenue: number, currency: string): void
```

To send the ad revenue amount, call the `setRevenue` method and pass the following arguments:

- `revenue` (`number`): The amount of revenue
- `currency` (`string`): The 3 character [ISO 4217 code](https://www.iban.com/currency-codes) of your reporting currency

> **See also:** Check the [guide to recording purchases in different currencies](https://help.adjust.com/en/article/currency-conversion) for more information.

```js
var adjustAdRevenue = new AdjustAdRevenue("source");

adjustAdRevenue.setRevenue(1.0, "EUR");

Adjust.trackAdRevenue(adjustAdRevenue);
```

### <a id="record-ad-campaign-details"></a>Record ad campaign details

The `AdjustAdRevenue` class contains properties you can use to report on your ad campaigns.

#### <a id="ad-impressions"></a>Ad impressions

```ts
setAdImpressionsCount(adImpressionsCount: number): void
```

To send the number of recorded ad impressions, call the `setAdImpressionsCount` method and pass the following arguments:

- `adImpressionsCount` (`number`): The number of ad impressions.

```js
var adjustAdRevenue = new AdjustAdRevenue("source");

adjustAdRevenue.setAdImpressionsCount(10);

Adjust.trackAdRevenue(adjustAdRevenue);
```

#### <a id="ad-revenue-network"></a>Ad revenue network

```ts
setAdRevenueNetwork(adRevenueNetwork: string): void
```

To send the ad revenue network, call the `setAdRevenueNetwork` method and pass the following arguments:

- `adRevenueNetwork` (`string`): The network name.

```js
var adjustAdRevenue = new AdjustAdRevenue("source");

adjustAdRevenue.setAdRevenueNetwork("network1");

Adjust.trackAdRevenue(adjustAdRevenue);
```

#### <a id="ad-revenue-unit"></a>Ad revenue unit

```ts
setAdRevenueUnit(adRevenueUnit: string): void
```

To send the ad revenue unit, call the `setAdRevenueUnit` method and pass the following arguments:

- `adRevenueUnit` (`string`): The ad unit.

```js
var adjustAdRevenue = new AdjustAdRevenue("source");

adjustAdRevenue.setAdRevenueUnit("unit1");

Adjust.trackAdRevenue(adjustAdRevenue);
```

#### <a id="ad-revenue-placement"></a>Ad revenue placement

```ts
setAdRevenuePlacement(adRevenuePlacement: string): void
```

Record the placement of your ad by passing a `string` value to the `setAdRevenuePlacement` method.

```js
var adjustAdRevenue = new AdjustAdRevenue("source");

adjustAdRevenue.setAdRevenuePlacement("banner");

Adjust.trackAdRevenue(adjustAdRevenue);
```

### <a id="ad-revenue-add-callback-parameters"></a>Add callback parameters

```ts
addCallbackParameter(key: string, value: string): void
```

If you [register a callback URL](https://help.adjust.com/en/article/recommended-placeholders-callbacks) in the Adjust dashboard, the SDK sends a GET request to your callback URL when it records an event.

You can configure callback parameters to your servers. Once you configure parameters on an event, the SDK appends them to your [callback URL](https://help.adjust.com/en/article/raw-data-exports). You can use this information to analyze your users' in-app behavior with your BI system.

Add callback parameters to your event by calling the `addCallbackParameter` method with `string` key-value arguments. You can add multiple parameters by calling this method multiple times.

The Adjust SDK measures the event and sends a request to your URL with the callback parameters. For example, if you register the URL `https://www.mydomain.com/callback`, your callback looks like this:

```http
https://www.mydomain.com/callback?key=value&foo=bar
```

> **Note:** Adjust doesn't store your custom callback parameters. Custom parameters are only appended to your callback URL.

If you are using CSV uploads, make sure to add the parameters to your CSV definition.

Adjust supports many placeholders which you can use to pass information from the SDK to your URL. For example, the `{idfa}` placeholder for iOS and the `{gps_adid}` placeholder for Android. The `{publisher_parameter}` placeholder presents all callback parameters in a single string.

> **See also:** You can read more about using URL callbacks, including a full list of available values, in the [callbacks guide](https://help.adjust.com/en/article/callbacks).

```js
var adjustAdRevenue = new AdjustAdRevenue("source");

adjustAdRevenue.addCallbackParameter("key", "value");

Adjust.trackAdRevenue(adjustAdRevenue);
```

### <a id="ad-revenue-add-partner-parameters"></a>Add partner parameters

```ts
addPartnerParameter(key: string, value: string): void
```

You can send extra information to your network partners by adding [partner parameters](https://help.adjust.com/en/article/data-sharing-ad-network#map-parameters).

Adjust sends partner parameters to [external partners](https://help.adjust.com/en/partner-setup) you have set up. This information is useful for more granular analysis and retargeting purposes. Adjust's servers forward these parameters once you have set them up and enabled them for a partner.

Add partner parameters to your event by calling the `addPartnerParameter` method with `string` key-value arguments. You can add multiple parameters by calling this method multiple times.

```js
var adjustAdRevenue = new AdjustAdRevenue("source");

adjustAdRevenue.addPartnerParameter("key", "value");

Adjust.trackAdRevenue(adjustAdRevenue);
```

### <a id="ad-revenue-example"></a>Example

This example shows how to set up and record an ad revenue object with the following properties:

- AppLovin MAX as the revenue source
- 1 Euro as the revenue amount
- 10 ad impressions
- _`"network1"`_ as the ad revenue network
- _`"unit1"`_ as the ad revenue unit
- _`"banner"`_ as the ad revenue placement
- A callback parameter: `"key1" = "value1"`
- A partner parameter: `"key2" = "value2"`

```js
var adjustAdRevenue = new AdjustAdRevenue("applovin_max_sdk");
adjustAdRevenue.setRevenue(1.0, "EUR");
adjustAdRevenue.setAdImpressionsCount(10);
adjustAdRevenue.setAdRevenueNetwork("network1");
adjustAdRevenue.setAdRevenueUnit("unit1");
adjustAdRevenue.setAdRevenuePlacement("banner");
adjustAdRevenue.addCallbackParameter("key1", "value1");
adjustAdRevenue.addPartnerParameter("key2", "value2");
Adjust.trackAdRevenue(adjustAdRevenue);
```

## <a id="page-subscriptions"></a>Send subscription information

> **Important:** The following steps only set up subscription measurement within the Adjust SDK. To enable the feature, follow the steps at [Set up subscriptions for your app](https://help.adjust.com/en/article/set-up-subscriptions-for-your-app).

You can record App Store and Play Store subscriptions and verify their validity with the Adjust SDK. After the user purchases a subscription, create an `AdjustAppStoreSubscription` or `AdjustPlayStoreSubscription` instance containing the details.

### <a id="instantiate-a-subscription-object"></a>1. Instantiate a subscription object

To get started, you need to create a subscription object containing details of the subscription purchase.

**App Store**

```ts
constructor(price: string, currency: string, transactionId: string)
```

Create an `AdjustAppStoreSubscription` object with the following properties

| Parameter       | Data type | Description                                                                                                                                                                                                                                                                                         |
| --------------- | --------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `price`         | `string`  | The price of the subscription                                                                                                                                                                                                                                                                       |
| `currency`      | `string`  | The currency of the subscription. Formatted as the [`currencyCode`](https://developer.apple.com/documentation/foundation/nslocale/1642836-currencycode?language=objc) of the [`priceLocale`](https://developer.apple.com/documentation/storekit/skproduct/1506145-pricelocale?language=objc) object |
| `transactionId` | `string`  | Your ID for the transaction                                                                                                                                                                                                                                                                         |

```js
var subscription = new AdjustAppStoreSubscription(
   price,
   currency,
   transactionId,
);
Adjust.trackAppStoreSubscription(subscription);
```

**Play Store**

```ts
constructor(price: string, currency: string, sku: string, orderId: string, signature: string, purchaseToken: string)
```

Create an `AdjustPlayStoreSubscription` object with the following properties

| Parameter       | Data type | Description                                                                                                                                                                                                                 |
| --------------- | --------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `price`         | `string`  | The price of the subscription in micro-units. See [Google's documentation](<https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.PricingPhase#getPriceAmountMicros()>) for more information |
| `currency`      | `string`  | The currency of the subscription                                                                                                                                                                                            |
| `sku`           | `string`  | The ID of the product                                                                                                                                                                                                       |
| `orderId`       | `string`  | Your ID for the transaction                                                                                                                                                                                                 |
| `signature`     | `string`  | The signature of the purchase data                                                                                                                                                                                          |
| `purchaseToken` | `string`  | The unique token of the transaction. See [Google's documentation](<https://developer.android.com/reference/com/android/billingclient/api/Purchase#getPurchaseToken()>) for more information                                 |

```js
var subscription = new AdjustPlayStoreSubscription(
   price,
   currency,
   sku,
   orderId,
   signature,
   purchaseToken,
);
```

#### <a id="record-the-purchase-date"></a>Record the purchase date

You can record the date on which the user purchased a subscription. The SDK returns this data for you to report on.

**App Store**

```ts
setTransactionDate(transactionDate: string): void
```

Call the `setTransactionDate` method method on your subscription object to record the timestamp of the subscription.

```js
var subscription = new AdjustAppStoreSubscription(
   price,
   currency,
   transactionId,
);

subscription.setTransactionDate(transactionDate);
Adjust.trackAppStoreSubscription(subscription);
```

**Play Store**

```ts
setPurchaseTime(purchaseTime: string): void
```

Call the `setPurchaseTime` method on your subscription object to record the timestamp of the subscription.

```js
var subscription = new AdjustPlayStoreSubscription(
   price,
   currency,
   sku,
   orderId,
   signature,
   purchaseToken,
);
subscription.setPurchaseTime(purchaseTime);
```

#### <a id="record-the-purchase-region-ios-only"></a>Record the purchase region (iOS only)

```ts
setSalesRegion(salesRegion: string): void
```

You can record the region in which the user purchased a subscription. To do this, call the `setSalesRegion` method on your subscription object and pass the country code as a `string`. This needs to be formatted as the [`countryCode`](https://developer.apple.com/documentation/storekit/storefront/3792000-countrycode) of the [`Storefront`](https://developer.apple.com/documentation/storekit/storefront) object.

```js
var subscription = new AdjustAppStoreSubscription(
   price,
   currency,
   transactionId,
);

subscription.setSalesRegion(salesRegion);
Adjust.trackPlayStoreSubscription(subscription);
```

#### <a id="subscriptions-add-callback-parameters"></a>Add callback parameters

You can add callback parameters to your subscription object. The SDK appends these parameters to your callback URL. To add callback parameters, call the `addCallbackParameter` method on your subscription object. You can add multiple callback parameters by calling this method multiple times.

**App Store**

```ts
addCallbackParameter(key: string, value: string): void
```

```js
var subscription = new AdjustAppStoreSubscription(
   price,
   currency,
   transactionId,
);
subscription.setTransactionDate(transactionDate);
subscription.setSalesRegion(salesRegion);

subscription.addCallbackParameter("key1", "value1");
subscription.addCallbackParameter("key2", "value2");

Adjust.trackAppStoreSubscription(subscription);
```

**Play Store**

```ts
addCallbackParameter(key: string, value: string): void
```

```js
var subscription = new AdjustPlayStoreSubscription(
   price,
   currency,
   sku,
   orderId,
   signature,
   purchaseToken,
);

subscription.addCallbackParameter("key1", "value1");
subscription.addCallbackParameter("key2", "value2");
```

#### <a id="subscriptions-add-partner-parameters"></a>Add partner parameters

You can add partner parameters to your subscription object. The SDK sends these to Adjust's servers when the user purchases a subscription. Adjust's servers forward the information on to your network partner. To add partner parameters, call the `addPartnerParameter` method on your subscription object. You can add multiple partner parameters by calling this method multiple times.

**App Store**

```ts
addPartnerParameter(key: string, value: string): void
```

```js
var subscription = new AdjustAppStoreSubscription(
   price,
   currency,
   transactionId,
);
subscription.setTransactionDate(transactionDate);
subscription.setSalesRegion(salesRegion);

subscription.addPartnerParameter("key1", "value1");
subscription.addPartnerParameter("key2", "value2");

Adjust.trackAppStoreSubscription(subscription);
```

**Play Store**

```ts
addPartnerParameter(key: string, value: string): void
```

```js
var subscription = new AdjustPlayStoreSubscription(
   price,
   currency,
   sku,
   orderId,
   signature,
   purchaseToken,
);

subscription.addPartnerParameter("key1", "value1");
subscription.addPartnerParameter("key2", "value2");
```

### <a id="record-subscription-information"></a>2. Record subscription information

Once you have set up your subscription object, you can record it using the Adjust SDK.

**App Store**

```ts
trackAppStoreSubscription(adjustAppStoreSubscription: AdjustAppStoreSubscription): void
```

Pass your subscription object to the `trackAppStoreSubscription` method method to record the user's subscription purchase.

```js
var subscription = new AdjustAppStoreSubscription(
   price,
   currency,
   transactionId,
);
subscription.setTransactionDate(transactionDate);
subscription.setSalesRegion(salesRegion);

Adjust.trackAppStoreSubscription(subscription);
```

**Play Store**

```ts
trackPlayStoreSubscription(adjustPlayStoreSubscription: AdjustPlayStoreSubscription): void
```

Pass your subscription object to the `trackPlayStoreSubscription` method method to record the user's subscription purchase.

```js
var subscription = new AdjustPlayStoreSubscription(
   price,
   currency,
   sku,
   orderId,
   signature,
   purchaseToken,
);
subscription.setPurchaseTime(purchaseTime);

Adjust.trackPlayStoreSubscription(subscription);
```

## <a id="page-preinstalled"></a>Send preinstalled app activity

```ts
enablePreinstallTracking(): void
```

You can use the Adjust SDK to record activity from apps that came preinstalled on a user's device. This enables you to send information from users who didn't download your app from a campaign.

To enable preinstall measurement, call the `enablePreinstallTracking` method of your config object.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.enablePreinstallTracking();

Adjust.initSdk(adjustConfig);
```

### <a id="default-link-token"></a>Default link token

```ts
setDefaultTracker(defaultTracker: string): void
```

Configuring a default link token enables you to attribute all preinstalls to a predefined Adjust link. Adjust records all information against this token until the attribution source changes. To set this up:

1. [Create a new campaign link in Campaign Lab](https://help.adjust.com/en/article/links).

   ```text
   https://app.adjust.com/{token}
   ```

2. Copy this token and assign it to the [`defaultTracker` property](#set-default-link-token) of your config object.

   ```js
   const adjustConfig = new AdjustConfig(
      "{YourAppToken}",
      AdjustConfig.EnvironmentSandbox,
   );

   adjustConfig.setDefaultTracker("{TrackerToken}");

   Adjust.initSdk(adjustConfig);
   ```

3. Build and run your app. If you have logging enabled, you should see a message in your log

   ```text
   Default tracker: 'abc123'.
   ```

## <a id="page-first-session-delay"></a>First session delay

The First Session Delay feature allows you to delay SDK initialization during the very first SDK session only. While in this delay mode, the Adjust SDK records all activity (such as installs and events) in memory, but does not transmit any data to Adjust servers.

This gives your app an opportunity to gather additional data that may not be available at launch and, if needed, modify the SDK configuration before any data is sent. Once the delay ends, SDK will apply all the settings configured during the delay before tracking an install.

### <a id="when-to-use-first-session-delay"></a>When and Why to Use First Session Delay

Use this feature if you need to:

- Set COPPA compliance for the user.
- Indicate that the user falls under the Play Store’s "Designed for Families" (kids) category.
- Assign an external device ID.

In addition to the features supported by a dedicated first session delay API, you can also perform the following actions during the delay:

- Show [the App Tracking Transparency (ATT) dialog](#page-att) and act on the user’s response.
- Set [third-party sharing settings](#third-party-sharing-for-specific-users).
- Set [DMA consent parameters](#provide-consent-data-to-google-digital-markets-act-compliance).
- Set [consent measurement for specific users](#consent-measurement-for-specific-users).
- Set [global partner or callback parameters](#page-session-parameters).

> **Note:** This feature can effectively replace the ATT waiting interval. If both are used in parallel, the first session delay takes precedence, and the ATT waiting interval will be ignored.

### <a id="enabling-first-session-delay"></a>Enabling First Session Delay

> **Note:** This feature is available starting with Adjust SDK version 5.4.0.

To initialize the SDK in delayed mode, use the following setup:

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);
adjustConfig.enableFirstSessionDelay();

Adjust.initSdk(adjustConfig);
```

After this, the SDK will be initialized in memory and will not process anything until you explicitly call:

```js
Adjust.endFirstSessionDelay();
```

> **Note:** - The delay only occurs during the install session of the SDK (i.e., the first-ever SDK initialization).
> - Unlike [custom prompt timing](#custom-prompt-timing), first session delay does not imply using a timer.
> - The delay will end only when **endFirstSessionDelay** is called. If it is not called during the app’s runtime, any delayed calls will be lost upon app restart. The next SDK initialization will then be treated as a first session again, and the SDK will initialize in delayed mode once more.
> - Once the delay has ended or is no longer applicable (e.g., in subsequent sessions), any attempts to call **enableFirstSessionDelay** or **endFirstSessionDelay** will be ignored.

### <a id="configuration-changing-on-delay"></a>Configuration changing while on delay

#### <a id="set-coppa-compliance"></a>Set COPPA compliance

While the SDK is in first session delay mode, it is possible to change COPPA compliance, as if it were set in the config during `initSdk`.

To enable COPPA compliance:

```js
Adjust.enableCoppaComplianceInDelay();
```

To disable COPPA compliance:

```js
Adjust.disableCoppaComplianceInDelay();
```

#### <a id="set-play-store-kids-compliance"></a>Set Play Store kids compliance

While the SDK is in first session delay mode, it is possible to change Play Store kids compliance, as if it were set in the config during `initSdk`.

To enable Play Store kids compliance:

```js
Adjust.enablePlayStoreKidsComplianceInDelay();
```

To disable Play Store kids compliance:

```js
Adjust.disablePlayStoreKidsComplianceInDelay();
```

#### <a id="set-external-device-id"></a>Set external device ID

While the SDK is in first session delay mode, it is possible to set the external device ID, as if it were configured during `initSdk`.

To set the external device ID:

```js
Adjust.setExternalDeviceIdInDelay("YourExternalDeviceId");
```

> **Note:** Similar to the methods for configuring and ending the first session delay, once the delay has ended or is no longer applicable (e.g., in subsequent sessions), any calls to methods that allow configuration changes during the delay will be ignored.

## <a id="page-remote-trigger"></a>Remote Trigger Callback

The Adjust SDK can listen for remote triggers configured in Adjust and notify your app when a trigger is received. You can use this functionality to react to server-side configured activities and access the trigger metadata within your application.

> **Note:** This feature is available starting with Adjust SDK version 5.6.0.

### <a id="remote-trigger-object"></a>Remote trigger object

The SDK invokes the callback function whenever a configured remote trigger is received.

The callback provides an `AdjustRemoteTrigger` object containing information about the trigger, including:

- `label`: The trigger label configured in Adjust.
- `payloadJson`: Additional payload data associated with the trigger, exposed as a JSON string.

### <a id="configure-remote-trigger-callback"></a>Configure the remote trigger callback

To configure your callback function, call the `setRemoteTriggerCallback` method with your function as an argument.

```ts
setRemoteTriggerCallback(remoteTriggerCallback: (remoteTrigger: AdjustRemoteTrigger) => void): void
```

> **Important:** You must call the `setRemoteTriggerCallback` method **before** initializing the Adjust SDK in your app.

This example shows how to register a remote trigger callback that logs the trigger label and payloadJson.

```js
const adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

adjustConfig.setRemoteTriggerCallback(function (remoteTrigger) {
   console.log("Remote trigger callback called!");
   console.log("Remote trigger label: " + remoteTrigger.label);
   console.log("Remote trigger payload: " + remoteTrigger.payloadJson);
});

Adjust.initSdk(adjustConfig);
```

## <a id="page-store-type"></a>Store information

You can use the Adjust SDK to record information about the store from which an app was installed on a user's device. Adjust supports a predefined list of store types [defined here](https://help.adjust.com/en/article/sdk_store-info).

The SDK supports two methods for providing this store information:

- [Manifest metadata](#manifest-metadata)
- [Configuration object](#configuration-object)

> **Note:** If you provide store information both in the manifest metadata and through the configuration object, the SDK will prioritize the metadata. It will first attempt to read and track the data from the manifest. The configuration object will only be used as a fallback if the metadata is unavailable.

### <a id="manifest-metadata"></a>Manifest metadata

You can define the store information as metadata in the Android manifest of your app. The Adjust SDK reads and tracks this information during its initialization.

To configure this, add the following entries to the `<application>` tag in the `<android>` section of your `tiapp.xml` file:

```xml
<android xmlns:android="http://schemas.android.com/apk/res/android">
   <manifest>
      <application>
         <meta-data android:name="ADJUST_STORE_NAME" android:value="NameOfTheStore" />
         <meta-data android:name="ADJUST_STORE_APP_ID" android:value="AppIdForTheStore" />
      </application>
   </manifest>
</android>
```

### <a id="configuration-object"></a>Configuration object

Alternatively, you can provide store information through the SDK’s configuration object.

To configure this, follow the steps below:

```js
var adjustConfig = new AdjustConfig(
   "{YourAppToken}",
   AdjustConfig.EnvironmentSandbox,
);

var storeInfo = new AdjustStoreInfo("NameOfTheStore");
storeInfo.setStoreAppId("AppIdForTheStore");
adjustConfig.setStoreInfo(storeInfo);

Adjust.initSdk(adjustConfig);
```

## <a id="page-external-user-id"></a>External user ID

An external user ID is a custom value that you can assign to a user. The Adjust SDK stores it on the device and sends it to Adjust with every package until you remove it.

### <a id="set-external-user-id"></a>Set external user ID

```js
setExternalUserId(externalUserId: string): void
```

Call the `setExternalUserId` method to assign an external user ID to the user. The value can't be empty.

```js
Adjust.setExternalUserId("{Your-External-User-Id}");
```

> **Important:** Make sure this ID is **unique for each user**.

### <a id="get-external-user-id"></a>Get external user ID

```js
getExternalUserId(callback: (externalUserId: string) => void): void
```

Call the `getExternalUserId` method to read the stored value. The callback gets `null` if the external user ID was never set or was removed.

```js
Adjust.getExternalUserId(function (externalUserId) {
   // Use externalUserId value.
});
```

### <a id="remove-external-user-id"></a>Remove external user ID

```js
removeExternalUserId(): void
```

Call the `removeExternalUserId` method to remove the stored value, for example when the user logs out.

```js
Adjust.removeExternalUserId();
```

## <a id="license"></a>License

The Adjust SDK is licensed under the MIT License.

Copyright (c) 2012-Present Adjust GmbH, http://www.adjust.com

Permission is hereby granted, free of charge, to any person obtaining a copy of
this software and associated documentation files (the "Software"), to deal in
the Software without restriction, including without limitation the rights to
use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies
of the Software, and to permit persons to whom the Software is furnished to do
so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
