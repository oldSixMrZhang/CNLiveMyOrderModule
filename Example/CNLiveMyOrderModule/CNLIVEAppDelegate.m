//
//  CNLIVEAppDelegate.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 11/14/2019.
//  Copyright (c) 2019 殷巧娟. All rights reserved.
//

#import "CNLIVEAppDelegate.h"
#import "CNLIVEViewController.h"
#import <CNLiveRequestBastKit/CNLiveNetworking.h>
#import "CNLiveEnvironment.h"
#import <DSCnliveShopSDK/DSCnliveShopSDK.h>
#import "CNNavigationController.h"
static NSString * uuid;
@implementation CNLIVEAppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
   self.window = [[UIWindow alloc]initWithFrame:[UIScreen mainScreen].bounds];
   self.window.backgroundColor = [UIColor whiteColor];
  CNLIVEViewController *vc = [[CNLIVEViewController alloc]init];
   CNNavigationController *nav =[[CNNavigationController alloc]initWithRootViewController:vc];
    nav.navigationBar.backgroundColor = [UIColor whiteColor];
   self.window.rootViewController = nav;
   [self.window makeKeyAndVisible];
    [self networkParamAction];
    return YES;
}
- (void)networkParamAction {
    
    
    NSMutableDictionary * mDict = [[NSMutableDictionary alloc] init];
    [mDict setValue:@"10511059" forKey:@"loginSid"];
    if (TestEnvironment) {
        [mDict setValue:@"com.cnlive.CNLiveNetAdd.debug"forKey:@"platform_id"];
    }else{
        [mDict setValue:@"com.cnlive.CNLiveNetAdd"forKey:@"platform_id"];
    }
    [mDict setValue:[self appUUIDString] forKey:@"uuid"];
    [mDict setValue:@"i" forKey:@"plat"];
    [mDict setValue:@"1.7.8.19.10.30.15"forKey:@"ver"];
    [mDict setObject:AppId forKey:@"appId"];
    [CNLiveNetworking setupDefaultParam:mDict];
    [CNLiveNetworking setupShowResult:NO];
    [CNLiveNetworking setupSignKey:APPKey];
    NSLog(@"打印appkey%@",APPKey);
    [CNLiveNetworking setAllowRequestDefaultArgument:YES];
    [CNLiveNetworking setResponseSerializerType:CNLiveResponseSerializerJSON];
    [[DSCnliveShopSDKManager sharedManager] loginUser:@"10511059"];
    [[DSCnliveShopSDKManager sharedManager]initWithAppId:AppId appKey:APPKey isDebug:TestEnvironment];
}
- (NSString *)appUUIDString
    {
        static dispatch_once_t onceToken;
        dispatch_once(&onceToken, ^{
            uuid = [[[[UIDevice currentDevice] identifierForVendor] UUIDString] stringByReplacingOccurrencesOfString:@"-" withString:@""];
        });
        return uuid;
    }

- (void)applicationWillResignActive:(UIApplication *)application
{
    
}

- (void)applicationDidEnterBackground:(UIApplication *)application
{
    // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
    // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
}

- (void)applicationWillEnterForeground:(UIApplication *)application
{
    // Called as part of the transition from the background to the inactive state; here you can undo many of the changes made on entering the background.
}

- (void)applicationDidBecomeActive:(UIApplication *)application
{
    // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
}

- (void)applicationWillTerminate:(UIApplication *)application
{
    // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
}

@end
