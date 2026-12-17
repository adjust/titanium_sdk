//
//  TiAdjustModule.m
//  Adjust SDK
//
//  Created by Uglješa Erceg (@uerceg) on 18th May 2017.
//  Copyright © 2017-Present Adjust GmbH. All rights reserved.
//

#import "TiBase.h"
#import "TiHost.h"
#import "TiUtils.h"
#import "TiAdjustModule.h"
#import "TiAdjustModuleDelegate.h"

@interface TiAdjustModule ()

@property (nonatomic, strong) TiAdjustModuleDelegate *adjustDelegate;

@end

@implementation TiAdjustModule

#pragma mark - Internal

// This is generated for your module, please do not change it
- (id)moduleGUID {
    return @"a26ff431-b633-4008-a379-b106b271321d";
}

// This is generated for your module, please do not change it
- (NSString *)moduleId {
    return @"ti.adjust";
}

#pragma mark - Lifecycle

- (void)startup {
    // This method is called when the module is first loaded
    // You *must* call the superclass
    [super startup];
}

#pragma mark - Common

- (void)initSdk:(id)args {
    NSDictionary *parameters = [self dictionaryArgument:args atIndex:0];
    if (parameters == nil) {
        return;
    }

    NSString *appToken = [self stringValue:parameters[@"appToken"]];
    NSString *environment = [self stringValue:parameters[@"environment"]];
    NSString *logLevel = [self stringValue:parameters[@"logLevel"]];
    BOOL isLogLevelSuppress = logLevel != nil && [[logLevel uppercaseString] isEqualToString:@"SUPPRESS"];

    ADJConfig *adjustConfig = [[ADJConfig alloc] initWithAppToken:appToken
                                                      environment:environment
                                                 suppressLogLevel:isLogLevelSuppress];
    if (![adjustConfig isValid]) {
        return;
    }

    // SDK prefix
    NSString *sdkPrefix = [self stringValue:parameters[@"sdkPrefix"]];
    if (sdkPrefix != nil) {
        [adjustConfig setSdkPrefix:sdkPrefix];
    }

    // log level
    if (logLevel != nil) {
        [adjustConfig setLogLevel:[ADJLogger logLevelFromString:[logLevel lowercaseString]]];
    }

    // enable / disable flags
    if ([self isTrue:parameters[@"isCoppaComplianceEnabled"]]) {
        [adjustConfig enableCoppaCompliance];
    }
    if ([self isTrue:parameters[@"isDeviceIdsReadingOnceEnabled"]]) {
        [adjustConfig enableDeviceIdsReadingOnce];
    }
    if ([self isTrue:parameters[@"isSendingInBackgroundEnabled"]]) {
        [adjustConfig enableSendingInBackground];
    }
    if ([self isTrue:parameters[@"isCostDataInAttributionEnabled"]]) {
        [adjustConfig enableCostDataInAttribution];
    }
    if ([self isTrue:parameters[@"isFirstSessionDelayEnabled"]]) {
        [adjustConfig enableFirstSessionDelay];
    }
    if ([self isTrue:parameters[@"isLinkMeEnabled"]]) {
        [adjustConfig enableLinkMe];
    }
    if ([self isFalse:parameters[@"isDeviceIdsReadingEnabled"]]) {
        [adjustConfig disableDeviceIdsReading];
    }
    if ([self isFalse:parameters[@"isFbIdReadingEnabled"]]) {
        [adjustConfig disableFbIdReading];
    }
    if ([self isFalse:parameters[@"isAdServicesEnabled"]]) {
        [adjustConfig disableAdServices];
    }
    if ([self isFalse:parameters[@"isIdfaReadingEnabled"]]) {
        [adjustConfig disableIdfaReading];
    }
    if ([self isFalse:parameters[@"isIdfvReadingEnabled"]]) {
        [adjustConfig disableIdfvReading];
    }
    if ([self isFalse:parameters[@"isSkanAttributionEnabled"]]) {
        [adjustConfig disableSkanAttribution];
    }
    if ([self isFalse:parameters[@"isAppTrackingTransparencyUsageEnabled"]]) {
        [adjustConfig disableAppTrackingTransparencyUsage];
    }

    // numbers
    NSNumber *eventDeduplicationIdsMaxSize = [self numberValue:parameters[@"eventDeduplicationIdsMaxSize"]];
    if (eventDeduplicationIdsMaxSize != nil) {
        [adjustConfig setEventDeduplicationIdsMaxSize:[eventDeduplicationIdsMaxSize integerValue]];
    }
    NSNumber *attConsentWaitingInterval = [self numberValue:parameters[@"attConsentWaitingInterval"]];
    if (attConsentWaitingInterval != nil) {
        [adjustConfig setAttConsentWaitingInterval:[attConsentWaitingInterval intValue]];
    }

    // URL strategy
    NSArray *urlStrategyDomains = [self arrayValue:parameters[@"urlStrategyDomains"]];
    NSNumber *useSubdomains = [self boolValue:parameters[@"useSubdomains"]];
    NSNumber *isDataResidency = [self boolValue:parameters[@"isDataResidency"]];
    if (urlStrategyDomains != nil && useSubdomains != nil && isDataResidency != nil) {
        [adjustConfig setUrlStrategy:urlStrategyDomains
                       useSubdomains:[useSubdomains boolValue]
                     isDataResidency:[isDataResidency boolValue]];
    }

    // strings
    NSString *defaultTracker = [self stringValue:parameters[@"defaultTracker"]];
    if (defaultTracker != nil) {
        [adjustConfig setDefaultTracker:defaultTracker];
    }
    NSString *externalDeviceId = [self stringValue:parameters[@"externalDeviceId"]];
    if (externalDeviceId != nil) {
        [adjustConfig setExternalDeviceId:externalDeviceId];
    }

    // store info
    NSDictionary *storeInfo = [self dictionaryValue:parameters[@"storeInfo"]];
    NSString *storeName = [self stringValue:storeInfo[@"storeName"]];
    if (storeName != nil) {
        ADJStoreInfo *adjustStoreInfo = [[ADJStoreInfo alloc] initWithStoreName:storeName];
        NSString *storeAppId = [self stringValue:storeInfo[@"storeAppId"]];
        if (storeAppId != nil) {
            [adjustStoreInfo setStoreAppId:storeAppId];
        }
        [adjustConfig setStoreInfo:adjustStoreInfo];
    }

    // callbacks
    TiAdjustModuleDelegate *delegate = [[TiAdjustModuleDelegate alloc] init];
    delegate.attributionCallback = [self callbackValue:parameters[@"attributionCallback"]];
    delegate.eventTrackingSucceededCallback = [self callbackValue:parameters[@"eventTrackingSucceededCallback"]];
    delegate.eventTrackingFailedCallback = [self callbackValue:parameters[@"eventTrackingFailedCallback"]];
    delegate.sessionTrackingSucceededCallback = [self callbackValue:parameters[@"sessionTrackingSucceededCallback"]];
    delegate.sessionTrackingFailedCallback = [self callbackValue:parameters[@"sessionTrackingFailedCallback"]];
    delegate.deferredDeeplinkCallback = [self callbackValue:parameters[@"deferredDeeplinkCallback"]];
    delegate.skanUpdatedCallback = [self callbackValue:parameters[@"skanUpdatedCallback"]];
    delegate.remoteTriggerCallback = [self callbackValue:parameters[@"remoteTriggerCallback"]];
    delegate.thirdPartySharingSettingsChangedCallback = [self callbackValue:parameters[@"thirdPartySharingSettingsChangedCallback"]];
    NSNumber *isDeferredDeeplinkOpeningEnabled = [self boolValue:parameters[@"isDeferredDeeplinkOpeningEnabled"]];
    delegate.isDeferredDeeplinkOpeningEnabled = isDeferredDeeplinkOpeningEnabled == nil || [isDeferredDeeplinkOpeningEnabled boolValue];
    if ([delegate hasAnyCallback]) {
        self.adjustDelegate = delegate;
        [adjustConfig setDelegate:delegate];
    }

    [Adjust initSdk:adjustConfig];
}

