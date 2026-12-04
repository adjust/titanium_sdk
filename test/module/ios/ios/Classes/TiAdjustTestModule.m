//
//  TiAdjustTestModule.m
//  Adjust SDK
//
//  Created by Uglješa Erceg (@uerceg) on 30th July 2018.
//  Copyright © 2018-Present Adjust GmbH. All rights reserved.
//

#import "TiBase.h"
#import "TiHost.h"
#import "TiUtils.h"
#import "KrollCallback.h"
#import "TiAdjustTestModule.h"
#import <AdjustTestLibrary/ATLTestLibrary.h>

@interface TiAdjustTestModule () <AdjustCommandDelegate>

@property (nonatomic, assign) NSInteger order;
@property (nonatomic, strong) ATLTestLibrary *testLibrary;
@property (nonatomic, strong) KrollCallback *commandCallback;
@property (nonatomic, strong) NSMutableArray *selectedTests;
@property (nonatomic, strong) NSMutableArray *selectedTestDirs;

@end

@implementation TiAdjustTestModule

#pragma mark - Internal

// This is generated for your module, please do not change it
- (id)moduleGUID {
    return @"ba260430-69e1-4fd6-82e7-56e777b468dc";
}

// This is generated for your module, please do not change it
- (NSString *)moduleId {
    return @"ti.adjust.test";
}

#pragma mark - Lifecycle

- (void)startup {
    [super startup];
    self.selectedTests = [NSMutableArray array];
    self.selectedTestDirs = [NSMutableArray array];
}

#pragma mark - Public APIs

- (void)startTestSession:(id)args {
    NSString *baseUrl = [self argument:args atIndex:0];
    NSString *controlUrl = [self argument:args atIndex:1];
    NSString *clientSdk = [self argument:args atIndex:2];
    id callback = [self argument:args atIndex:3];
    self.commandCallback = [callback isKindOfClass:[KrollCallback class]] ? callback : nil;
    self.order = 0;
    self.testLibrary = [ATLTestLibrary testLibraryWithBaseUrl:baseUrl
                                                andControlUrl:controlUrl
                                           andCommandDelegate:self];
    for (NSString *test in self.selectedTests) {
        [self.testLibrary addTest:test];
    }
    for (NSString *testDir in self.selectedTestDirs) {
        [self.testLibrary addTestDirectory:testDir];
    }
    [self.testLibrary startTestSession:clientSdk];
}

- (void)addTest:(id)args {
    NSString *test = [self argument:args atIndex:0];
    if (test != nil) {
        [self.selectedTests addObject:test];
    }
}

- (void)addTestDirectory:(id)args {
    NSString *testDir = [self argument:args atIndex:0];
    if (testDir != nil) {
        [self.selectedTestDirs addObject:testDir];
    }
}

- (void)addInfoToSend:(id)args {
    NSString *key = [self argument:args atIndex:0];
    NSString *value = [self argument:args atIndex:1];
    if (key != nil) {
        [self.testLibrary addInfoToSend:key value:value];
    }
}

- (void)sendInfoToServer:(id)args {
    [self.testLibrary sendInfoToServer:[self argument:args atIndex:0]];
}

- (void)setTestConnectionOptions:(id)args {
    // only needed on Android
}

#pragma mark - AdjustCommandDelegate

// Commands from the test server can arrive out of order on the JavaScript side,
// so each one gets a sequence number which the command executor schedules by.
- (void)executeCommandRawJson:(NSString *)json {
    NSData *data = [json dataUsingEncoding:NSUTF8StringEncoding];
    NSMutableDictionary *command = [NSJSONSerialization JSONObjectWithData:data
                                                                   options:NSJSONReadingMutableContainers
                                                                     error:nil];
    if (![command isKindOfClass:[NSMutableDictionary class]]) {
        return;
    }
    @synchronized (self) {
        [command setObject:@(self.order) forKey:@"order"];
        self.order += 1;
    }
    NSData *commandData = [NSJSONSerialization dataWithJSONObject:command options:0 error:nil];
    NSString *commandJson = [[NSString alloc] initWithData:commandData encoding:NSUTF8StringEncoding];
    KrollCallback *callback = self.commandCallback;
    if (callback == nil || commandJson == nil) {
        return;
    }
    dispatch_async(dispatch_get_main_queue(), ^{
        [callback call:@[commandJson] thisObject:nil];
    });
}

#pragma mark - Helpers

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
    if ([value isKindOfClass:[NSNull class]]) {
        return nil;
    }
    return value;
}

@end
