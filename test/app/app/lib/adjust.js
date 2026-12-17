//
//  adjust.js
//  Adjust SDK
//
//  Created by Uglješa Erceg (@ugi) on 18th May 2017.
//  Copyright © 2017-Present Adjust GmbH. All rights reserved.
//

var AdjustNative = require('ti.adjust');

// Titanium hands JavaScript objects to the native module by their properties,
// so pass plain copies without the prototype methods of the Adjust classes.
function toNative(object) {
    if (object === null || object === undefined || typeof object !== 'object' || Array.isArray(object)) {
        return object;
    }
    var result = {};
    Object.keys(object).forEach(function(key) {
        var value = object[key];
        if (value !== null && value !== undefined) {
            result[key] = toNative(value);
        }
    });
    return result;
}

function isEmptyAttribution(attribution) {
    if (!attribution || typeof attribution !== 'object') {
        return true;
    }
    for (var key in attribution) {
        if (attribution.hasOwnProperty(key)) {
            var value = attribution[key];
            if (value !== null && value !== undefined && value !== '') {
                return false;
            }
        }
    }
    return true;
}

function emptyToNull(value) {
    return value === null || value === undefined || value === '' ? null : value;
}

var Adjust = {
    // common

    initSdk: function(adjustConfig) {
        if (!adjustConfig) {
            return;
        }
        adjustConfig.sdkPrefix = this.getSdkPrefix();
        AdjustNative.initSdk(toNative(adjustConfig));
    },

    enable: function() {
        AdjustNative.enable();
    },

    disable: function() {
        AdjustNative.disable();
    },

    switchToOfflineMode: function() {
        AdjustNative.switchToOfflineMode();
    },

    switchBackToOnlineMode: function() {
        AdjustNative.switchBackToOnlineMode();
    },

    trackEvent: function(adjustEvent) {
        AdjustNative.trackEvent(toNative(adjustEvent));
    },

    trackAdRevenue: function(adjustAdRevenue) {
        AdjustNative.trackAdRevenue(toNative(adjustAdRevenue));
    },

    trackThirdPartySharing: function(adjustThirdPartySharing) {
        AdjustNative.trackThirdPartySharing(toNative(adjustThirdPartySharing));
    },

    trackMeasurementConsent: function(measurementConsent) {
        if (typeof measurementConsent !== 'boolean') {
            console.log("[Adjust] Measurement consent is not of type boolean");
            return;
        }
        AdjustNative.trackMeasurementConsent(measurementConsent);
    },

    gdprForgetMe: function() {
        AdjustNative.gdprForgetMe();
    },

    processDeeplink: function(adjustDeeplink) {
        AdjustNative.processDeeplink(toNative(adjustDeeplink));
    },

    processAndResolveDeeplink: function(adjustDeeplink, callback) {
        AdjustNative.processAndResolveDeeplink(toNative(adjustDeeplink), function(resolvedLink) {
            if (callback) {
                callback(resolvedLink);
            }
        });
    },

    resolveLinkWithUrl: function(url, resolveUrlSuffixArray, callback) {
        if (typeof url !== 'string') {
            console.log("[Adjust] URL is not of type string");
            if (callback) {
                callback(null);
            }
            return;
        }
        AdjustNative.resolveLinkWithUrl(url, resolveUrlSuffixArray || [], function(resolvedLink) {
            if (callback) {
                callback(resolvedLink);
            }
        });
    },

    setPushToken: function(token) {
        if (typeof token !== 'string') {
            console.log("[Adjust] Push token is not of type string");
            return;
        }
        AdjustNative.setPushToken(token);
    },

    addGlobalCallbackParameter: function(key, value) {
        if (typeof key !== 'string' || typeof value !== 'string') {
            console.log("[Adjust] Global callback parameter key or value is not of type string");
            return;
        }
        AdjustNative.addGlobalCallbackParameter(key, value);
    },

    removeGlobalCallbackParameter: function(key) {
        if (typeof key !== 'string') {
            console.log("[Adjust] Global callback parameter key is not of type string");
            return;
        }
        AdjustNative.removeGlobalCallbackParameter(key);
    },

    removeGlobalCallbackParameters: function() {
        AdjustNative.removeGlobalCallbackParameters();
    },

    addGlobalPartnerParameter: function(key, value) {
        if (typeof key !== 'string' || typeof value !== 'string') {
            console.log("[Adjust] Global partner parameter key or value is not of type string");
            return;
        }
        AdjustNative.addGlobalPartnerParameter(key, value);
    },

    removeGlobalPartnerParameter: function(key) {
        if (typeof key !== 'string') {
            console.log("[Adjust] Global partner parameter key is not of type string");
            return;
        }
        AdjustNative.removeGlobalPartnerParameter(key);
    },

    removeGlobalPartnerParameters: function() {
        AdjustNative.removeGlobalPartnerParameters();
    },

    endFirstSessionDelay: function() {
        AdjustNative.endFirstSessionDelay();
    },

    enableCoppaComplianceInDelay: function() {
        AdjustNative.enableCoppaComplianceInDelay();
    },

    disableCoppaComplianceInDelay: function() {
        AdjustNative.disableCoppaComplianceInDelay();
    },

    setExternalDeviceIdInDelay: function(externalDeviceId) {
        if (typeof externalDeviceId !== 'string') {
            console.log("[Adjust] External device ID is not of type string");
            return;
        }
        AdjustNative.setExternalDeviceIdInDelay(externalDeviceId);
    },

    setExternalUserId: function(externalUserId) {
        if (typeof externalUserId !== 'string') {
            console.log("[Adjust] External user ID is not of type string");
            return;
        }
        AdjustNative.setExternalUserId(externalUserId);
    },

    getExternalUserId: function(callback) {
        AdjustNative.getExternalUserId(callback);
    },

    removeExternalUserId: function() {
        AdjustNative.removeExternalUserId();
    },

    isEnabled: function(callback) {
        AdjustNative.isEnabled(callback);
    },

    getAttribution: function(callback) {
        AdjustNative.getAttribution(callback);
    },

    getAttributionWithTimeout: function(timeoutInMilliseconds, callback) {
        if (!Number.isInteger(timeoutInMilliseconds)) {
            console.log("[Adjust] Timeout in milliseconds is not of type integer");
            if (callback) {
                callback(null);
            }
            return;
        }
        AdjustNative.getAttributionWithTimeout(timeoutInMilliseconds, function(attribution) {
            if (callback) {
                callback(isEmptyAttribution(attribution) ? null : attribution);
            }
        });
    },

    getAdid: function(callback) {
        AdjustNative.getAdid(callback);
    },

    getAdidWithTimeout: function(timeoutInMilliseconds, callback) {
        if (!Number.isInteger(timeoutInMilliseconds)) {
            console.log("[Adjust] Timeout in milliseconds is not of type integer");
            if (callback) {
                callback(null);
            }
            return;
        }
        AdjustNative.getAdidWithTimeout(timeoutInMilliseconds, function(adid) {
            if (callback) {
                callback(emptyToNull(adid));
            }
        });
    },

    getLastDeeplink: function(callback) {
        AdjustNative.getLastDeeplink(callback);
    },

    getThirdPartySharingSettingsWithTimeout: function(timeoutInMilliseconds, callback) {
        if (!Number.isInteger(timeoutInMilliseconds)) {
            console.log("[Adjust] Timeout in milliseconds is not of type integer");
            if (callback) {
                callback(null);
            }
            return;
        }
        AdjustNative.getThirdPartySharingSettingsWithTimeout(timeoutInMilliseconds, function(thirdPartySharingSettingsJson) {
            if (callback) {
                callback(emptyToNull(thirdPartySharingSettingsJson));
            }
        });
    },

    getSdkVersion: function(callback) {
        var sdkPrefix = this.getSdkPrefix();
        AdjustNative.getSdkVersion(function(sdkVersion) {
            callback(sdkPrefix + "@" + sdkVersion);
        });
    },

    getSdkPrefix: function() {
        return 'titanium5.9.0';
    },

    // ios only

    trackAppStoreSubscription: function(adjustAppStoreSubscription) {
        AdjustNative.trackAppStoreSubscription(toNative(adjustAppStoreSubscription));
    },

    verifyAppStorePurchase: function(adjustAppStorePurchase, callback) {
        AdjustNative.verifyAppStorePurchase(toNative(adjustAppStorePurchase), function(result) {
            if (callback) {
                callback(result);
            }
        });
    },

    verifyAndTrackAppStorePurchase: function(adjustEvent, callback) {
        AdjustNative.verifyAndTrackAppStorePurchase(toNative(adjustEvent), function(result) {
            if (callback) {
                callback(result);
            }
        });
    },

    requestAppTrackingAuthorization: function(callback) {
        AdjustNative.requestAppTrackingAuthorization(callback);
    },

    getAppTrackingAuthorizationStatus: function(callback) {
        AdjustNative.getAppTrackingAuthorizationStatus(callback);
    },

    updateSkanConversionValue: function(conversionValue, coarseValue, lockWindow, callback) {
        if (!Number.isInteger(conversionValue) ||
            typeof coarseValue !== 'string' ||
            typeof lockWindow !== 'boolean') {
            console.log("[Adjust] SKAN parameters are not of a proper data types");
            return;
        }
        AdjustNative.updateSkanConversionValue(conversionValue, coarseValue, lockWindow, function(error) {
            if (callback) {
                callback(error);
            }
        });
    },

    getIdfa: function(callback) {
        AdjustNative.getIdfa(callback);
    },

    getIdfv: function(callback) {
        AdjustNative.getIdfv(callback);
    },

    // android only

    trackPlayStoreSubscription: function(adjustPlayStoreSubscription) {
        AdjustNative.trackPlayStoreSubscription(toNative(adjustPlayStoreSubscription));
    },

    verifyPlayStorePurchase: function(adjustPlayStorePurchase, callback) {
        AdjustNative.verifyPlayStorePurchase(toNative(adjustPlayStorePurchase), function(result) {
            if (callback) {
                callback(result);
            }
        });
    },

    verifyAndTrackPlayStorePurchase: function(adjustEvent, callback) {
        AdjustNative.verifyAndTrackPlayStorePurchase(toNative(adjustEvent), function(result) {
            if (callback) {
                callback(result);
            }
        });
    },

    enablePlayStoreKidsComplianceInDelay: function() {
        AdjustNative.enablePlayStoreKidsComplianceInDelay();
    },

    disablePlayStoreKidsComplianceInDelay: function() {
        AdjustNative.disablePlayStoreKidsComplianceInDelay();
    },

    getGoogleAdId: function(callback) {
        AdjustNative.getGoogleAdId(callback);
    },

    getAmazonAdId: function(callback) {
        AdjustNative.getAmazonAdId(callback);
    },

    // testing only

    onResume: function(testParam) {
        if (testParam !== 'test') {
            return;
        }
        AdjustNative.onResume();
    },

    onPause: function(testParam) {
        if (testParam !== 'test') {
            return;
        }
        AdjustNative.onPause();
    },

    setTestOptions: function(testOptions) {
        AdjustNative.setTestOptions(toNative(testOptions));
    },

    teardown: function(testParam) {
        if (testParam !== 'test') {
            return;
        }
        AdjustNative.teardown();
    }
};

module.exports = Adjust;
