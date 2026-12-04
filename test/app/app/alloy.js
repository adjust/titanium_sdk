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

// the test session starts by itself when the app is launched
Adjust.getSdkVersion(function(sdkVersion) {
    var commandExecutor = new CommandExecutor(urlOverwrite);
    // AdjustTest.addTestDirectory('purchase-verification');
    AdjustTest.startTestSession(urlOverwrite, controlUrl, sdkVersion, function(json) {
        var command = JSON.parse(json);
        commandExecutor.scheduleCommand(command.className, command.functionName, command.params, command.order);
    });
});
