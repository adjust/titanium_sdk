//
//  alloy.js
//  Adjust SDK
//
//  Created by Uglješa Erceg (@ugi) on 6th August 2018.
//  Copyright © 2018-Present Adjust GmbH. All rights reserved.
//

var Adjust = require('adjust');
var AdjustTest = require('ti.adjust.test');
var AdjustDeeplink = require('adjust_deeplink');
var CommandExecutor = require('command_executor');

var ipAddress = '192.168.86.32';
var urlOverwrite = OS_ANDROID ? 'https://' + ipAddress + ':8443' : 'http://' + ipAddress + ':8080';
var controlUrl = 'ws://' + ipAddress + ':1987';

Alloy.Globals.urlOverwrite = urlOverwrite;
Alloy.Globals.controlUrl = controlUrl;

function processDeeplink(url) {
    if (url) {
        Ti.API.info('[AdjustTest]: Deep link = ' + url);
        Adjust.processDeeplink(new AdjustDeeplink(url));
    }
}

if (OS_IOS) {
    Ti.App.iOS.addEventListener('continueactivity', function(e) {
        if (e.activityType === 'NSUserActivityTypeBrowsingWeb') {
            processDeeplink(e.webpageURL);
        }
    });
    Ti.App.addEventListener('resumed', function() {
        processDeeplink(Ti.App.getArguments().url);
    });
} else if (OS_ANDROID) {
    var rootActivity = Ti.Android.rootActivity;
    if (rootActivity) {
        processDeeplink(rootActivity.intent && rootActivity.intent.data);
        rootActivity.addEventListener('newintent', function(e) {
            processDeeplink(e.intent && e.intent.data);
        });
    }
}

// the test session starts by itself when the app is launched
Adjust.getSdkVersion(function(sdkVersion) {
    var commandExecutor = new CommandExecutor(urlOverwrite);
    // AdjustTest.addTestDirectory('purchase-verification');
    AdjustTest.startTestSession(urlOverwrite, controlUrl, sdkVersion, function(json) {
        var command = JSON.parse(json);
        commandExecutor.scheduleCommand(command.className, command.functionName, command.params, command.order);
    });
});
