//
//  CNLiveOrderModel.m
//  CNLiveMyOrder
//
//  Created by 殷巧娟 on 2019/6/13.
//


#import "CNLiveOrderModel.h"
#import "MJExtension.h"
@implementation CNLiveOrderModel
- (instancetype)init
{
    if (self = [super init]) {
        [self loadModel];
    }
    return self;
}
    
- (void)loadModel
{
    [CNLiveOrderModel mj_setupObjectClassInArray:^NSDictionary *{
        return @{@"orderList":[CNLiveOrderList class]};
    }];
}
@end
