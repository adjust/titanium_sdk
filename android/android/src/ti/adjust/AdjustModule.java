//
//  AdjustModule.java
//  Adjust SDK
//
//  Created by Uglješa Erceg (@ugi) on 18th May 2017.
//  Copyright © 2017-Present Adjust GmbH. All rights reserved.
//

package ti.adjust;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import android.content.Context;
import android.net.Uri;
import org.appcelerator.kroll.KrollDict;
import org.appcelerator.kroll.KrollFunction;
import org.appcelerator.kroll.KrollModule;
import org.appcelerator.kroll.annotations.Kroll;
import org.appcelerator.titanium.TiApplication;
import com.adjust.sdk.*;

import static ti.adjust.AdjustUtil.*;

@Kroll.module(name="Adjust", id="ti.adjust")
public class AdjustModule extends KrollModule implements
        OnAttributionChangedListener,
        OnEventTrackingSucceededListener,
        OnEventTrackingFailedListener,
        OnSessionTrackingSucceededListener,
        OnSessionTrackingFailedListener,
        OnDeferredDeeplinkResponseListener,
        OnRemoteTriggerListener,
        OnThirdPartySharingSettingsChangedListener {
    private KrollFunction attributionCallback;
    private KrollFunction eventTrackingSucceededCallback;
    private KrollFunction eventTrackingFailedCallback;
    private KrollFunction sessionTrackingSucceededCallback;
    private KrollFunction sessionTrackingFailedCallback;
    private KrollFunction deferredDeeplinkCallback;
    private KrollFunction remoteTriggerCallback;
    private KrollFunction thirdPartySharingSettingsChangedCallback;
    private boolean isDeferredDeeplinkOpeningEnabled = true;

    public AdjustModule() {
        super();
    }

    private Context getContext() {
        return TiApplication.getInstance().getApplicationContext();
    }

    private void callback(KrollFunction callback, Object value) {
        if (callback != null) {
            callback.callAsync(getKrollObject(), new Object[] { value });
        }
    }

    // common

    @Kroll.method
    public void initSdk(KrollDict parameters) {
        String appToken = getString(parameters, "appToken");
        String environment = getString(parameters, "environment");
        String logLevel = getString(parameters, "logLevel");
        if (logLevel != null) {
            logLevel = logLevel.toUpperCase();
        }

        final AdjustConfig adjustConfig = new AdjustConfig(
                getContext(),
                appToken,
                environment,
                "SUPPRESS".equals(logLevel));
        if (!adjustConfig.isValid()) {
            return;
        }

        // SDK prefix
        String sdkPrefix = getString(parameters, "sdkPrefix");
        if (sdkPrefix != null) {
            adjustConfig.setSdkPrefix(sdkPrefix);
        }

        // log level
        if (logLevel != null) {
            switch (logLevel) {
                case "VERBOSE":
                    adjustConfig.setLogLevel(LogLevel.VERBOSE);
                    break;
                case "DEBUG":
                    adjustConfig.setLogLevel(LogLevel.DEBUG);
                    break;
                case "WARN":
                    adjustConfig.setLogLevel(LogLevel.WARN);
                    break;
                case "ERROR":
                    adjustConfig.setLogLevel(LogLevel.ERROR);
                    break;
                case "ASSERT":
                    adjustConfig.setLogLevel(LogLevel.ASSERT);
                    break;
                case "SUPPRESS":
                    adjustConfig.setLogLevel(LogLevel.SUPPRESS);
                    break;
                default:
                    adjustConfig.setLogLevel(LogLevel.INFO);
                    break;
            }
        }

        // enable / disable flags
        if (isTrue(parameters, "isCoppaComplianceEnabled")) {
            adjustConfig.enableCoppaCompliance();
        }
        if (isTrue(parameters, "isPlayStoreKidsComplianceEnabled")) {
            adjustConfig.enablePlayStoreKidsCompliance();
        }
        if (isTrue(parameters, "isDeviceIdsReadingOnceEnabled")) {
            adjustConfig.enableDeviceIdsReadingOnce();
        }
        if (isTrue(parameters, "isSendingInBackgroundEnabled")) {
            adjustConfig.enableSendingInBackground();
        }
        if (isTrue(parameters, "isCostDataInAttributionEnabled")) {
            adjustConfig.enableCostDataInAttribution();
        }
        if (isTrue(parameters, "isPreinstallTrackingEnabled")) {
            adjustConfig.enablePreinstallTracking();
        }
        if (isTrue(parameters, "isFirstSessionDelayEnabled")) {
            adjustConfig.enableFirstSessionDelay();
        }
        if (isFalse(parameters, "isAppSetIdReadingEnabled")) {
            adjustConfig.disableAppSetIdReading();
        }
        if (isFalse(parameters, "isDeviceIdsReadingEnabled")) {
            adjustConfig.disableDeviceIdsReading();
        }
        if (isFalse(parameters, "isFbIdReadingEnabled")) {
            adjustConfig.disableFbIdReading();
        }
        if (isFalse(parameters, "isGoogleAdIdReadingEnabled")) {
            adjustConfig.disableGoogleAdIdReading();
        }
        if (isFalse(parameters, "isAndroidIdReadingEnabled")) {
            adjustConfig.disableAndroidIdReading();
        }
        if (isFalse(parameters, "isFireAdIdReadingEnabled")) {
            adjustConfig.disableFireAdIdReading();
        }
        if (isFalse(parameters, "isDeviceIdsFromPluginsReadingEnabled")) {
            adjustConfig.disableDeviceIdsFromPluginsReading();
        }

        // event deduplication IDs max size
        Integer eventDeduplicationIdsMaxSize = getInteger(parameters, "eventDeduplicationIdsMaxSize");
        if (eventDeduplicationIdsMaxSize != null) {
            adjustConfig.setEventDeduplicationIdsMaxSize(eventDeduplicationIdsMaxSize);
        }

        // URL strategy
        Object[] urlStrategyDomains = getArray(parameters, "urlStrategyDomains");
        Boolean useSubdomains = getBoolean(parameters, "useSubdomains");
        Boolean isDataResidency = getBoolean(parameters, "isDataResidency");
        if (urlStrategyDomains != null && useSubdomains != null && isDataResidency != null) {
            List<String> domains = new ArrayList<>();
            for (Object domain : urlStrategyDomains) {
                if (isFieldValid(domain)) {
                    domains.add(domain.toString());
                }
            }
            adjustConfig.setUrlStrategy(domains, useSubdomains, isDataResidency);
        }

        // strings
        String processName = getString(parameters, "processName");
        if (processName != null) {
            adjustConfig.setProcessName(processName);
        }
        String defaultTracker = getString(parameters, "defaultTracker");
        if (defaultTracker != null) {
            adjustConfig.setDefaultTracker(defaultTracker);
        }
        String externalDeviceId = getString(parameters, "externalDeviceId");
        if (externalDeviceId != null) {
            adjustConfig.setExternalDeviceId(externalDeviceId);
        }
        String preinstallFilePath = getString(parameters, "preinstallFilePath");
        if (preinstallFilePath != null) {
            adjustConfig.setPreinstallFilePath(preinstallFilePath);
        }
        String fbAppId = getString(parameters, "fbAppId");
        if (fbAppId != null) {
            adjustConfig.setFbAppId(fbAppId);
        }

        // store info
        Map<String, Object> storeInfo = getMap(parameters, "storeInfo");
        String storeName = getString(storeInfo, "storeName");
        if (storeName != null) {
            AdjustStoreInfo adjustStoreInfo = new AdjustStoreInfo(storeName);
            String storeAppId = getString(storeInfo, "storeAppId");
            if (storeAppId != null) {
                adjustStoreInfo.setStoreAppId(storeAppId);
            }
            adjustConfig.setStoreInfo(adjustStoreInfo);
        }

        // deferred deep link opening
        Boolean deferredDeeplinkOpening = getBoolean(parameters, "isDeferredDeeplinkOpeningEnabled");
        isDeferredDeeplinkOpeningEnabled = deferredDeeplinkOpening == null || deferredDeeplinkOpening;

        // callbacks
        attributionCallback = getFunction(parameters, "attributionCallback");
        if (attributionCallback != null) {
            adjustConfig.setOnAttributionChangedListener(this);
        }
        eventTrackingSucceededCallback = getFunction(parameters, "eventTrackingSucceededCallback");
        if (eventTrackingSucceededCallback != null) {
            adjustConfig.setOnEventTrackingSucceededListener(this);
        }
        eventTrackingFailedCallback = getFunction(parameters, "eventTrackingFailedCallback");
        if (eventTrackingFailedCallback != null) {
            adjustConfig.setOnEventTrackingFailedListener(this);
        }
        sessionTrackingSucceededCallback = getFunction(parameters, "sessionTrackingSucceededCallback");
        if (sessionTrackingSucceededCallback != null) {
            adjustConfig.setOnSessionTrackingSucceededListener(this);
        }
        sessionTrackingFailedCallback = getFunction(parameters, "sessionTrackingFailedCallback");
        if (sessionTrackingFailedCallback != null) {
            adjustConfig.setOnSessionTrackingFailedListener(this);
        }
        deferredDeeplinkCallback = getFunction(parameters, "deferredDeeplinkCallback");
        adjustConfig.setOnDeferredDeeplinkResponseListener(this);
        remoteTriggerCallback = getFunction(parameters, "remoteTriggerCallback");
        if (remoteTriggerCallback != null) {
            adjustConfig.setOnRemoteTriggerListener(this);
        }
        thirdPartySharingSettingsChangedCallback = getFunction(parameters, "thirdPartySharingSettingsChangedCallback");
        if (thirdPartySharingSettingsChangedCallback != null) {
            adjustConfig.setOnThirdPartySharingSettingsChangedListener(this);
        }

        Adjust.initSdk(adjustConfig);
    }

    @Kroll.method
    public void enable() {
        Adjust.enable();
    }

    @Kroll.method
    public void disable() {
        Adjust.disable();
    }

    @Kroll.method
    public void switchToOfflineMode() {
        Adjust.switchToOfflineMode();
    }

    @Kroll.method
    public void switchBackToOnlineMode() {
        Adjust.switchBackToOnlineMode();
    }

    @Kroll.method
    public void trackEvent(KrollDict parameters) {
        AdjustEvent adjustEvent = eventFromDict(parameters);
        if (adjustEvent != null) {
            Adjust.trackEvent(adjustEvent);
        }
    }

    @Kroll.method
    public void trackAdRevenue(KrollDict parameters) {
        String source = getString(parameters, "source");
        if (source == null) {
            return;
        }
        AdjustAdRevenue adjustAdRevenue = new AdjustAdRevenue(source);
        Double revenue = getDouble(parameters, "revenue");
        String currency = getString(parameters, "currency");
        if (revenue != null && currency != null) {
            adjustAdRevenue.setRevenue(revenue, currency);
        }
        Integer adImpressionsCount = getInteger(parameters, "adImpressionsCount");
        if (adImpressionsCount != null) {
            adjustAdRevenue.setAdImpressionsCount(adImpressionsCount);
        }
        String adRevenueNetwork = getString(parameters, "adRevenueNetwork");
        if (adRevenueNetwork != null) {
            adjustAdRevenue.setAdRevenueNetwork(adRevenueNetwork);
        }
        String adRevenueUnit = getString(parameters, "adRevenueUnit");
        if (adRevenueUnit != null) {
            adjustAdRevenue.setAdRevenueUnit(adRevenueUnit);
        }
        String adRevenuePlacement = getString(parameters, "adRevenuePlacement");
        if (adRevenuePlacement != null) {
            adjustAdRevenue.setAdRevenuePlacement(adRevenuePlacement);
        }
        Object[] callbackParameters = getArray(parameters, "callbackParameters");
        if (callbackParameters != null) {
            for (int i = 0; i + 1 < callbackParameters.length; i += 2) {
                adjustAdRevenue.addCallbackParameter(toStringOrNull(callbackParameters[i]), toStringOrNull(callbackParameters[i + 1]));
            }
        }
        Object[] partnerParameters = getArray(parameters, "partnerParameters");
        if (partnerParameters != null) {
            for (int i = 0; i + 1 < partnerParameters.length; i += 2) {
                adjustAdRevenue.addPartnerParameter(toStringOrNull(partnerParameters[i]), toStringOrNull(partnerParameters[i + 1]));
            }
        }
        Adjust.trackAdRevenue(adjustAdRevenue);
    }

    @Kroll.method
    public void trackThirdPartySharing(KrollDict parameters) {
        AdjustThirdPartySharing adjustThirdPartySharing = new AdjustThirdPartySharing(getBoolean(parameters, "isEnabled"));
        Object[] granularOptions = getArray(parameters, "granularOptions");
        if (granularOptions != null) {
            for (int i = 0; i + 2 < granularOptions.length; i += 3) {
                adjustThirdPartySharing.addGranularOption(
                    toStringOrNull(granularOptions[i]),
                    toStringOrNull(granularOptions[i + 1]),
                    toStringOrNull(granularOptions[i + 2]));
            }
        }
        Object[] partnerSharingSettings = getArray(parameters, "partnerSharingSettings");
        if (partnerSharingSettings != null) {
            for (int i = 0; i + 2 < partnerSharingSettings.length; i += 3) {
                adjustThirdPartySharing.addPartnerSharingSetting(
                    toStringOrNull(partnerSharingSettings[i]),
                    toStringOrNull(partnerSharingSettings[i + 1]),
                    Boolean.parseBoolean(String.valueOf(partnerSharingSettings[i + 2])));
            }
        }
        Adjust.trackThirdPartySharing(adjustThirdPartySharing);
    }

    @Kroll.method
    public void trackMeasurementConsent(boolean measurementConsent) {
        Adjust.trackMeasurementConsent(measurementConsent);
    }

    @Kroll.method
    public void gdprForgetMe() {
        Adjust.gdprForgetMe(getContext());
    }

    @Kroll.method
    public void processDeeplink(KrollDict parameters) {
        AdjustDeeplink adjustDeeplink = deeplinkFromDict(parameters);
        if (adjustDeeplink != null) {
            Adjust.processDeeplink(adjustDeeplink, getContext());
        }
    }

    @Kroll.method
    public void processAndResolveDeeplink(KrollDict parameters, final KrollFunction callback) {
        AdjustDeeplink adjustDeeplink = deeplinkFromDict(parameters);
        if (adjustDeeplink == null) {
            callback(callback, null);
            return;
        }
        Adjust.processAndResolveDeeplink(adjustDeeplink, getContext(), new OnDeeplinkResolvedListener() {
            @Override
            public void onDeeplinkResolved(String resolvedLink) {
                callback(callback, resolvedLink);
            }
        });
    }

    @Kroll.method
    public void resolveLinkWithUrl(String url, Object[] resolveUrlSuffixArray, final KrollFunction callback) {
        String[] suffixes = new String[resolveUrlSuffixArray != null ? resolveUrlSuffixArray.length : 0];
        for (int i = 0; i < suffixes.length; i += 1) {
            suffixes[i] = toStringOrNull(resolveUrlSuffixArray[i]);
        }
        AdjustLinkResolution.resolveLink(url, suffixes, new AdjustLinkResolution.AdjustLinkResolutionCallback() {
            @Override
            public void resolvedLinkCallback(Uri resolvedLink) {
                callback(callback, resolvedLink != null ? resolvedLink.toString() : null);
            }
        });
    }

    @Kroll.method
    public void setPushToken(String pushToken) {
        Adjust.setPushToken(pushToken, getContext());
    }

    @Kroll.method
    public void addGlobalCallbackParameter(String key, String value) {
        Adjust.addGlobalCallbackParameter(key, value);
    }

    @Kroll.method
    public void removeGlobalCallbackParameter(String key) {
        Adjust.removeGlobalCallbackParameter(key);
    }

    @Kroll.method
    public void removeGlobalCallbackParameters() {
        Adjust.removeGlobalCallbackParameters();
    }

    @Kroll.method
    public void addGlobalPartnerParameter(String key, String value) {
        Adjust.addGlobalPartnerParameter(key, value);
    }

    @Kroll.method
    public void removeGlobalPartnerParameter(String key) {
        Adjust.removeGlobalPartnerParameter(key);
    }

    @Kroll.method
    public void removeGlobalPartnerParameters() {
        Adjust.removeGlobalPartnerParameters();
    }

    @Kroll.method
    public void endFirstSessionDelay() {
        Adjust.endFirstSessionDelay();
    }

    @Kroll.method
    public void enableCoppaComplianceInDelay() {
        Adjust.enableCoppaComplianceInDelay();
    }

    @Kroll.method
    public void disableCoppaComplianceInDelay() {
        Adjust.disableCoppaComplianceInDelay();
    }

    @Kroll.method
    public void setExternalDeviceIdInDelay(String externalDeviceId) {
        Adjust.setExternalDeviceIdInDelay(externalDeviceId);
    }

    @Kroll.method
    public void setExternalUserId(String externalUserId) {
        Adjust.setExternalUserId(externalUserId, getContext());
    }

    @Kroll.method
    public void getExternalUserId(final KrollFunction callback) {
        Adjust.getExternalUserId(getContext(), new OnExternalUserIdReadListener() {
            @Override
            public void onExternalUserIdRead(String externalUserId) {
                callback(callback, externalUserId);
            }
        });
    }

    @Kroll.method
    public void removeExternalUserId() {
        Adjust.removeExternalUserId(getContext());
    }

    @Kroll.method
    public void isEnabled(final KrollFunction callback) {
        Adjust.isEnabled(getContext(), new OnIsEnabledListener() {
            @Override
            public void onIsEnabledRead(boolean isEnabled) {
                callback(callback, isEnabled);
            }
        });
    }

    @Kroll.method
    public void getAttribution(final KrollFunction callback) {
        Adjust.getAttribution(new OnAttributionReadListener() {
            @Override
            public void onAttributionRead(AdjustAttribution attribution) {
                callback(callback, attribution != null ? attributionToDict(attribution) : new KrollDict());
            }
        });
    }

    @Kroll.method
    public void getAttributionWithTimeout(int timeoutInMilliseconds, final KrollFunction callback) {
        Adjust.getAttributionWithTimeout(getContext(), timeoutInMilliseconds, new OnAttributionReadListener() {
            @Override
            public void onAttributionRead(AdjustAttribution attribution) {
                callback(callback, attribution != null ? attributionToDict(attribution) : null);
            }
        });
    }

    @Kroll.method
    public void getAdid(final KrollFunction callback) {
        Adjust.getAdid(new OnAdidReadListener() {
            @Override
            public void onAdidRead(String adid) {
                callback(callback, adid);
            }
        });
    }

    @Kroll.method
    public void getAdidWithTimeout(int timeoutInMilliseconds, final KrollFunction callback) {
        Adjust.getAdidWithTimeout(getContext(), timeoutInMilliseconds, new OnAdidReadListener() {
            @Override
            public void onAdidRead(String adid) {
                callback(callback, adid);
            }
        });
    }

    @Kroll.method
    public void getLastDeeplink(final KrollFunction callback) {
        Adjust.getLastDeeplink(getContext(), new OnLastDeeplinkReadListener() {
            @Override
            public void onLastDeeplinkRead(Uri deeplink) {
                callback(callback, deeplink != null ? deeplink.toString() : null);
            }
        });
    }

    @Kroll.method
    public void getThirdPartySharingSettingsWithTimeout(int timeoutInMilliseconds, final KrollFunction callback) {
        Adjust.getThirdPartySharingSettingsWithTimeout(getContext(), timeoutInMilliseconds, new OnThirdPartySharingSettingsReadListener() {
            @Override
            public void onThirdPartySharingSettingsRead(AdjustThirdPartySharingResult result) {
                callback(callback, result != null ? result.getThirdPartySharingSettingsJson() : null);
            }
        });
    }

    @Kroll.method
    public void getSdkVersion(final KrollFunction callback) {
        Adjust.getSdkVersion(new OnSdkVersionReadListener() {
            @Override
            public void onSdkVersionRead(String sdkVersion) {
                callback(callback, sdkVersion);
            }
        });
    }

    // ios only

    @Kroll.method
    public void trackAppStoreSubscription(KrollDict parameters) {
    }

    @Kroll.method
    public void verifyAppStorePurchase(KrollDict parameters, KrollFunction callback) {
        callback(callback, new KrollDict());
    }

    @Kroll.method
    public void verifyAndTrackAppStorePurchase(KrollDict parameters, KrollFunction callback) {
        callback(callback, new KrollDict());
    }

    @Kroll.method
    public void requestAppTrackingAuthorization(KrollFunction callback) {
        callback(callback, -1);
    }

    @Kroll.method
    public void getAppTrackingAuthorizationStatus(KrollFunction callback) {
        callback(callback, -1);
    }

    @Kroll.method
    public void updateSkanConversionValue(int conversionValue, String coarseValue, boolean lockWindow, KrollFunction callback) {
        callback(callback, "SKAdNetwork functionality not available on Android platform");
    }

    @Kroll.method
    public void getIdfa(KrollFunction callback) {
        callback(callback, "");
    }

    @Kroll.method
    public void getIdfv(KrollFunction callback) {
        callback(callback, "");
    }

    // android only

    @Kroll.method
    public void trackPlayStoreSubscription(KrollDict parameters) {
        Long price = getLong(parameters, "price");
        String currency = getString(parameters, "currency");
        String sku = getString(parameters, "sku");
        String orderId = getString(parameters, "orderId");
        String signature = getString(parameters, "signature");
        String purchaseToken = getString(parameters, "purchaseToken");
        AdjustPlayStoreSubscription subscription = new AdjustPlayStoreSubscription(
                price != null ? price : -1,
                currency,
                sku,
                orderId,
                signature,
                purchaseToken);
        Long purchaseTime = getLong(parameters, "purchaseTime");
        if (purchaseTime != null) {
            subscription.setPurchaseTime(purchaseTime);
        }
        Object[] callbackParameters = getArray(parameters, "callbackParameters");
        if (callbackParameters != null) {
            for (int i = 0; i + 1 < callbackParameters.length; i += 2) {
                subscription.addCallbackParameter(toStringOrNull(callbackParameters[i]), toStringOrNull(callbackParameters[i + 1]));
            }
        }
        Object[] partnerParameters = getArray(parameters, "partnerParameters");
        if (partnerParameters != null) {
            for (int i = 0; i + 1 < partnerParameters.length; i += 2) {
                subscription.addPartnerParameter(toStringOrNull(partnerParameters[i]), toStringOrNull(partnerParameters[i + 1]));
            }
        }
        Adjust.trackPlayStoreSubscription(subscription);
    }

    @Kroll.method
    public void verifyPlayStorePurchase(KrollDict parameters, final KrollFunction callback) {
        AdjustPlayStorePurchase purchase = new AdjustPlayStorePurchase(
                getString(parameters, "productId"),
                getString(parameters, "purchaseToken"));
        Adjust.verifyPlayStorePurchase(purchase, new OnPurchaseVerificationFinishedListener() {
            @Override
            public void onVerificationFinished(AdjustPurchaseVerificationResult result) {
                callback(callback, verificationResultToDict(result));
            }
        });
    }

    @Kroll.method
    public void verifyAndTrackPlayStorePurchase(KrollDict parameters, final KrollFunction callback) {
        AdjustEvent adjustEvent = eventFromDict(parameters);
        if (adjustEvent == null) {
            callback(callback, new KrollDict());
            return;
        }
        Adjust.verifyAndTrackPlayStorePurchase(adjustEvent, new OnPurchaseVerificationFinishedListener() {
            @Override
            public void onVerificationFinished(AdjustPurchaseVerificationResult result) {
                callback(callback, verificationResultToDict(result));
            }
        });
    }

    @Kroll.method
    public void enablePlayStoreKidsComplianceInDelay() {
        Adjust.enablePlayStoreKidsComplianceInDelay();
    }

    @Kroll.method
    public void disablePlayStoreKidsComplianceInDelay() {
        Adjust.disablePlayStoreKidsComplianceInDelay();
    }

    @Kroll.method
    public void getGoogleAdId(final KrollFunction callback) {
        Adjust.getGoogleAdId(getContext(), new OnGoogleAdIdReadListener() {
            @Override
            public void onGoogleAdIdRead(String googleAdId) {
                callback(callback, googleAdId);
            }
        });
    }

    @Kroll.method
    public void getAmazonAdId(final KrollFunction callback) {
        Adjust.getAmazonAdId(getContext(), new OnAmazonAdIdReadListener() {
            @Override
            public void onAmazonAdIdRead(String amazonAdId) {
                callback(callback, amazonAdId);
            }
        });
    }

    // testing only

    @Kroll.method
    public void onResume() {
        Adjust.onResume();
    }

    @Kroll.method
    public void onPause() {
        Adjust.onPause();
    }

    @Kroll.method
    public void setTestOptions(KrollDict parameters) {
        AdjustTestOptions testOptions = new AdjustTestOptions();
        if (isTrue(parameters, "deleteState")) {
            testOptions.context = getContext();
        }
        String testUrlOverwrite = getString(parameters, "testUrlOverwrite");
        if (testUrlOverwrite != null) {
            testOptions.baseUrl = testUrlOverwrite;
            testOptions.gdprUrl = testUrlOverwrite;
            testOptions.subscriptionUrl = testUrlOverwrite;
            testOptions.purchaseVerificationUrl = testUrlOverwrite;
        }
        String extraPath = getString(parameters, "extraPath");
        if (extraPath != null) {
            testOptions.basePath = extraPath;
            testOptions.gdprPath = extraPath;
            testOptions.subscriptionPath = extraPath;
            testOptions.purchaseVerificationPath = extraPath;
        }
        Long timerInterval = getLong(parameters, "timerIntervalInMilliseconds");
        if (timerInterval != null) {
            testOptions.timerIntervalInMilliseconds = timerInterval;
        }
        Long timerStart = getLong(parameters, "timerStartInMilliseconds");
        if (timerStart != null) {
            testOptions.timerStartInMilliseconds = timerStart;
        }
        Long sessionInterval = getLong(parameters, "sessionIntervalInMilliseconds");
        if (sessionInterval != null) {
            testOptions.sessionIntervalInMilliseconds = sessionInterval;
        }
        Long subsessionInterval = getLong(parameters, "subsessionIntervalInMilliseconds");
        if (subsessionInterval != null) {
            testOptions.subsessionIntervalInMilliseconds = subsessionInterval;
        }
        Boolean teardown = getBoolean(parameters, "teardown");
        if (teardown != null) {
            testOptions.teardown = teardown;
        }
        Boolean noBackoffWait = getBoolean(parameters, "noBackoffWait");
        if (noBackoffWait != null) {
            testOptions.noBackoffWait = noBackoffWait;
        }
        Boolean ignoreSystemLifecycleBootstrap = getBoolean(parameters, "ignoreSystemLifecycleBootstrap");
        if (ignoreSystemLifecycleBootstrap != null) {
            testOptions.ignoreSystemLifecycleBootstrap = ignoreSystemLifecycleBootstrap;
        }
        Adjust.setTestOptions(testOptions);
    }

    @Kroll.method
    public void teardown() {
        attributionCallback = null;
        eventTrackingSucceededCallback = null;
        eventTrackingFailedCallback = null;
        sessionTrackingSucceededCallback = null;
        sessionTrackingFailedCallback = null;
        deferredDeeplinkCallback = null;
        remoteTriggerCallback = null;
        thirdPartySharingSettingsChangedCallback = null;
        isDeferredDeeplinkOpeningEnabled = true;
    }

    // native callbacks

    @Override
    public void onAttributionChanged(AdjustAttribution attribution) {
        if (attribution != null) {
            callback(attributionCallback, attributionToDict(attribution));
        }
    }

    @Override
    public void onEventTrackingSucceeded(AdjustEventSuccess eventSuccess) {
        if (eventSuccess != null) {
            callback(eventTrackingSucceededCallback, eventSuccessToDict(eventSuccess));
        }
    }

    @Override
    public void onEventTrackingFailed(AdjustEventFailure eventFailure) {
        if (eventFailure != null) {
            callback(eventTrackingFailedCallback, eventFailureToDict(eventFailure));
        }
    }

    @Override
    public void onSessionTrackingSucceeded(AdjustSessionSuccess sessionSuccess) {
        if (sessionSuccess != null) {
            callback(sessionTrackingSucceededCallback, sessionSuccessToDict(sessionSuccess));
        }
    }

    @Override
    public void onSessionTrackingFailed(AdjustSessionFailure sessionFailure) {
        if (sessionFailure != null) {
            callback(sessionTrackingFailedCallback, sessionFailureToDict(sessionFailure));
        }
    }

    @Override
    public boolean launchReceivedDeeplink(Uri deeplink) {
        if (deeplink != null) {
            callback(deferredDeeplinkCallback, deeplink.toString());
        }
        return isDeferredDeeplinkOpeningEnabled;
    }

    @Override
    public void onRemoteTrigger(AdjustRemoteTrigger remoteTrigger) {
        callback(remoteTriggerCallback, remoteTriggerToDict(remoteTrigger));
    }

    @Override
    public void onThirdPartySharingSettingsChanged(AdjustThirdPartySharingResult result) {
        callback(thirdPartySharingSettingsChangedCallback, thirdPartySharingResultToDict(result));
    }

    // helpers

    private AdjustEvent eventFromDict(Map<String, Object> parameters) {
        String eventToken = getString(parameters, "eventToken");
        if (eventToken == null) {
            return null;
        }
        AdjustEvent adjustEvent = new AdjustEvent(eventToken);
        Double revenue = getDouble(parameters, "revenue");
        String currency = getString(parameters, "currency");
        if (revenue != null && currency != null) {
            adjustEvent.setRevenue(revenue, currency);
        }
        String transactionId = getString(parameters, "transactionId");
        if (transactionId != null) {
            adjustEvent.setOrderId(transactionId);
        }
        String deduplicationId = getString(parameters, "deduplicationId");
        if (deduplicationId != null) {
            adjustEvent.setDeduplicationId(deduplicationId);
        }
        String callbackId = getString(parameters, "callbackId");
        if (callbackId != null) {
            adjustEvent.setCallbackId(callbackId);
        }
        String productId = getString(parameters, "productId");
        if (productId != null) {
            adjustEvent.setProductId(productId);
        }
        String purchaseToken = getString(parameters, "purchaseToken");
        if (purchaseToken != null) {
            adjustEvent.setPurchaseToken(purchaseToken);
        }
        Object[] callbackParameters = getArray(parameters, "callbackParameters");
        if (callbackParameters != null) {
            for (int i = 0; i + 1 < callbackParameters.length; i += 2) {
                adjustEvent.addCallbackParameter(toStringOrNull(callbackParameters[i]), toStringOrNull(callbackParameters[i + 1]));
            }
        }
        Object[] partnerParameters = getArray(parameters, "partnerParameters");
        if (partnerParameters != null) {
            for (int i = 0; i + 1 < partnerParameters.length; i += 2) {
                adjustEvent.addPartnerParameter(toStringOrNull(partnerParameters[i]), toStringOrNull(partnerParameters[i + 1]));
            }
        }
        return adjustEvent;
    }

    private AdjustDeeplink deeplinkFromDict(Map<String, Object> parameters) {
        String deeplink = getString(parameters, "deeplink");
        if (deeplink == null) {
            return null;
        }
        AdjustDeeplink adjustDeeplink = new AdjustDeeplink(Uri.parse(deeplink));
        String referrer = getString(parameters, "referrer");
        if (referrer != null) {
            adjustDeeplink.setReferrer(Uri.parse(referrer));
        }
        return adjustDeeplink;
    }
}