- (void)enable:(id)args {
    [Adjust enable];
}

- (void)disable:(id)args {
    [Adjust disable];
}

- (void)switchToOfflineMode:(id)args {
    [Adjust switchToOfflineMode];
}

- (void)switchBackToOnlineMode:(id)args {
    [Adjust switchBackToOnlineMode];
}

- (void)trackEvent:(id)args {
    ADJEvent *adjustEvent = [self eventFromDictionary:[self dictionaryArgument:args atIndex:0]];
    if (adjustEvent != nil) {
        [Adjust trackEvent:adjustEvent];
    }
}

- (void)trackAdRevenue:(id)args {
    NSDictionary *parameters = [self dictionaryArgument:args atIndex:0];
    NSString *source = [self stringValue:parameters[@"source"]];
    if (source == nil) {
        return;
    }
    ADJAdRevenue *adjustAdRevenue = [[ADJAdRevenue alloc] initWithSource:source];
    NSNumber *revenue = [self numberValue:parameters[@"revenue"]];
    NSString *currency = [self stringValue:parameters[@"currency"]];
    if (revenue != nil && currency != nil) {
        [adjustAdRevenue setRevenue:[revenue doubleValue] currency:currency];
    }
    NSNumber *adImpressionsCount = [self numberValue:parameters[@"adImpressionsCount"]];
    if (adImpressionsCount != nil) {
        [adjustAdRevenue setAdImpressionsCount:[adImpressionsCount intValue]];
    }
    NSString *adRevenueNetwork = [self stringValue:parameters[@"adRevenueNetwork"]];
    if (adRevenueNetwork != nil) {
        [adjustAdRevenue setAdRevenueNetwork:adRevenueNetwork];
    }
    NSString *adRevenueUnit = [self stringValue:parameters[@"adRevenueUnit"]];
    if (adRevenueUnit != nil) {
        [adjustAdRevenue setAdRevenueUnit:adRevenueUnit];
    }
    NSString *adRevenuePlacement = [self stringValue:parameters[@"adRevenuePlacement"]];
    if (adRevenuePlacement != nil) {
        [adjustAdRevenue setAdRevenuePlacement:adRevenuePlacement];
    }
    NSArray *callbackParameters = [self arrayValue:parameters[@"callbackParameters"]];
    for (NSUInteger i = 0; i + 1 < callbackParameters.count; i += 2) {
        [adjustAdRevenue addCallbackParameter:[self itemString:callbackParameters[i]]
                                        value:[self itemString:callbackParameters[i + 1]]];
    }
    NSArray *partnerParameters = [self arrayValue:parameters[@"partnerParameters"]];
    for (NSUInteger i = 0; i + 1 < partnerParameters.count; i += 2) {
        [adjustAdRevenue addPartnerParameter:[self itemString:partnerParameters[i]]
                                       value:[self itemString:partnerParameters[i + 1]]];
    }
    [Adjust trackAdRevenue:adjustAdRevenue];
}

