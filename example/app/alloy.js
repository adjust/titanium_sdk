//
//  alloy.js
//  Adjust SDK
//
//  Created by Uglješa Erceg (@ugi) on 18th May 2017.
//  Copyright © 2017-Present Adjust GmbH. All rights reserved.
//

var Adjust = require('adjust');
var AdjustConfig = require('adjust_config');
var AdjustDeeplink = require('adjust_deeplink');

function log(message) {
    Ti.API.info('[AdjustExample]: ' + message);
}

function processDeeplink(url) {
    if (url) {
        log('Deep link = ' + url);
        Adjust.processDeeplink(new AdjustDeeplink(url));
    }
}

var adjustConfig = new AdjustConfig('2fm9gkqubvpc', AdjustConfig.EnvironmentSandbox);
adjustConfig.setLogLevel(AdjustConfig.LogLevelVerbose);
adjustConfig.setAttributionCallback(function(attribution) {
    log('Attribution changed: ' + JSON.stringify(attribution));
});
adjustConfig.setEventTrackingSucceededCallback(function(eventSuccess) {
    log('Event tracking succeeded: ' + JSON.stringify(eventSuccess));
});
adjustConfig.setEventTrackingFailedCallback(function(eventFailure) {
    log('Event tracking failed: ' + JSON.stringify(eventFailure));
});
adjustConfig.setSessionTrackingSucceededCallback(function(sessionSuccess) {
    log('Session tracking succeeded: ' + JSON.stringify(sessionSuccess));
});
adjustConfig.setSessionTrackingFailedCallback(function(sessionFailure) {
    log('Session tracking failed: ' + JSON.stringify(sessionFailure));
});
adjustConfig.setDeferredDeeplinkCallback(function(deeplink) {
    log('Deferred deep link: ' + deeplink);
});
adjustConfig.setRemoteTriggerCallback(function(remoteTrigger) {
    log('Remote trigger: ' + remoteTrigger.label + ' ' + remoteTrigger.payloadJson);
});
if (OS_IOS) {
    adjustConfig.setSkanUpdatedCallback(function(skanData) {
        log('SKAN updated: ' + JSON.stringify(skanData));
    });
}

Adjust.addGlobalCallbackParameter('dummy_foo', 'dummy_bar');
Adjust.addGlobalCallbackParameter('dummy_foo_foo', 'dummy_bar');
Adjust.addGlobalPartnerParameter('dummy_foo', 'dummy_bar');
Adjust.addGlobalPartnerParameter('dummy_foo_foo', 'dummy_bar');
Adjust.removeGlobalCallbackParameter('dummy_foo');
Adjust.removeGlobalPartnerParameter('dummy_foo');

Adjust.initSdk(adjustConfig);

if (OS_IOS) {
    // app opened from a link while it was not running
    processDeeplink(Ti.App.arguments.url);
    // app opened from a custom URL scheme link while it was running
    Ti.App.iOS.addEventListener('handleurl', function(e) {
        processDeeplink(e.launchOptions.url);
    });
    // app opened from a universal link
    Ti.App.iOS.addEventListener('continueactivity', function(e) {
        if (e.activityType === 'NSUserActivityTypeBrowsingWeb') {
            processDeeplink(e.webpageURL);
        }
    });
} else if (OS_ANDROID) {
    var rootActivity = Ti.Android.rootActivity;
    // app opened from a link while it was not running
    processDeeplink(rootActivity.intent.data);
    // app opened from a link while it was running
    rootActivity.addEventListener('newintent', function(e) {
        processDeeplink(e.intent.data);
    });
}

if (OS_IOS) {
    Adjust.requestAppTrackingAuthorization(function(status) {
        log('App tracking authorization status = ' + status);
    });
}
