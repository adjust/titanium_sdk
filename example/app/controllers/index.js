//
//  index.js
//  Adjust SDK
//
//  Created by Uglješa Erceg (@ugi) on 18th May 2017.
//  Copyright © 2017-Present Adjust GmbH. All rights reserved.
//

var Adjust = require('adjust');
var AdjustEvent = require('adjust_event');

var isOffline = false;

function showDialog(title, message) {
    Ti.API.info('[AdjustExample]: ' + title + ' - ' + message);
    Ti.UI.createAlertDialog({ title: title, message: message, ok: 'OK' }).show();
}

function trackSimpleEvent() {
    Adjust.trackEvent(new AdjustEvent('g3mfiw'));
}

function trackRevenueEvent() {
    var adjustEvent = new AdjustEvent('a4fd35');
    adjustEvent.setRevenue(10.0, 'EUR');
    adjustEvent.setTransactionId('DummyTransactionId');
    Adjust.trackEvent(adjustEvent);
}

function trackCallbackEvent() {
    var adjustEvent = new AdjustEvent('34vgg9');
    adjustEvent.addCallbackParameter('DUMMY_KEY_1', 'DUMMY_VALUE_1');
    adjustEvent.addCallbackParameter('DUMMY_KEY_2', 'DUMMY_VALUE_2');
    Adjust.trackEvent(adjustEvent);
}

function trackPartnerEvent() {
    var adjustEvent = new AdjustEvent('w788qs');
    adjustEvent.addPartnerParameter('DUMMY_KEY_1', 'DUMMY_VALUE_1');
    adjustEvent.addPartnerParameter('DUMMY_KEY_2', 'DUMMY_VALUE_2');
    Adjust.trackEvent(adjustEvent);
}

function getGoogleAdId() {
    Adjust.getGoogleAdId(function(googleAdId) {
        showDialog('Google Advertising ID', 'Received Google Advertising Id:\n' + googleAdId);
    });
}

function getAdjustIdentifier() {
    Adjust.getAdid(function(adid) {
        showDialog('Adjust Identifier', 'Received Adjust identifier:\n' + adid);
    });
}

function getIdfa() {
    Adjust.getIdfa(function(idfa) {
        showDialog('IDFA', 'Received IDFA:\n' + idfa);
    });
}

function getAttribution() {
    Adjust.getAttribution(function(attribution) {
        var message = [
            'Tracker token: ' + attribution.trackerToken,
            'Tracker name: ' + attribution.trackerName,
            'Campaign: ' + attribution.campaign,
            'Network: ' + attribution.network,
            'Creative: ' + attribution.creative,
            'Adgroup: ' + attribution.adgroup,
            'Click label: ' + attribution.clickLabel,
            'Cost type: ' + attribution.costType,
            'Cost amount: ' + attribution.costAmount,
            'Cost currency: ' + attribution.costCurrency,
            'FB install referrer: ' + attribution.fbInstallReferrer
        ].join('\n');
        showDialog('Attribution', message);
    });
}

function toggleSdk() {
    Adjust.isEnabled(function(isEnabled) {
        if (isEnabled) {
            Adjust.disable();
            $.toggleSdk.title = 'Enable SDK';
            showDialog('SDK State', 'Adjust SDK has been disabled');
        } else {
            Adjust.enable();
            $.toggleSdk.title = 'Disable SDK';
            showDialog('SDK State', 'Adjust SDK has been enabled');
        }
    });
}

function checkIfSdkEnabled() {
    Adjust.isEnabled(function(isEnabled) {
        showDialog('SDK Enabled?', 'Adjust is enabled = ' + isEnabled);
    });
}

function toggleOfflineMode() {
    if (isOffline) {
        Adjust.switchBackToOnlineMode();
    } else {
        Adjust.switchToOfflineMode();
    }
    isOffline = !isOffline;
    $.toggleOfflineMode.title = isOffline ? 'Disable Offline Mode' : 'Enable Offline Mode';
}

Adjust.isEnabled(function(isEnabled) {
    $.toggleSdk.title = isEnabled ? 'Disable SDK' : 'Enable SDK';
});

$.index.open();