- (void)trackThirdPartySharing:(id)args {
    NSDictionary *parameters = [self dictionaryArgument:args atIndex:0];
    ADJThirdPartySharing *adjustThirdPartySharing = [[ADJThirdPartySharing alloc] initWithIsEnabled:[self boolValue:parameters[@"isEnabled"]]];
    NSArray *granularOptions = [self arrayValue:parameters[@"granularOptions"]];
    for (NSUInteger i = 0; i + 2 < granularOptions.count; i += 3) {
        [adjustThirdPartySharing addGranularOption:[self itemString:granularOptions[i]]
                                               key:[self itemString:granularOptions[i + 1]]
                                             value:[self itemString:granularOptions[i + 2]]];
    }
    NSArray *partnerSharingSettings = [self arrayValue:parameters[@"partnerSharingSettings"]];
    for (NSUInteger i = 0; i + 2 < partnerSharingSettings.count; i += 3) {
        [adjustThirdPartySharing addPartnerSharingSetting:[self itemString:partnerSharingSettings[i]]
                                                      key:[self itemString:partnerSharingSettings[i + 1]]
                                                    value:[self isTrue:partnerSharingSettings[i + 2]]];
    }
    [Adjust trackThirdPartySharing:adjustThirdPartySharing];
}

- (void)trackMeasurementConsent:(id)args {
    NSNumber *measurementConsent = [self boolValue:[self argument:args atIndex:0]];
    if (measurementConsent != nil) {
        [Adjust trackMeasurementConsent:[measurementConsent boolValue]];
    }
}

- (void)gdprForgetMe:(id)args {
    [Adjust gdprForgetMe];
}

- (void)processDeeplink:(id)args {
    ADJDeeplink *adjustDeeplink = [self deeplinkFromDictionary:[self dictionaryArgument:args atIndex:0]];
    if (adjustDeeplink != nil) {
        [Adjust processDeeplink:adjustDeeplink];
    }
}

- (void)processAndResolveDeeplink:(id)args {
    ADJDeeplink *adjustDeeplink = [self deeplinkFromDictionary:[self dictionaryArgument:args atIndex:0]];
    KrollCallback *callback = [self callbackArgument:args atIndex:1];
    if (adjustDeeplink == nil) {
        [TiAdjustModuleDelegate call:callback withValue:nil];
        return;
    }
    [Adjust processAndResolveDeeplink:adjustDeeplink withCompletionHandler:^(NSString * _Nullable resolvedLink) {
        [TiAdjustModuleDelegate call:callback withValue:resolvedLink];
    }];
}

