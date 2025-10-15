//
//  CNLiveOrderList.h
//  CNLiveMyOrder
//
//  Created by 殷巧娟 on 2019/6/13.
//

#import <Foundation/Foundation.h>
#import "CNLiveOrderListIconBean.h"
#import "CNLiveOrderListOrderItem.h"
#import "CNLiveOrderContactItem.h"
#import "CNLiveOrderRefundItem.h"
#import "CNLiveDefaultAddressItem.h"
NS_ASSUME_NONNULL_BEGIN

@interface CNLiveOrderList : NSObject
@property (nonatomic ,strong) CNLiveOrderListIconBean   *iconBean;      //达人信息
@property (nonatomic ,strong) CNLiveOrderListOrderItem  *orderItem;     //订单内容
@property (nonatomic ,strong) CNLiveOrderRefundItem     *refundMsg;     //退款详情
@property (nonatomic ,strong) CNLiveOrderContactItem    *contactMsg;    //收货人信息
@property (nonatomic ,strong) CNLiveDefaultAddressItem  *defaultContactMsg;    //默认收货地址
@end

NS_ASSUME_NONNULL_END
