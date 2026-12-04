//
//  TiAdjustModuleDelegate.h
//  Adjust SDK
//
//  Created by Uglješa Erceg (@uerceg) on 18th May 2017.
//  Copyright © 2017-Present Adjust GmbH. All rights reserved.
//

#import <AdjustSdk/AdjustSdk.h>
#import "KrollCallback.h"

@interface TiAdjustModuleDelegate : NSObject<AdjustDelegate>

@property (nonatomic, strong) KrollCallback *attributionCallback;
@property (nonatomic, strong) KrollCallback *eventTrackingSucceededCallback;
@property (nonatomic, strong) KrollCallback *eventTrackingFailedCallback;
@property (nonatomic, strong) KrollCallback *sessionTrackingSucceededCallback;
@property (nonatomic, strong) KrollCallback *sessionTrackingFailedCallback;
@property (nonatomic, strong) KrollCallback *deferredDeeplinkCallback;
@property (nonatomic, strong) KrollCallback *skanUpdatedCallback;
@property (nonatomic, strong) KrollCallback *remoteTriggerCallback;
@property (nonatomic, strong) KrollCallback *thirdPartySharingSettingsChangedCallback;
@property (nonatomic, assign) BOOL isDeferredDeeplinkOpeningEnabled;

- (BOOL)hasAnyCallback;

+ (void)call:(KrollCallback *)callback withValue:(id)value;
+ (NSDictionary *)dictionaryFromAttribution:(ADJAttribution *)attribution;
+ (NSString *)jsonStringFromObject:(id)object;

@end