- (void)resolveLinkWithUrl:(id)args {
    NSString *url = [self stringValue:[self argument:args atIndex:0]];
    NSArray *resolveUrlSuffixArray = [self arrayValue:[self argument:args atIndex:1]];
    KrollCallback *callback = [self callbackArgument:args atIndex:2];
    NSURL *nsUrl = url != nil ? [NSURL URLWithString:url] : nil;
    if (nsUrl == nil) {
        [TiAdjustModuleDelegate call:callback withValue:nil];
        return;
    }
    [ADJLinkResolution resolveLinkWithUrl:nsUrl
                    resolveUrlSuffixArray:resolveUrlSuffixArray
                                 callback:^(NSURL * _Nullable resolvedLink) {
        [TiAdjustModuleDelegate call:callback withValue:[resolvedLink absoluteString]];
    }];
}

- (void)setPushToken:(id)args {
    NSString *pushToken = [self stringValue:[self argument:args atIndex:0]];
    if (pushToken != nil) {
        [Adjust setPushTokenAsString:pushToken];
    }
}

- (void)addGlobalCallbackParameter:(id)args {
    NSString *key = [self stringValue:[self argument:args atIndex:0]];
    NSString *value = [self stringValue:[self argument:args atIndex:1]];
    if (key != nil && value != nil) {
        [Adjust addGlobalCallbackParameter:value forKey:key];
    }
}

- (void)removeGlobalCallbackParameter:(id)args {
    NSString *key = [self stringValue:[self argument:args atIndex:0]];
    if (key != nil) {
        [Adjust removeGlobalCallbackParameterForKey:key];
    }
}

- (void)removeGlobalCallbackParameters:(id)args {
    [Adjust removeGlobalCallbackParameters];
}

- (void)addGlobalPartnerParameter:(id)args {
    NSString *key = [self stringValue:[self argument:args atIndex:0]];
    NSString *value = [self stringValue:[self argument:args atIndex:1]];
    if (key != nil && value != nil) {
        [Adjust addGlobalPartnerParameter:value forKey:key];
    }
}

- (void)removeGlobalPartnerParameter:(id)args {
    NSString *key = [self stringValue:[self argument:args atIndex:0]];
    if (key != nil) {
        [Adjust removeGlobalPartnerParameterForKey:key];
    }
}

- (void)removeGlobalPartnerParameters:(id)args {
    [Adjust removeGlobalPartnerParameters];
}

- (void)endFirstSessionDelay:(id)args {
    [Adjust endFirstSessionDelay];
}

- (void)enableCoppaComplianceInDelay:(id)args {
    [Adjust enableCoppaComplianceInDelay];
}

- (void)disableCoppaComplianceInDelay:(id)args {
    [Adjust disableCoppaComplianceInDelay];
}

- (void)setExternalDeviceIdInDelay:(id)args {
    [Adjust setExternalDeviceIdInDelay:[self stringValue:[self argument:args atIndex:0]]];
}

- (void)setExternalUserId:(id)args {
    NSString *externalUserId = [self stringValue:[self argument:args atIndex:0]];
    if (externalUserId != nil) {
        [Adjust setExternalUserId:externalUserId];
    }
}

- (void)getExternalUserId:(id)args {
    KrollCallback *callback = [self callbackArgument:args atIndex:0];
    [Adjust externalUserIdWithCompletionHandler:^(NSString * _Nullable externalUserId) {
        [TiAdjustModuleDelegate call:callback withValue:externalUserId];
    }];
}

- (void)removeExternalUserId:(id)args {
    [Adjust removeExternalUserId];
}

- (void)isEnabled:(id)args {
    KrollCallback *callback = [self callbackArgument:args atIndex:0];
    [Adjust isEnabledWithCompletionHandler:^(BOOL isEnabled) {
        [TiAdjustModuleDelegate call:callback withValue:@(isEnabled)];
    }];
}

- (void)getAttribution:(id)args {
    KrollCallback *callback = [self callbackArgument:args atIndex:0];
    [Adjust attributionWithCompletionHandler:^(ADJAttribution * _Nullable attribution) {
        [TiAdjustModuleDelegate call:callback
                           withValue:(attribution != nil ? [TiAdjustModuleDelegate dictionaryFromAttribution:attribution] : @{})];
    }];
}

