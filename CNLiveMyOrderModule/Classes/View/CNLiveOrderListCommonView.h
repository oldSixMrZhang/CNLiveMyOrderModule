//
//  CNLiveOrderListCommonView.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/15.
//

#import <UIKit/UIKit.h>
@class CNLiveOrderList;
NS_ASSUME_NONNULL_BEGIN

@interface CNLiveOrderListCommonView : UIView
//订单状态 0-全部，1-代付款，2-待收货，3-待评价，4-全部退款 ,5退款中
- (instancetype)initWithFrame:(CGRect)frame orderStatus:(NSInteger)status;
//刷新数据
- (void)refreshData:(NSInteger)status;
@property (nonatomic, copy) void (^orderDetaielCellDidSelectedBlock) (NSIndexPath *indexPath,NSString *orderId); //cell被选中
@property (nonatomic, copy) void (^evaluateOrderBlock)(CNLiveOrderList *orderModel); //评价订单跳转
@property (nonatomic, copy) void (^contactUserBlock) (BOOL isPop); //联系达人跳转
@property (nonatomic, copy) void (^applyForRefundBlock)(CNLiveOrderList *orderList); //申请退款
@property (nonatomic, copy) void (^refundDetailBlock)(NSString *orderId); //退款详情
@end

NS_ASSUME_NONNULL_END
