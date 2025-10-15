//
//  CNLiveMineOrderItem.m
//  CNLiveMyOrder
//
//  Created by 殷巧娟 on 2019/6/13.
//

#import "CNLiveMineOrderItem.h"

@implementation CNLiveMineOrderItem
    
    @end

@implementation CNLiveMineOrderButtonItem
    
+ (CNLiveMineOrderButtonItem *)title:(NSString *)title type:(CNLiveMineOrderButtonType)type tag:(CNLiveMineOrderButtonItemType)tag {
    CNLiveMineOrderButtonItem *item = [[CNLiveMineOrderButtonItem alloc] init];
    item.title = title;
    item.type = type;
    item.tag = tag;
    return item;
}
@end