- (void)getAttributionWithTimeout:(id)args {
    NSNumber *timeout = [self numberValue:[self argument:args atIndex:0]];
    KrollCallback *callback = [self callbackArgument:args atIndex:1];
    [Adjust attributionWithTimeout:[timeout integerValue] completionHandler:^(ADJAttribution * _Nullable attribution) {
        [TiAdjustModuleDelegate call:callback
                           withValue:(attribution != nil ? [TiAdjustModuleDelegate dictionaryFromAttribution:attribution] : nil)];
    }];
}

- (void)getAdid:(id)args {
    KrollCallback *callback = [self callbackArgument:args atIndex:0];
    [Adjust adidWithCompletionHandler:^(NSString * _Nullable adid) {
        [TiAdjustModuleDelegate call:callback withValue:adid];
    }];
}

- (void)getAdidWithTimeout:(id)args {
    NSNumber *timeout = [self numberValue:[self argument:args atIndex:0]];
    KrollCallback *callback = [self callbackArgument:args atIndex:1];
    [Adjust adidWithTimeout:[timeout integerValue] completionHandler:^(NSString * _Nullable adid) {
        [TiAdjustModuleDelegate call:callback withValue:adid];
    }];
}

- (void)getLastDeeplink:(id)args {
    KrollCallback *callback = [self callbackArgument:args atIndex:0];
    [Adjust lastDeeplinkWithCompletionHandler:^(NSURL * _Nullable lastDeeplink) {
        [TiAdjustModuleDelegate call:callback withValue:[lastDeeplink absoluteString]];
    }];
}

- (void)getThirdPartySharingSettingsWithTimeout:(id)args {
    NSNumber *timeout = [self numberValue:[self argument:args atIndex:0]];
    KrollCallback *callback = [self callbackArgument:args atIndex:1];
    [Adjust thirdPartySharingSettingsWithTimeout:[timeout integerValue]
                               completionHandler:^(ADJThirdPartySharingResult * _Nullable result) {
        [TiAdjustModuleDelegate call:callback withValue:result.thirdPartySharingSettingsJson];
    }];
}

- (void)getSdkVersion:(id)args {
    KrollCallback *callback = [self callbackArgument:args atIndex:0];
    [Adjust sdkVersionWithCompletionHandler:^(NSString * _Nullable sdkVersion) {
        [TiAdjustModuleDelegate call:callback withValue:sdkVersion];
    }];
}

#pragma mark - iOS only

- (void)trackAppStoreSubscription:(id)args {
    NSDictionary *parameters = [self dictionaryArgument:args atIndex:0];
    NSString *price = [self stringValue:parameters[@"price"]];
    NSString *currency = [self stringValue:parameters[@"currency"]];
    NSString *transactionId = [self stringValue:parameters[@"transactionId"]];
    NSDecimalNumber *priceValue = price != nil ? [NSDecimalNumber decimalNumberWithString:price] : nil;
    ADJAppStoreSubscription *subscription = [[ADJAppStoreSubscription alloc] initWithPrice:priceValue
                                                                                  currency:currency
                                                                             transactionId:transactionId];
    NSString *transactionDate = [self stringValue:parameters[@"transactionDate"]];
    if (transactionDate != nil) {
        [subscription setTransactionDate:[NSDate dateWithTimeIntervalSince1970:[transactionDate doubleValue]]];
    }
    NSString *salesRegion = [self stringValue:parameters[@"salesRegion"]];
    if (salesRegion != nil) {
        [subscription setSalesRegion:salesRegion];
    }
    NSArray *callbackParameters = [self arrayValue:parameters[@"callbackParameters"]];
    for (NSUInteger i = 0; i + 1 < callbackParameters.count; i += 2) {
        [subscription addCallbackParameter:[self itemString:callbackParameters[i]]
                                     value:[self itemString:callbackParameters[i + 1]]];
    }
    NSArray *partnerParameters = [self arrayValue:parameters[@"partnerParameters"]];
    for (NSUInteger i = 0; i + 1 < partnerParameters.count; i += 2) {
        [subscription addPartnerParameter:[self itemString:partnerParameters[i]]
                                    value:[self itemString:partnerParameters[i + 1]]];
    }
    [Adjust trackAppStoreSubscription:subscription];
}

