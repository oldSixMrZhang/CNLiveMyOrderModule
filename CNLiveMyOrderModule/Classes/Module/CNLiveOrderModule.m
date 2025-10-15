//
//  CNLiveOrderModule.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/16.
//

#import "CNLiveOrderModule.h"
#import "BeeHive.h"
@BeeHiveMod(CNLiveOrderModule)

@interface CNLiveOrderModule ()<BHModuleProtocol>

@end
@implementation CNLiveOrderModule

- (void)modSetUp:(BHContext *)context {
    NSLog(@"modSetUp");
}
- (void)modInit:(BHContext *)context {
    NSLog(@"modInit");
}
@end
