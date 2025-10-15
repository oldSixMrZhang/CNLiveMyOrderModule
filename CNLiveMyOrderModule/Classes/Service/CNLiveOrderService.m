//
//  CNLiveOrderService.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/16.
//

#import "CNLiveOrderService.h"
#import "CNLiveOrderServiceProtocol.h"
#import "CNLiveMyOrderController.h"
#import "CNLiveRefundController.h"
#import <CNLiveBeeHive/BeeHive.h>
#import <UIKit/UIKit.h>
#import <DSCnliveShopSDK/DSAddressViewController.h>//收货地址
#import <DSCnliveShopSDK/DSOMyGivingGiftsListViewController.h>
@interface CNLiveOrderService ()<CNLiveOrderServiceProtocol>
@end

@BeeHiveService(CNLiveOrderServiceProtocol,CNLiveOrderService)
@implementation CNLiveOrderService
#pragma mark - 获取我的订单控制器
- (UIViewController *)getOrderViewController {
    CNLiveMyOrderController *orderVc = [[CNLiveMyOrderController alloc]init];
    return orderVc;
}
#pragma mark -跳转到订单页面
- (void)pushToOrderViewController:(NSInteger)index {
    CNLiveMyOrderController *orderVc = [[CNLiveMyOrderController alloc]init];
    orderVc.status = index;
//    [orderVc getOrderType:index];
    [[self navigationViewController]pushViewController:orderVc animated:YES];
}
#pragma mark - 获取售后控制器
- (UIViewController *)getRefundViewController {
    CNLiveRefundController *refundVc = [[CNLiveRefundController alloc]init];
    return refundVc;
}
#pragma mark - 跳转到售后页面
- (void)pushToRefundViewController:(NSInteger)index {
    CNLiveRefundController *refundVc = [[CNLiveRefundController alloc]init];
    [[self navigationViewController]pushViewController:refundVc animated:YES];
}
#pragma mark -获取地址页面
- (UIViewController *)getAddressViewController {
    DSAddressViewController *addressVc = [[DSAddressViewController alloc]init];
    return addressVc;
}
#pragma mark - 跳转到我的地址
- (void)pushToAddressViewController {
    DSAddressViewController *addressVc = [[DSAddressViewController alloc]init];
    [[self navigationViewController]pushViewController:addressVc animated:YES];
}
#pragma mark - 获取我的礼盒
- (UIViewController *)getGiftBoxViewController {
    DSOMyGivingGiftsListViewController *giftVc = [[DSOMyGivingGiftsListViewController alloc]init];
    return giftVc;
}
#pragma mark - 跳转到我的礼盒
- (void)pushToGiftBoxViewController{
    DSOMyGivingGiftsListViewController *giftVc = [[DSOMyGivingGiftsListViewController alloc]init];
    [[self navigationViewController]pushViewController:giftVc animated:YES];
}
#pragma mark -获取当前导航栏
- (UINavigationController *)navigationViewController {

    UIWindow *window = [UIApplication sharedApplication].keyWindow;

    if ([window.rootViewController isKindOfClass:[UINavigationController class]]) {

        return (UINavigationController *)window.rootViewController;

    } else if ([window.rootViewController isKindOfClass:[UITabBarController class]]) {

        UIViewController *selectVc = [((UITabBarController *)window.rootViewController)selectedViewController];

        if ([selectVc isKindOfClass:[UINavigationController class]]) {

            return (UINavigationController *)selectVc;

        }

    }

    return nil;

}
@end