- (void)verifyAppStorePurchase:(id)args {
    NSDictionary *parameters = [self dictionaryArgument:args atIndex:0];
    KrollCallback *callback = [self callbackArgument:args atIndex:1];
    ADJAppStorePurchase *purchase = [[ADJAppStorePurchase alloc] initWithTransactionId:[self stringOrEmpty:parameters[@"transactionId"]]
                                                                             productId:[self stringOrEmpty:parameters[@"productId"]]];
    [Adjust verifyAppStorePurchase:purchase withCompletionHandler:^(ADJPurchaseVerificationResult * _Nonnull verificationResult) {
        [TiAdjustModuleDelegate call:callback withValue:[self dictionaryFromVerificationResult:verificationResult]];
    }];
}

- (void)verifyAndTrackAppStorePurchase:(id)args {
    ADJEvent *adjustEvent = [self eventFromDictionary:[self dictionaryArgument:args atIndex:0]];
    KrollCallback *callback = [self callbackArgument:args atIndex:1];
    if (adjustEvent == nil) {
        [TiAdjustModuleDelegate call:callback withValue:@{}];
        return;
    }
    [Adjust verifyAndTrackAppStorePurchase:adjustEvent withCompletionHandler:^(ADJPurchaseVerificationResult * _Nonnull verificationResult) {
        [TiAdjustModuleDelegate call:callback withValue:[self dictionaryFromVerificationResult:verificationResult]];
    }];
}

- (void)requestAppTrackingAuthorization:(id)args {
    KrollCallback *callback = [self callbackArgument:args atIndex:0];
    void (^request)(void) = ^{
        [Adjust requestAppTrackingAuthorizationWithCompletionHandler:^(NSUInteger status) {
            [TiAdjustModuleDelegate call:callback withValue:@(status)];
        }];
    };
    // iOS shows the consent dialog only to an active app, but Titanium runs the app's JavaScript
    // before the app becomes active, so a request made at app start waits for that
    dispatch_async(dispatch_get_main_queue(), ^{
        if ([UIApplication sharedApplication].applicationState == UIApplicationStateActive) {
            request();
            return;
        }
        __block id observer = [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification
                                                                                object:nil
                                                                                 queue:[NSOperationQueue mainQueue]
                                                                            usingBlock:^(NSNotification *notification) {
            [[NSNotificationCenter defaultCenter] removeObserver:observer];
            dispatch_async(dispatch_get_main_queue(), request);
        }];
    });
}

- (void)getAppTrackingAuthorizationStatus:(id)args {
    KrollCallback *callback = [self callbackArgument:args atIndex:0];
    [TiAdjustModuleDelegate call:callback withValue:@([Adjust appTrackingAuthorizationStatus])];
}

- (void)updateSkanConversionValue:(id)args {
    NSNumber *conversionValue = [self numberValue:[self argument:args atIndex:0]];
    NSString *coarseValue = [self stringValue:[self argument:args atIndex:1]];
    NSNumber *lockWindow = [self boolValue:[self argument:args atIndex:2]];
    KrollCallback *callback = [self callbackArgument:args atIndex:3];
    [Adjust updateSkanConversionValue:[conversionValue integerValue]
                          coarseValue:coarseValue
                           lockWindow:lockWindow
                withCompletionHandler:^(NSError * _Nullable error) {
        [TiAdjustModuleDelegate call:callback withValue:[error localizedDescription]];
    }];
}

- (void)getIdfa:(id)args {
    KrollCallback *callback = [self callbackArgument:args atIndex:0];
    [Adjust idfaWithCompletionHandler:^(NSString * _Nullable idfa) {
        [TiAdjustModuleDelegate call:callback withValue:idfa];
    }];
}

- (void)getIdfv:(id)args {
    KrollCallback *callback = [self callbackArgument:args atIndex:0];
    [Adjust idfvWithCompletionHandler:^(NSString * _Nullable idfv) {
        [TiAdjustModuleDelegate call:callback withValue:idfv];
    }];
}

#pragma mark - Android only

- (void)trackPlayStoreSubscription:(id)args {
}

- (void)verifyPlayStorePurchase:(id)args {
    [TiAdjustModuleDelegate call:[self callbackArgument:args atIndex:1] withValue:@{}];
}

- (void)verifyAndTrackPlayStorePurchase:(id)args {
    [TiAdjustModuleDelegate call:[self callbackArgument:args atIndex:1] withValue:@{}];
}

- (void)enablePlayStoreKidsComplianceInDelay:(id)args {
}

