//
//  CNLiveOrderDetailController.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/20.
//

#import <CNLiveCommonClass/CNLiveCommonClass.h>

NS_ASSUME_NONNULL_BEGIN

@interface CNLiveOrderDetailController : CNCommonViewController
@property (nonatomic, strong) NSString *orderId;    //订单ID
@property (nonatomic, assign) BOOL fromChat;        //是否从聊天页面跳转至订单详情页，yes:是 点击联系达人后pop至chat页面，否则push
@property (nonatomic, strong) NSString *itemId;     //确认收货和删除订单时使用，只有从订单管家页面跳转至订单详情页面时传itemId
@end

NS_ASSUME_NONNULL_END
