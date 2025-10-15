//
//  CNLiveOrderEventHandle.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/18.
//

#import "CNLiveOrderEventHandle.h"
#import "CNLiveOrderListOrderItem.h"
#import "QMUIKit.h"
#import "MJExtension.h"
#import <DSCnliveShopSDK/DSCnliveShopSDK.h>
#import <CNLiveRequestBastKit/CNLiveNetworking.h>
#import "CNLiveEnvironment.h"
#import "CNUserInfoManager.h"
#import "CNLiveOrderList.h"
#import "CNLiveAdminAddressModel.h"
@implementation CNLiveOrderEventHandle
#pragma mark -提交订单
+ (void)submitOrder:(CNLiveOrderList *)orderList address:(DSAddressModel *)model superView:(UIView *)view complete:(void (^)(BOOL))complete {
     [QMUITips showLoadingInView:view];
    CNLiveOrderListOrderItem *orderItem = orderList.orderItem;
    NSMutableArray *jsonArr = [[NSMutableArray alloc] init];
    for (CNLiveEditGoodsModel *goodsModel in orderList.orderItem.goodsInfo) {
        
        NSDictionary *goodsDic = @{@"price":[NSString stringWithFormat:@"%.2f",goodsModel.price],
                                   @"title":goodsModel.title,
                                   @"quantity":[NSString stringWithFormat:@"%ld",goodsModel.quantity],
                                   @"goodsId":@""
                                   };
        [jsonArr addObject:goodsDic];
    }
    NSString *jsonStr = [jsonArr mj_JSONString];
    NSDictionary *param = @{@"orderId":orderItem.orderId,
                            @"category":orderItem.category,
                            @"fee":[NSString stringWithFormat:@"%.2f", orderItem.fee],
                            @"freight":[NSString stringWithFormat:@"%.2f", orderItem.freight],
                            @"contactName":model.name,
                            @"contactPhone":model.phone,
                            @"contactAddress":model.address,
                            @"goodsInfo":jsonStr
                            };
    [CNLiveNetworking requestNetworkWithMethod:CNLiveRequestMethodPOST URLString:CNOrderModifyUrl Param:param CacheType:CNLiveNetworkCacheTypeNetworkOnly CompletionBlock:^(NSURLSessionTask *requestTask, id responseObject, NSError *error) {
        [QMUITips hideAllToastInView:view animated:YES];
        if (!error) {
            [QMUITips showSucceed:@"提交成功" inView:view hideAfterDelay:1.5];
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                if (complete) {
                    complete(YES);
                }
            });
            
        } else {
            [QMUITips showError:error.localizedDescription inView:view hideAfterDelay:1.5];
        }
    }];
    

}
#pragma mark -删除订单
+ (void)deleteOrder:(CNLiveOrderList *)orderList itemId:(NSString *)itemId superView:(UIView *)view complete:(void (^)(BOOL))complete {
    [QMUITips showLoadingInView:view];
    
    CNLiveOrderListOrderItem *orderItem = orderList.orderItem;
    
    NSDictionary *param = @{@"appId":AppId,
                            @"plat":@"i",
                            @"sid":@"10511059",
                            @"orderId":orderItem.orderId ?: @""
                            };
    
    NSMutableDictionary *newParam = [[NSMutableDictionary alloc] initWithDictionary:param];
    if (itemId) {
        [newParam setObject:itemId forKey:@"itemId"];
    }
    [CNLiveNetworking requestNetworkWithMethod:CNLiveRequestMethodPOST URLString:CNDeleteOrderUrl Param:param CacheType:CNLiveNetworkCacheTypeNetworkOnly CompletionBlock:^(NSURLSessionTask *requestTask, id responseObject, NSError *error) {
        if (error) {
            [QMUITips showError:error.localizedDescription inView:view hideAfterDelay:1.5];
            //            [QMUITips showError:@"删除失败" inView:view hideAfterDelay:1.5];
            if (complete) {
                complete(NO);
            }
        } else {
            
            [QMUITips showSucceed:@"删除成功" inView:view hideAfterDelay:1.5];
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                if (complete) {
                    complete(YES);
                }
            });
        }
    }];
}
#pragma mark - 催单
+ (void)reminderOrder:(CNLiveOrderList *)orderList superView:(UIView *)view complete:(void (^)(NSString *))complete {
    [QMUITips showLoadingInView:view];
    CNLiveOrderListOrderItem *orderItem = orderList.orderItem;
    CNLiveOrderListIconBean *user = orderList.iconBean;
    NSDictionary *param = @{@"appId":AppId,
                            @"plat":@"i",
                            @"sid":@"10511059",
//                            @"nickName":CNUserShareModel.nickname ?: @"",
                             @"nickName":@"胖成球的丸子哥",
                            @"darenId":user.userId ?: @"",
                            @"orderId":orderItem.orderId ?: @""
                            };
#ifdef Environment_ON
#else
    param = @{@"appId":AppId,
              @"plat":@"i",
              @"test":@"0",
              @"sid":@"10511059",
//              @"nickName":CNUserShareModel.nickname ?: @"",
              @"nickName":@"胖成球的丸子哥",
              @"darenId":user.userId ?: @"",
              @"orderId":orderItem.orderId ?: @""
              };
#endif
    
    [CNLiveNetworking setupShowDataResult:NO];
    [CNLiveNetworking setAllowRequestDefaultArgument:YES];
    [CNLiveNetworking requestNetworkWithMethod:CNLiveRequestMethodPOST URLString:CNRemindOrderUrl Param:param CacheType:CNLiveNetworkCacheTypeNetworkOnly CompletionBlock:^(NSURLSessionTask *requestTask, id responseObject, NSError *error) {
        
        [QMUITips hideAllTipsInView:view];
        NSDictionary *data = [responseObject objectForKey:@"data"];
        NSString *errMessage =[responseObject objectForKey:@"errorMessage"];
        NSString *errorCode = [NSString stringWithFormat:@"%@",[responseObject objectForKey:@"errorCode"]];
        if (error) {
            if ((orderItem.status == 5 || orderItem.status == 10) && error.code == 45000) {
                
                if (complete) {
                    complete(@"已经多次提醒达人发货");
                }
            } else if (orderItem.status == 6) {
                if (complete) {
                    complete(@"您的订单目前处于正常配送中，请耐心等待，保持电话畅通，感谢您的谅解与支持");
                }
            } else {
                if (complete) {
                    complete(error.domain);
                }
            }
            
        } else {
//            if ([errorCode isEqualToString:@"0"]) {
                if (complete) {
                    complete(@"催单成功");
                }
//            }
        }
    }];
}
#pragma mark -联系达人
+ (void)contactUser:(CNLiveOrderList *)orderList pop:(BOOL)pop jumpBlock:(void (^)(BOOL))jumpBlock {
    if (pop) {
        if (jumpBlock) {
            jumpBlock (YES);
        }
        return;
    }
    CNLiveOrderListIconBean *user = orderList.iconBean;
#pragma mark - TODO 这个地方需要聊天
//    IMAUser *imUser = [[IMAUser alloc] initWith:user.userId nikeName:user.nickName icon:user.image];
//    CNChatViewController *chatVC = [[CNChatViewController alloc] initWithUser:imUser];
//    chatVC.isDaren = YES;
    if (jumpBlock) {
        jumpBlock(NO);
    }
}
#pragma mark -退款详情
+ (void)refundDetail:(CNLiveOrderList *)orderList jumpBlock:(void (^)(NSString * _Nonnull))jumpBlock {
        CNLiveOrderListOrderItem *item = orderList.orderItem;
    if (jumpBlock) {
        jumpBlock(item.orderId);
    }
}
#pragma mark -订单详情
+ (void)orderDetail:(CNLiveOrderList *)orderList orderBlock:(void (^)(NSString * _Nonnull))orderBlock{
    CNLiveOrderListOrderItem *item = orderList.orderItem;
    
    if (orderBlock) {
        orderBlock(item.orderId);
    }
}
#pragma mark -申请退款
+ (void)applyForRefund:(CNLiveOrderList *)orderList jumpBlock:(void (^)(CNLiveOrderList * _Nonnull))jumpBlock {
    if (jumpBlock) {
        jumpBlock (orderList);
    }
}
#pragma mark -确认退货
+ (void)confirmRecv:(CNLiveOrderList *)orderList itemId:(NSString *)itemId superView:(UIView *)view complete:(void (^)(BOOL))complete {
     [QMUITips showLoadingInView:view];
     CNLiveOrderListOrderItem *orderItem = orderList.orderItem;
    NSDictionary *param = @{@"appId":AppId,
                            @"plat":@"i",
                            @"sid":@"10511059",
                            @"orderId":orderItem.orderId ?: @""
                            };
    NSMutableDictionary *newParam = [[NSMutableDictionary alloc] initWithDictionary:param];
    if (itemId) {
        [newParam setObject:itemId forKey:@"itemId"];
    }
    [CNLiveNetworking requestNetworkWithMethod:CNLiveRequestMethodPOST URLString:CNConfirmRecvUrl Param:param CacheType:CNLiveNetworkCacheTypeNetworkOnly CompletionBlock:^(NSURLSessionTask *requestTask, id responseObject, NSError *error) {
        [QMUITips hideAllToastInView:view animated:YES];
        
        if (!error) {
            [QMUITips showSucceed:@"确认收货成功" inView:view hideAfterDelay:1.5];
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                if (complete) {
                    complete(YES);
                }
            });
            
        } else {
            [QMUITips showError:error.localizedDescription inView:view hideAfterDelay:1.5];
            if (complete) {
                complete(NO);
            }
        }
    }];
}
#pragma mark - 取消订单
+ (void)cancelOrder:(CNLiveOrderList *)orderList superView:(UIView *)view complete:(void (^)(BOOL))complete {
     [QMUITips showLoadingInView:view];
    CNLiveOrderListOrderItem *orderItem = orderList.orderItem;
    NSDictionary *param = @{@"appId":AppId,
                            @"plat":@"i",
                            @"sid":@"10511059",
                            @"orderId":orderItem.orderId ?: @""
                            };
    [CNLiveNetworking requestNetworkWithMethod:CNLiveRequestMethodPOST URLString:CNOrderCancelUrl Param:param CacheType:CNLiveNetworkCacheTypeNetworkOnly CompletionBlock:^(NSURLSessionTask *requestTask, id responseObject, NSError *error) {
        [QMUITips hideAllToastInView:view animated:YES];
        if (error) {
            [QMUITips showError:error.localizedDescription inView:view hideAfterDelay:1.5];
            if (complete) {
                complete(NO);
            }
        } else {
            [QMUITips showSucceed:@"取消成功" inView:view hideAfterDelay:1.5];
            if (complete) {
                complete(YES);
            }
        }
    }];
}
#pragma mark - 订单信息有误
+ (void)orderError:(CNLiveOrderList *)orderList superView:(UIView *)view complete:(void (^)(BOOL))complete {
    [QMUITips showLoadingInView:view];
    CNLiveOrderListOrderItem *orderItem = orderList.orderItem;
    NSDictionary *param = @{@"appId":AppId,
                            @"plat":@"i",
                            @"sid":@"10511059",
                            @"orderId":orderItem.orderId ?: @""
                            };
    [CNLiveNetworking requestNetworkWithMethod:CNLiveRequestMethodPOST URLString:CNOrderErrorUrl Param:param CacheType:CNLiveNetworkCacheTypeNetworkOnly CompletionBlock:^(NSURLSessionTask *requestTask, id responseObject, NSError *error) {
         [QMUITips hideAllToastInView:view animated:YES];
        if (!error) {
            
            if (complete) {
                complete(YES);
            }
            
        } else {
            [QMUITips showError:error.localizedDescription inView:view hideAfterDelay:1.5];
            if (complete) {
                complete(NO);
            }
        }
    }];
}
#pragma mark -确认订单
+ (void)confirmOrder:(CNLiveOrderList *)orderList superView:(UIView *)view complete:(void (^)(BOOL))complete {
    [QMUITips showLoadingInView:view];
    CNLiveOrderListOrderItem *orderItem = orderList.orderItem;
    NSDictionary *param = @{@"appId":AppId,
                            @"plat":@"i",
                            @"sid":@"10511059",
                            @"orderId":orderItem.orderId
                            };
    [CNLiveNetworking requestNetworkWithMethod:CNLiveRequestMethodPOST URLString:CNOrderConfirmUrl Param:param CacheType:CNLiveNetworkCacheTypeNetworkOnly CompletionBlock:^(NSURLSessionTask *requestTask, id responseObject, NSError *error) {
        [QMUITips hideAllToastInView:view animated:YES];
        if (!error) {
            if (complete) {
                complete(YES);
            }
        } else {
            [QMUITips showError:error.localizedDescription inView:view hideAfterDelay:1.5];
            if (complete) {
                complete(NO);
            }
        }
    }];
}
#pragma mark -评价订单
+ (void)evaluateOrder:(CNLiveOrderList *)orderList jumpBlock:(void (^)(CNLiveOrderList * _Nonnull))jumpBlock {
    if (jumpBlock) {
        jumpBlock(orderList);
    }
}
#pragma mark -跳转达人主页
+ (void)darenHome:(CNLiveOrderList *)orderList jumpBlock:(void (^)(NSString * _Nonnull))jumpBlock {
    CNLiveOrderListIconBean *user = orderList.iconBean;
    NSString *userId = user.userId;
    if (jumpBlock) {
        jumpBlock (userId);
    }
}
#pragma mark -去支付
+ (void)pay:(CNLiveOrderList *)orderList payBlock:(PayBlock)block {
    
}

@end