- (void)disablePlayStoreKidsComplianceInDelay:(id)args {
}

- (void)getGoogleAdId:(id)args {
    [TiAdjustModuleDelegate call:[self callbackArgument:args atIndex:0] withValue:@""];
}

- (void)getAmazonAdId:(id)args {
    [TiAdjustModuleDelegate call:[self callbackArgument:args atIndex:0] withValue:@""];
}

#pragma mark - Testing only

- (void)onResume:(id)args {
    [Adjust trackSubsessionStart];
}

- (void)onPause:(id)args {
    [Adjust trackSubsessionEnd];
}

- (void)setTestOptions:(id)args {
    NSDictionary *parameters = [self dictionaryArgument:args atIndex:0];
    NSMutableDictionary *testOptions = [NSMutableDictionary dictionary];
    NSString *testUrlOverwrite = [self stringValue:parameters[@"testUrlOverwrite"]];
    if (testUrlOverwrite != nil) {
        [testOptions setObject:testUrlOverwrite forKey:@"testUrlOverwrite"];
    }
    NSString *extraPath = [self stringValue:parameters[@"extraPath"]];
    if (extraPath != nil) {
        [testOptions setObject:extraPath forKey:@"extraPath"];
    }
    for (NSString *key in @[@"timerIntervalInMilliseconds",
                            @"timerStartInMilliseconds",
                            @"sessionIntervalInMilliseconds",
                            @"subsessionIntervalInMilliseconds"]) {
        NSNumber *value = [self numberValue:parameters[key]];
        if (value != nil) {
            [testOptions setObject:@([value intValue]) forKey:key];
        }
    }
    NSNumber *attStatus = [self numberValue:parameters[@"attStatus"]];
    if (attStatus != nil) {
        [testOptions setObject:@([attStatus intValue]) forKey:@"attStatusInt"];
    }
    NSString *idfa = [self stringValue:parameters[@"idfa"]];
    if (idfa != nil) {
        [testOptions setObject:idfa forKey:@"idfa"];
    }
    for (NSString *key in @[@"deleteState", @"teardown", @"noBackoffWait", @"adServicesFrameworkEnabled"]) {
        NSNumber *value = [self boolValue:parameters[key]];
        if (value != nil) {
            [testOptions setObject:value forKey:key];
        }
    }
    [Adjust setTestOptions:testOptions];
}

- (void)teardown:(id)args {
    self.adjustDelegate = nil;
}

#pragma mark - Helpers

- (ADJEvent *)eventFromDictionary:(NSDictionary *)parameters {
    NSString *eventToken = [self stringValue:parameters[@"eventToken"]];
    if (eventToken == nil) {
        return nil;
    }
    ADJEvent *adjustEvent = [[ADJEvent alloc] initWithEventToken:eventToken];
    NSNumber *revenue = [self numberValue:parameters[@"revenue"]];
    NSString *currency = [self stringValue:parameters[@"currency"]];
    if (revenue != nil && currency != nil) {
        [adjustEvent setRevenue:[revenue doubleValue] currency:currency];
    }
    NSString *deduplicationId = [self stringValue:parameters[@"deduplicationId"]];
    if (deduplicationId != nil) {
        [adjustEvent setDeduplicationId:deduplicationId];
    }
    NSString *callbackId = [self stringValue:parameters[@"callbackId"]];
    if (callbackId != nil) {
        [adjustEvent setCallbackId:callbackId];
    }
    NSString *transactionId = [self stringValue:parameters[@"transactionId"]];
    if (transactionId != nil) {
        [adjustEvent setTransactionId:transactionId];
    }
    NSString *productId = [self stringValue:parameters[@"productId"]];
    if (productId != nil) {
        [adjustEvent setProductId:productId];
    }
    NSArray *callbackParameters = [self arrayValue:parameters[@"callbackParameters"]];
    for (NSUInteger i = 0; i + 1 < callbackParameters.count; i += 2) {
        [adjustEvent addCallbackParameter:[self itemString:callbackParameters[i]]
                                    value:[self itemString:callbackParameters[i + 1]]];
    }
    NSArray *partnerParameters = [self arrayValue:parameters[@"partnerParameters"]];
    for (NSUInteger i = 0; i + 1 < partnerParameters.count; i += 2) {
        [adjustEvent addPartnerParameter:[self itemString:partnerParameters[i]]
                                   value:[self itemString:partnerParameters[i + 1]]];
    }
    return adjustEvent;
}

