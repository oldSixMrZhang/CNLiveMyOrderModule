//
//  CNLiveOrderListOrderItem.m
//  CNLiveMyOrder
//
//  Created by 殷巧娟 on 2019/6/13.
//

#import "CNLiveOrderListOrderItem.h"
#import "MJExtension.h"
#import "CNLiveBaseKit.h"
@interface CNLiveOrderListOrderItem ()
@property (nonatomic , assign) CGFloat height;
@end

@implementation CNLiveOrderListOrderItem
- (instancetype)init
    {
        if (self = [super init]) {
            [self loadModel];
        }
        return self;
    }
    
- (void)loadModel
    {
        [CNLiveOrderListOrderItem mj_setupObjectClassInArray:^NSDictionary *{
            return @{@"goodsInfo":[CNLiveEditGoodsModel class]};
        }];
    }
    
- (CGFloat)cellHeight {
    
    if (_height) {
        return _height;
    }
    
    NSInteger goodsCount = 0;
    if ([self.goodsInfo count] > 0) {
        goodsCount = [self.goodsInfo count];
    } else {
        goodsCount = 1;
    }
    
    //    _height = 44 + goodsCount*25+42 + 40 + 51 + 10;
    _height = 44*RATIO + goodsCount*80*RATIO + 42*RATIO + 5*RATIO + 51*RATIO + 10;
    
    return _height;
    
}
    
    @end

