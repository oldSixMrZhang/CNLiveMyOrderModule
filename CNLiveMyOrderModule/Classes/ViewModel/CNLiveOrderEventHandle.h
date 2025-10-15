//
//  CNLiveOrderEventHandle.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/18.
//

#import <Foundation/Foundation.h>
@class CNLiveOrderList;
@class CNLiveAdminAddressModel;
NS_ASSUME_NONNULL_BEGIN
typedef void(^PayBlock)(int code);
@interface CNLiveOrderEventHandle : NSObject
/**
*  提交订单
*/
+ (void)submitOrder:(CNLiveOrderList *)orderList address:(CNLiveAdminAddressModel *)model superView:(UIView *)view complete:(void(^)(BOOL ret))complete;
/**
 *  删除订单
 */
+ (void)deleteOrder:(CNLiveOrderList *)orderList itemId:(NSString *)itemId superView:(UIView *)view complete:(void(^)(BOOL ret))complete;
/**
 *  催单
 */
+ (void)reminderOrder:(CNLiveOrderList *)orderList superView:(UIView *)view complete:(void(^)(NSString *msg))complete;
/**
 *  联系达人
 */
+ (void)contactUser:(CNLiveOrderList *)orderList pop:(BOOL)pop jumpBlock:(void(^)(BOOL isPop))jumpBlock;
/**
 *  退款详情
 */
+ (void)refundDetail:(CNLiveOrderList *)orderList jumpBlock:(void(^)(NSString *orderId))jumpBlock;
/**
 *  订单详情
 */
+ (void)orderDetail:(CNLiveOrderList *)orderList orderBlock:(void (^)(NSString *orderId))orderBlock;
/**
 *  订单详情
 */
// + (void)orderDetailByOrderId:(NSString *)orderId;
/**
 *  申请退款
 */
+ (void)applyForRefund:(CNLiveOrderList *)orderList jumpBlock:(void (^)(CNLiveOrderList *orderList))jumpBlock;
/**
 *  确认收货
 */
+ (void)confirmRecv:(CNLiveOrderList *)orderList itemId:(NSString *)itemId superView:(UIView *)view complete:(void(^)(BOOL ret))complete;
/**
 *  取消订单
 */
+ (void)cancelOrder:(CNLiveOrderList *)orderList superView:(UIView *)view complete:(void(^)(BOOL ret))complete;
/**
 *  订单有误
 */
+ (void)orderError:(CNLiveOrderList *)orderList superView:(UIView *)view complete:(void(^)(BOOL ret))complete;
/**
 *  确认订单
 */
+ (void)confirmOrder:(CNLiveOrderList *)orderList superView:(UIView *)view complete:(void(^)(BOOL ret))complete;
/**
 *  评价订单
 */
+ (void)evaluateOrder:(CNLiveOrderList *)orderList jumpBlock:(void (^)(CNLiveOrderList *orderList))jumpBlock;
/**
 *  达人主页
 */
+ (void)darenHome:(CNLiveOrderList *)orderList jumpBlock:(void (^)(NSString *userId))jumpBlock;

/**
 *  去支付
 */
+ (void)pay:(CNLiveOrderList *)orderList payBlock:(PayBlock)block;
@end

NS_ASSUME_NONNULL_END
