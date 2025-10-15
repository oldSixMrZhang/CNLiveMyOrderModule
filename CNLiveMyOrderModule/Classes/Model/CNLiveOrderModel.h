//
//  CNLiveOrderModel.h
//  CNLiveMyOrder
//
//  Created by 殷巧娟 on 2019/6/13.
//

#import <Foundation/Foundation.h>
#import "CNLiveOrderList.h"
NS_ASSUME_NONNULL_BEGIN
@interface CNLiveOrderModel : NSObject
@property (nonatomic ,assign) NSInteger total;//
@property (nonatomic ,assign) NSInteger pageNo;//
@property (nonatomic ,assign) NSInteger pageSize;//
@property (nonatomic ,assign) NSInteger current;//
@property (nonatomic ,assign) NSInteger totalPage;//
@property (nonatomic ,assign) BOOL last;//
@property (nonatomic ,assign) BOOL hasPrev;//
@property (nonatomic ,assign) BOOL hasNext;//
@property (nonatomic ,assign) BOOL first;//
@property (nonatomic ,strong) NSArray <CNLiveOrderList *>* orderList;//订单列表
@end

NS_ASSUME_NONNULL_END
