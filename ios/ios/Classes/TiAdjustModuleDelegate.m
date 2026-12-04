//
//  TiAdjustModuleDelegate.m
//  Adjust SDK
//
//  Created by Uglješa Erceg (@uerceg) on 18th May 2017.
//  Copyright © 2017-Present Adjust GmbH. All rights reserved.
//

#import "TiAdjustModuleDelegate.h"

@implementation TiAdjustModuleDelegate

- (instancetype)init {
    self = [super init];
    if (self != nil) {
        _isDeferredDeeplinkOpeningEnabled = YES;
    }
    return self;
}

// The native SDK checks which delegate methods exist (and reports that to the backend),
// so only the callbacks which the app has set count as implemented.
- (BOOL)respondsToSelector:(SEL)aSelector {
    if (aSelector == @selector(adjustAttributionChanged:)) {
        return self.attributionCallback != nil;
    }
    if (aSelector == @selector(adjustEventTrackingSucceeded:)) {
        return self.eventTrackingSucceededCallback != nil;
    }
    if (aSelector == @selector(adjustEventTrackingFailed:)) {
        return self.eventTrackingFailedCallback != nil;
    }
    if (aSelector == @selector(adjustSessionTrackingSucceeded:)) {
        return self.sessionTrackingSucceededCallback != nil;
    }
    if (aSelector == @selector(adjustSessionTrackingFailed:)) {
        return self.sessionTrackingFailedCallback != nil;
    }
    if (aSelector == @selector(adjustDeferredDeeplinkReceived:)) {
        return self.deferredDeeplinkCallback != nil || !self.isDeferredDeeplinkOpeningEnabled;
    }
    if (aSelector == @selector(adjustSkanUpdatedWithConversionData:)) {
        return self.skanUpdatedCallback != nil;
    }
    if (aSelector == @selector(adjustRemoteTriggerReceived:)) {
        return self.remoteTriggerCallback != nil;
    }
    if (aSelector == @selector(adjustThirdPartySharingSettingsChanged:)) {
        return self.thirdPartySharingSettingsChangedCallback != nil;
    }
    return [super respondsToSelector:aSelector];
}

- (BOOL)hasAnyCallback {
    return self.attributionCallback != nil
        || self.eventTrackingSucceededCallback != nil
        || self.eventTrackingFailedCallback != nil
        || self.sessionTrackingSucceededCallback != nil
        || self.sessionTrackingFailedCallback != nil
        || self.deferredDeeplinkCallback != nil
        || self.skanUpdatedCallback != nil
        || self.remoteTriggerCallback != nil
        || self.thirdPartySharingSettingsChangedCallback != nil
        || !self.isDeferredDeeplinkOpeningEnabled;
}

#pragma mark - AdjustDelegate

- (void)adjustAttributionChanged:(ADJAttribution *)attribution {
    if (attribution == nil) {
        return;
    }
    [TiAdjustModuleDelegate call:self.attributionCallback
                       withValue:[TiAdjustModuleDelegate dictionaryFromAttribution:attribution]];
}

- (void)adjustEventTrackingSucceeded:(ADJEventSuccess *)eventSuccess {
    if (eventSuccess == nil) {
        return;
    }
    NSMutableDictionary *dictionary = [NSMutableDictionary dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:eventSuccess.message withKey:@"message" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:eventSuccess.timestamp withKey:@"timestamp" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:eventSuccess.adid withKey:@"adid" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:eventSuccess.eventToken withKey:@"eventToken" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:eventSuccess.callbackId withKey:@"callbackId" toDictionary:dictionary];
    if (eventSuccess.jsonResponse != nil) {
        [dictionary setObject:[TiAdjustModuleDelegate jsonStringFromObject:eventSuccess.jsonResponse] forKey:@"jsonResponse"];
    }
    [TiAdjustModuleDelegate call:self.eventTrackingSucceededCallback withValue:dictionary];
}

- (void)adjustEventTrackingFailed:(ADJEventFailure *)eventFailure {
    if (eventFailure == nil) {
        return;
    }
    NSMutableDictionary *dictionary = [NSMutableDictionary dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:eventFailure.message withKey:@"message" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:eventFailure.timestamp withKey:@"timestamp" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:eventFailure.adid withKey:@"adid" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:eventFailure.eventToken withKey:@"eventToken" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:eventFailure.callbackId withKey:@"callbackId" toDictionary:dictionary];
    [dictionary setObject:(eventFailure.willRetry ? @"true" : @"false") forKey:@"willRetry"];
    if (eventFailure.jsonResponse != nil) {
        [dictionary setObject:[TiAdjustModuleDelegate jsonStringFromObject:eventFailure.jsonResponse] forKey:@"jsonResponse"];
    }
    [TiAdjustModuleDelegate call:self.eventTrackingFailedCallback withValue:dictionary];
}

- (void)adjustSessionTrackingSucceeded:(ADJSessionSuccess *)sessionSuccess {
    if (sessionSuccess == nil) {
        return;
    }
    NSMutableDictionary *dictionary = [NSMutableDictionary dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:sessionSuccess.message withKey:@"message" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:sessionSuccess.timestamp withKey:@"timestamp" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:sessionSuccess.adid withKey:@"adid" toDictionary:dictionary];
    if (sessionSuccess.jsonResponse != nil) {
        [dictionary setObject:[TiAdjustModuleDelegate jsonStringFromObject:sessionSuccess.jsonResponse] forKey:@"jsonResponse"];
    }
    [TiAdjustModuleDelegate call:self.sessionTrackingSucceededCallback withValue:dictionary];
}

