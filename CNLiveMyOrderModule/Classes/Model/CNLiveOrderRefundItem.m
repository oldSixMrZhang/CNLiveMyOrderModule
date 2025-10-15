//
//  CNLiveOrderRefundItem.m
//  CNLiveMyOrder
//
//  Created by 殷巧娟 on 2019/6/13.
//

#import "CNLiveOrderRefundItem.h"
#import "MJExtension.h"
@implementation CNLiveOrderRefundItem
- (instancetype)init
{
    if (self = [super init]) {
        [self loadModel];
    }
    return self;
}
    
- (void)loadModel
{
    [CNLiveOrderRefundItem mj_setupObjectClassInArray:^NSDictionary *{
        return @{@"imgPathArray":[CNLiveRefundImgPathItem class]};
    }];
}
@end
