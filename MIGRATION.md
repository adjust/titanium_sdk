# Migrate to the Adjust SDK v5 for Titanium

This guide shows how to update your app from the Adjust Titanium SDK v4 (4.28.0 and earlier) to the SDK v5. The [README](README.md) describes the integration and all features of the SDK v5.

## Table of contents

* [Before you begin](#before-you-begin)
* [Update the modules](#update-the-modules)
* [Update the JavaScript files](#update-the-javascript-files)
* [Change the platform setup](#platform-setup)
   * [Session tracking on Android](#session-tracking-on-android)
   * [Google Play Services](#google-play-services)
   * [Google advertising ID permission](#ad-id-permission)
   * [Install referrer](#install-referrer)
   * [iOS frameworks](#ios-frameworks)
* [Update the initialization method](#init-method)
* [Changed APIs](#changed-apis)
   * [Disable and enable the SDK](#disable-enable-sdk)
   * [Offline mode](#offline-mode)
   * [Global callback and partner parameters](#global-parameters)
   * [Session and event callbacks](#session-event-callbacks)
   * [Attribution](#attribution)
   * [Event deduplication](#event-deduplication)
   * [App Store subscriptions](#app-store-subscriptions)
   * [Ad revenue](#ad-revenue)
   * [Deep links](#deep-links)
   * [Launch deferred deep links](#launch-deferred-deep-links)
   * [Third-party sharing](#third-party-sharing)
   * [Send information in background](#send-in-background)
   * [Data residency and URL strategy](#url-strategy)
   * [Disable IDFA reading](#disable-idfa)
   * [Disable SKAdNetwork communication](#disable-skan)
   * [App Tracking Transparency authorization wrapper](#att-wrapper)
* [Removed APIs](#removed-apis)
* [Unchanged APIs](#unchanged-apis)

## <a id="before-you-begin"></a>Before you begin

1. The SDK v5 needs Titanium SDK `14.0.1.GA` or later. Update the `<sdk-version>` in your `tiapp.xml` file first.
1. The SDK v5 supports [SDK signature verification](https://help.adjust.com/en/article/sdk-signature) natively. If you call `setAppSecret` on your `AdjustConfig` instance, remove that call.

## <a id="update-the-modules"></a>Update the modules

1. Remove the v4 `ti.adjust` modules. Delete the `modules/android/ti.adjust` and `modules/iphone/ti.adjust` folders of your app. If you installed the modules into Titanium instead, remove the 4.x versions from the `modules` folder of your Titanium installation (`~/Library/Application Support/Titanium/modules` on macOS).
1. Add the v5 modules as described in [Add the SDK to your project](README.md#add-the-sdk-to-your-project).
1. If the `ti.adjust` entries in the `<modules>` section of your `tiapp.xml` file have a `version` attribute, change it to the new version.

The v4 modules contained the native Adjust SDKs. The v5 modules don't. When you build your app, Titanium gets:

- on Android, the native Adjust SDK from Maven
- on iOS, the native Adjust SDK as a Swift package from GitHub (`https://github.com/adjust/ios_sdk`)

Your build machine needs access to both. On Android, you add the Google Play Services Advertising ID library and the Google Play Install Referrer library yourself (see [Google Play Services](#google-play-services) and [Install referrer](#install-referrer)).

## <a id="update-the-javascript-files"></a>Update the JavaScript files

1. Delete the v4 files `adjust_config.js`, `adjust_event.js`, `adjust_app_store_subscription.js` and `adjust_play_store_subscription.js` from your app.
1. Add the v5 files as described in [Add the SDK to your project](README.md#add-the-sdk-to-your-project).

In v4, your app called the `ti.adjust` module directly. In v5, your app uses the `adjust` JavaScript class, which wraps the module:

```diff
-var Adjust = require("ti.adjust");
+var Adjust = require("adjust");
```

## <a id="platform-setup"></a>Change the platform setup

### <a id="session-tracking-on-android"></a>Session tracking on Android

In v4, your app had to call `Adjust.onResume()` when it came to the foreground and `Adjust.onPause()` when it went to the background, for example with the help of the `bencoding.android.tools` module.

In v5, the SDK tracks this by itself. Remove these calls and the listeners around them. The SDK v5 ignores them.

### <a id="google-play-services"></a>Google Play Services

In v4, you added the `ti.playservices` module to let the SDK read the Google advertising ID.

In v5, you add the Google Play Services Advertising ID library to the Gradle dependencies of your app instead, as described in [Add Google Play Services](README.md#add-google-play-services). If your app uses `ti.playservices` only for Adjust, remove it from your `tiapp.xml` file.

### <a id="ad-id-permission"></a>Google advertising ID permission

In v4, you added the `com.google.android.gms.permission.AD_ID` permission yourself.

In v5, the native SDK adds it. Remove your line. If you don't want the permission in your app, see [Add permissions](README.md#add-permissions).

### <a id="install-referrer"></a>Install referrer

In v4, the module contained the Google Play Install Referrer library. In v5, you add it to the Gradle dependencies of your app, as described in [Set up install referrer](README.md#set-up-install-referrer).

The v4 module also added the `AdjustReferrerReceiver` broadcast receiver for the `INSTALL_REFERRER` intent. Google has deprecated this intent. The SDK v5 reads the install referrer with the [Google Play Referrer API](https://developer.android.com/google/play/installreferrer) only and has no receiver. If your app sends the referrer to Adjust from its own receiver, remove that code. `Adjust.setReferrer` doesn't exist in v5.

### <a id="ios-frameworks"></a>iOS frameworks

In v4, the module linked `AdjustSdk.framework`, `iAd.framework` and `CoreTelephony.framework` and set the framework search paths of your Xcode project.

In v5, the native SDK comes as a Swift package and the module links the frameworks it needs (see [Add iOS frameworks](README.md#add-ios-frameworks)). If you edited the `module.xcconfig` file of the v4 module, for example to remove `iAd.framework`, you don't need to do that anymore.

## <a id="init-method"></a>Update the initialization method

In v4, you started the SDK with `Adjust.start`. In v5, this is `Adjust.initSdk`.

```diff
-Adjust.start(adjustConfig);
+Adjust.initSdk(adjustConfig);
```

## <a id="changed-apis"></a>Changed APIs

### <a id="disable-enable-sdk"></a>Disable and enable the SDK

In v4, you called `Adjust.setEnabled` with `false` or `true`. In v5, there is one method for each.

```diff
-Adjust.setEnabled(false);
-Adjust.setEnabled(true);
+Adjust.disable();
+Adjust.enable();
```

### <a id="offline-mode"></a>Offline mode

In v4, you called `Adjust.setOfflineMode` with `true` or `false`. In v5, there is one method for each.

```diff
-Adjust.setOfflineMode(true);
-Adjust.setOfflineMode(false);
+Adjust.switchToOfflineMode();
+Adjust.switchBackToOnlineMode();
```

### <a id="global-parameters"></a>Global callback and partner parameters

In v4, these were session parameters. In v5, they are global parameters.

| v4                                      | v5                                      |
| --------------------------------------- | --------------------------------------- |
| `Adjust.addSessionCallbackParameter`    | `Adjust.addGlobalCallbackParameter`     |
| `Adjust.removeSessionCallbackParameter` | `Adjust.removeGlobalCallbackParameter`  |
| `Adjust.resetSessionCallbackParameters` | `Adjust.removeGlobalCallbackParameters` |
| `Adjust.addSessionPartnerParameter`     | `Adjust.addGlobalPartnerParameter`      |
| `Adjust.removeSessionPartnerParameter`  | `Adjust.removeGlobalPartnerParameter`   |
| `Adjust.resetSessionPartnerParameters`  | `Adjust.removeGlobalPartnerParameters`  |

### <a id="session-event-callbacks"></a>Session and event callbacks

The callback setters of `AdjustConfig` have new names. The callbacks get the same properties as in v4.

| v4                                  | v5                                    |
| ----------------------------------- | ------------------------------------- |
| `setSessionTrackingSuccessCallback` | `setSessionTrackingSucceededCallback` |
| `setSessionTrackingFailureCallback` | `setSessionTrackingFailedCallback`    |
| `setEventTrackingSuccessCallback`   | `setEventTrackingSucceededCallback`   |
| `setEventTrackingFailureCallback`   | `setEventTrackingFailedCallback`      |

### <a id="attribution"></a>Attribution

The attribution object doesn't have the `adid` property anymore. Get the Adjust device identifier with `Adjust.getAdid` instead.

```diff
 adjustConfig.setAttributionCallback(function (attribution) {
-   console.log(attribution.adid);
+   Adjust.getAdid(function (adid) {
+      console.log(adid);
+   });
 });
```

The attribution object has new properties, such as `costType`, `costAmount` and `costCurrency`. See [AdjustAttribution class properties](README.md#adjustattribution-class-properties).

### <a id="event-deduplication"></a>Event deduplication

In v4, the SDK used the transaction ID of an event to find duplicate revenue events. In v5, there is a separate deduplication ID.

```diff
-adjustEvent.setTransactionId("{YourTransactionId}");
+adjustEvent.setDeduplicationId("{YourDeduplicationId}");
```

The SDK keeps the last 10 deduplication IDs. To change this number, call `setEventDeduplicationIdsMaxSize` on your `AdjustConfig` instance:

```js
adjustConfig.setEventDeduplicationIdsMaxSize(20);
```

### <a id="app-store-subscriptions"></a>App Store subscriptions

In v5, `AdjustAppStoreSubscription` doesn't take the `receipt` argument anymore.

```diff
-var subscription = new AdjustAppStoreSubscription(price, currency, transactionId, receipt);
+var subscription = new AdjustAppStoreSubscription(price, currency, transactionId);
```

### <a id="ad-revenue"></a>Ad revenue

In v4, you called `Adjust.trackAdRevenue` with a source and a JSON payload. In v5, you create an `AdjustAdRevenue` object and pass it to `Adjust.trackAdRevenue`.

```diff
-Adjust.trackAdRevenue("{AdRevenueSource}", "{Payload}");
+var AdjustAdRevenue = require("adjust_ad_revenue");
+var adRevenue = new AdjustAdRevenue("applovin_max_sdk");
+adRevenue.setRevenue(1.0, "EUR");
+Adjust.trackAdRevenue(adRevenue);
```

See [Send ad revenue](README.md#send-ad-revenue) for all sources and properties.

### <a id="deep-links"></a>Deep links

In v4, you passed the URL of a deep link to `Adjust.appWillOpenUrl`. In v5, you create an `AdjustDeeplink` object and pass it to `Adjust.processDeeplink`.

```diff
-Adjust.appWillOpenUrl(url);
+var AdjustDeeplink = require("adjust_deeplink");
+Adjust.processDeeplink(new AdjustDeeplink(url));
```

The v4 README read the URL with `Ti.App.getArguments()` on the `resumed` event, which Titanium deprecated in version 10, and with `Ti.Android.currentActivity`. See [Read deep links in your app](README.md#read-deep-links) for code which handles links on both platforms, both when a link starts your app and when your app is already running.

### <a id="launch-deferred-deep-links"></a>Launch deferred deep links

In v4, you called `setShouldLaunchDeeplink(false)` on your `AdjustConfig` instance to stop the SDK from opening deferred deep links. In v5, you call `disableDeferredDeeplinkOpening`. The SDK still opens them by default.

```diff
-adjustConfig.setShouldLaunchDeeplink(false);
+adjustConfig.disableDeferredDeeplinkOpening();
```

### <a id="third-party-sharing"></a>Third-party sharing

In v4, you called `Adjust.disableThirdPartySharing`. In v5, you send an `AdjustThirdPartySharing` object, which can also enable sharing and carry partner settings. See [Third-party sharing for specific users](README.md#third-party-sharing-for-specific-users).

```diff
-Adjust.disableThirdPartySharing();
+var AdjustThirdPartySharing = require("adjust_third_party_sharing");
+Adjust.trackThirdPartySharing(new AdjustThirdPartySharing(false));
```

### <a id="send-in-background"></a>Send information in background

```diff
-adjustConfig.setSendInBackground(true);
+adjustConfig.enableSendingInBackground();
```

### <a id="url-strategy"></a>Data residency and URL strategy

In v4, you passed a constant to `setUrlStrategy`. In v5, you pass the domains, whether the SDK adds Adjust subdomains to them, and whether they are for data residency.

```diff
-adjustConfig.setUrlStrategy(AdjustConfig.UrlStrategyChina);
+adjustConfig.setUrlStrategy(["adjust.world", "adjust.com"], true, false);
```

| v4                              | v5                                                             |
| ------------------------------- | -------------------------------------------------------------- |
| `AdjustConfig.UrlStrategyChina` | `setUrlStrategy(["adjust.world", "adjust.com"], true, false)`  |
| `AdjustConfig.UrlStrategyIndia` | `setUrlStrategy(["adjust.net.in", "adjust.com"], true, false)` |

For data residency, see [Data residency](README.md#data-residency).

### <a id="disable-idfa"></a>Disable IDFA reading

```diff
-adjustConfig.setAllowIdfaReading(false);
+adjustConfig.disableIdfaReading();
```

### <a id="disable-skan"></a>Disable SKAdNetwork communication

```diff
-adjustConfig.deactivateSKAdNetworkHandling();
+adjustConfig.disableSkanAttribution();
```

### <a id="att-wrapper"></a>App Tracking Transparency authorization wrapper

The method has a new name. The callback gets the same status values as in v4.

```diff
-Adjust.requestTrackingAuthorizationWithCompletionHandler(function (status) {
+Adjust.requestAppTrackingAuthorization(function (status) {
    // handle the status
 });
```

## <a id="removed-apis"></a>Removed APIs

The SDK v5 doesn't have these APIs anymore. Remove your calls to them.

| v4                                            | Note                                                                          |
| --------------------------------------------- | ----------------------------------------------------------------------------- |
| `Adjust.onResume`, `Adjust.onPause`           | The SDK tracks sessions by itself (see [above](#session-tracking-on-android)) |
| `Adjust.setReferrer`                          | Google deprecated the `INSTALL_REFERRER` intent                               |
| `Adjust.sendFirstPackages`                    | Removed together with the start delay                                         |
| `AdjustConfig.setDelayStart`                  |                                                                               |
| `AdjustConfig.setEventBufferingEnabled`       |                                                                               |
| `AdjustConfig.setUserAgent`                   |                                                                               |
| `AdjustConfig.setDeviceKnown`                 |                                                                               |
| `AdjustConfig.setReadMobileEquipmentIdentity` |                                                                               |
| `AdjustConfig.setAllowiAdInfoReading`         | Apple ended iAd attribution. The SDK v5 uses AdServices                       |
| `AdjustConfig.setAppSecret`                   | The SDK v5 supports SDK signature verification natively                       |

## <a id="unchanged-apis"></a>Unchanged APIs

These APIs work as in v4:

- `AdjustConfig`: the constructor, `setLogLevel` and the log level constants, `setDefaultTracker`, `setExternalDeviceId`, `setProcessName`, `setAttributionCallback`, `setDeferredDeeplinkCallback`
- `AdjustEvent`: the constructor, `setRevenue`, `addCallbackParameter`, `addPartnerParameter`, `setCallbackId`
- `AdjustPlayStoreSubscription` and the methods of `AdjustAppStoreSubscription`
- `Adjust`: `trackEvent`, `trackAppStoreSubscription`, `trackPlayStoreSubscription`, `gdprForgetMe`, `setPushToken`, `isEnabled`, `getAttribution`, `getAdid`, `getIdfa`, `getGoogleAdId`, `getAmazonAdId`, `getSdkVersion`

The SDK v5 has many new features, such as purchase verification, measurement consent, COPPA compliance and short link resolution. See the [README](README.md) for all of them.