- (void)adjustSessionTrackingFailed:(ADJSessionFailure *)sessionFailure {
    if (sessionFailure == nil) {
        return;
    }
    NSMutableDictionary *dictionary = [NSMutableDictionary dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:sessionFailure.message withKey:@"message" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:sessionFailure.timestamp withKey:@"timestamp" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:sessionFailure.adid withKey:@"adid" toDictionary:dictionary];
    [dictionary setObject:(sessionFailure.willRetry ? @"true" : @"false") forKey:@"willRetry"];
    if (sessionFailure.jsonResponse != nil) {
        [dictionary setObject:[TiAdjustModuleDelegate jsonStringFromObject:sessionFailure.jsonResponse] forKey:@"jsonResponse"];
    }
    [TiAdjustModuleDelegate call:self.sessionTrackingFailedCallback withValue:dictionary];
}

- (BOOL)adjustDeferredDeeplinkReceived:(NSURL *)deeplink {
    [TiAdjustModuleDelegate call:self.deferredDeeplinkCallback withValue:[deeplink absoluteString]];
    return self.isDeferredDeeplinkOpeningEnabled;
}

- (void)adjustSkanUpdatedWithConversionData:(NSDictionary<NSString *, NSString *> *)data {
    NSMutableDictionary *dictionary = [NSMutableDictionary dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:data[@"conversion_value"] withKey:@"conversionValue" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:data[@"coarse_value"] withKey:@"coarseValue" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:data[@"lock_window"] withKey:@"lockWindow" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:data[@"error"] withKey:@"error" toDictionary:dictionary];
    [TiAdjustModuleDelegate call:self.skanUpdatedCallback withValue:dictionary];
}

- (void)adjustRemoteTriggerReceived:(ADJRemoteTrigger *)remoteTrigger {
    if (remoteTrigger == nil) {
        return;
    }
    NSMutableDictionary *dictionary = [NSMutableDictionary dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:remoteTrigger.label withKey:@"label" toDictionary:dictionary];
    [dictionary setObject:(remoteTrigger.payload != nil ? [TiAdjustModuleDelegate jsonStringFromObject:remoteTrigger.payload] : @"{}")
                   forKey:@"payloadJson"];
    [TiAdjustModuleDelegate call:self.remoteTriggerCallback withValue:dictionary];
}

- (void)adjustThirdPartySharingSettingsChanged:(ADJThirdPartySharingResult *)thirdPartySharingResult {
    NSMutableDictionary *dictionary = [NSMutableDictionary dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:thirdPartySharingResult.thirdPartySharingSettingsJson
                                    withKey:@"thirdPartySharingSettingsJson"
                               toDictionary:dictionary];
    [TiAdjustModuleDelegate call:self.thirdPartySharingSettingsChangedCallback withValue:dictionary];
}

#pragma mark - Helpers

// The native SDK calls back on its own queues; JavaScript has to be called on the main thread.
+ (void)call:(KrollCallback *)callback withValue:(id)value {
    if (callback == nil || ![callback isKindOfClass:[KrollCallback class]]) {
        return;
    }
    id argument = value != nil ? value : [NSNull null];
    dispatch_async(dispatch_get_main_queue(), ^{
        [callback call:@[argument] thisObject:nil];
    });
}

+ (NSDictionary *)dictionaryFromAttribution:(ADJAttribution *)attribution {
    NSMutableDictionary *dictionary = [NSMutableDictionary dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:attribution.trackerToken withKey:@"trackerToken" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:attribution.trackerName withKey:@"trackerName" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:attribution.network withKey:@"network" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:attribution.campaign withKey:@"campaign" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:attribution.creative withKey:@"creative" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:attribution.adgroup withKey:@"adgroup" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:attribution.clickLabel withKey:@"clickLabel" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:attribution.costType withKey:@"costType" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:attribution.costAmount withKey:@"costAmount" toDictionary:dictionary];
    [TiAdjustModuleDelegate addValueOrEmpty:attribution.costCurrency withKey:@"costCurrency" toDictionary:dictionary];
    if (attribution.jsonResponse != nil) {
        [dictionary setObject:[TiAdjustModuleDelegate jsonStringFromObject:attribution.jsonResponse] forKey:@"jsonResponse"];
    }
    return dictionary;
}

+ (NSString *)jsonStringFromObject:(id)object {
    if (object == nil || ![NSJSONSerialization isValidJSONObject:object]) {
        return @"";
    }
    NSData *data = [NSJSONSerialization dataWithJSONObject:object options:0 error:nil];
    if (data == nil) {
        return @"";
    }
    return [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
}

+ (void)addValueOrEmpty:(id)value withKey:(NSString *)key toDictionary:(NSMutableDictionary *)dictionary {
    if (value != nil && ![value isKindOfClass:[NSNull class]]) {
        [dictionary setObject:[NSString stringWithFormat:@"%@", value] forKey:key];
    } else {
        [dictionary setObject:@"" forKey:key];
    }
}

@end