- (ADJDeeplink *)deeplinkFromDictionary:(NSDictionary *)parameters {
    NSString *deeplink = [self stringValue:parameters[@"deeplink"]];
    NSURL *deeplinkUrl = deeplink != nil ? [NSURL URLWithString:deeplink] : nil;
    if (deeplinkUrl == nil) {
        return nil;
    }
    ADJDeeplink *adjustDeeplink = [[ADJDeeplink alloc] initWithDeeplink:deeplinkUrl];
    NSString *referrer = [self stringValue:parameters[@"referrer"]];
    NSURL *referrerUrl = referrer != nil ? [NSURL URLWithString:referrer] : nil;
    if (referrerUrl != nil) {
        [adjustDeeplink setReferrer:referrerUrl];
    }
    return adjustDeeplink;
}

- (NSDictionary *)dictionaryFromVerificationResult:(ADJPurchaseVerificationResult *)verificationResult {
    if (verificationResult == nil) {
        return @{};
    }
    return @{
        @"verificationStatus": verificationResult.verificationStatus != nil ? verificationResult.verificationStatus : @"",
        @"code": [NSString stringWithFormat:@"%d", verificationResult.code],
        @"message": verificationResult.message != nil ? verificationResult.message : @""
    };
}

// Titanium hands methods which start with "set" the value itself (as a property setter),
// all other methods get the list of arguments.
- (id)argument:(id)args atIndex:(NSUInteger)index {
    if (![args isKindOfClass:[NSArray class]]) {
        return (index == 0 && ![args isKindOfClass:[NSNull class]]) ? args : nil;
    }
    if ([args count] <= index) {
        return nil;
    }
    id value = [args objectAtIndex:index];
    return [value isKindOfClass:[NSNull class]] ? nil : value;
}

- (NSDictionary *)dictionaryArgument:(id)args atIndex:(NSUInteger)index {
    return [self dictionaryValue:[self argument:args atIndex:index]];
}

- (KrollCallback *)callbackArgument:(id)args atIndex:(NSUInteger)index {
    return [self callbackValue:[self argument:args atIndex:index]];
}

- (NSDictionary *)dictionaryValue:(id)value {
    return [value isKindOfClass:[NSDictionary class]] ? value : nil;
}

- (NSArray *)arrayValue:(id)value {
    return [value isKindOfClass:[NSArray class]] ? value : nil;
}

- (KrollCallback *)callbackValue:(id)value {
    return [value isKindOfClass:[KrollCallback class]] ? value : nil;
}

- (NSString *)stringValue:(id)value {
    if (value == nil || [value isKindOfClass:[NSNull class]]) {
        return nil;
    }
    NSString *string = [value isKindOfClass:[NSString class]] ? value : [NSString stringWithFormat:@"%@", value];
    if (string.length == 0 || [string isEqualToString:@"null"] || [string isEqualToString:@"undefined"]) {
        return nil;
    }
    return string;
}

- (NSString *)stringOrEmpty:(id)value {
    NSString *string = [self stringValue:value];
    return string != nil ? string : @"";
}

// items of parameter lists, which keep their text as it is
- (NSString *)itemString:(id)value {
    if (value == nil || [value isKindOfClass:[NSNull class]]) {
        return @"";
    }
    return [value isKindOfClass:[NSString class]] ? value : [NSString stringWithFormat:@"%@", value];
}

- (NSNumber *)numberValue:(id)value {
    if ([value isKindOfClass:[NSNumber class]]) {
        return value;
    }
    NSString *string = [self stringValue:value];
    if (string == nil) {
        return nil;
    }
    NSDecimalNumber *number = [NSDecimalNumber decimalNumberWithString:string];
    return [number isEqualToNumber:[NSDecimalNumber notANumber]] ? nil : number;
}

- (NSNumber *)boolValue:(id)value {
    if ([value isKindOfClass:[NSNumber class]]) {
        return @([value boolValue]);
    }
    NSString *string = [self stringValue:value];
    if (string == nil) {
        return nil;
    }
    if ([[string lowercaseString] isEqualToString:@"true"]) {
        return @YES;
    }
    if ([[string lowercaseString] isEqualToString:@"false"]) {
        return @NO;
    }
    return nil;
}

- (BOOL)isTrue:(id)value {
    NSNumber *number = [self boolValue:value];
    return number != nil && [number boolValue];
}

- (BOOL)isFalse:(id)value {
    NSNumber *number = [self boolValue:value];
    return number != nil && ![number boolValue];
}

@end
