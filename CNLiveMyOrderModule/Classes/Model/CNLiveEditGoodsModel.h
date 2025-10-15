//
//  CNLiveEditGoodsModel.h
//  CNLiveMyOrder
//
//  Created by 殷巧娟 on 2019/6/13.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface CNLiveEditGoodsModel : NSObject
@property (nonatomic, strong) NSString *title;
@property (nonatomic, assign) NSInteger quantity;
@property (nonatomic, assign) CGFloat price;
@property (nonatomic, strong) NSString *goodsId;
@end

NS_ASSUME_NONNULL_END
