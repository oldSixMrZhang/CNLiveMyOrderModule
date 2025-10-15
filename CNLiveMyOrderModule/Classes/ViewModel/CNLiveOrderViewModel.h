//
//  CNLiveOrderViewModel.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/15.
//

#import <Foundation/Foundation.h>
@class CNLiveOrderList;
NS_ASSUME_NONNULL_BEGIN
@interface CNLiveOrderViewModel : NSObject

/// 获取订单列表
/// @param page 页数
/// @param success 成功
/// @param failure 失败
+ (void)requestDataWithPage:(NSInteger)page status:(NSInteger)status success:(void (^)(NSMutableArray *dataSource,BOOL isHaveNet))success failure:(void (^)(NSError *error))failure;

/// 获取订单详情
/// @param orderId 订单Id
/// @param success 成功
/// @param failure 失败
+ (void)requestOrderDetaielWithOrderId:(NSString *)orderId success:(void (^)(CNLiveOrderList *list))success failure:(void (^)(NSError *error))failure;


/// 评价
/// @param darenId 达人Id
/// @param orderId 订单Id
/// @param score 评分
/// @param comment 评论
/// @param images 选择的图片
/// @param success 成功
/// @param failure 失败
+ (void)uploadEvaluationwithDarenId:(NSString *)darenId orderId:(NSString *)orderId score:(NSInteger)score comment:(NSString *)comment images:(NSArray *)images success:(void (^)(NSString *success))success failure:(void (^)(NSError *error))failure;

/// 申请退款请求
/// @param page 页码
/// @param success 成功
/// @param failure 失败
+ (void)requestRefundDataWithPage:(NSInteger)page success:(void (^)(NSMutableArray *array, BOOL haveNext))success failure:(void (^)(NSError *error))failure;

/// 申请退款原因
/// @param success 成功
/// @param failure 失败
+ (void)requestRefundReason:(void(^)(NSMutableArray *array))success failure:(void (^)(NSError *error))failure;
@end

NS_ASSUME_NONNULL_END
