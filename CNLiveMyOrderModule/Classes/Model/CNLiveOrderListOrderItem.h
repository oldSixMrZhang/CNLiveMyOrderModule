//
//  CNLiveOrderListOrderItem.h
//  CNLiveMyOrder
//
//  Created by 殷巧娟 on 2019/6/13.
//

#import <Foundation/Foundation.h>
#import "CNLiveEditGoodsModel.h"
NS_ASSUME_NONNULL_BEGIN
@interface CNLiveOrderListOrderItem : NSObject
@property (nonatomic ,copy) NSString *transactionId;    //后台内部流水号
@property (nonatomic ,copy) NSString *serviceImage;     //
@property (nonatomic ,copy) NSString *nickName;         //昵称
@property (nonatomic ,copy) NSString *categoryName;     //服务名称
@property (nonatomic ,copy) NSString *confirmTime;      //确认时间
@property (nonatomic ,copy) NSString *createTime;       //生成时间
@property (nonatomic ,copy) NSString *deliveryTime;     //发货时间
@property (nonatomic ,copy) NSString *payTime;          //支付时间
@property (nonatomic ,copy) NSString *takeDeliveryTime; //收货时间
@property (nonatomic ,copy) NSString *title;            //标题
@property (nonatomic ,copy) NSString *distributionContent;  //配送方式名称
@property (nonatomic ,copy) NSString *distributionType;     //配送方式Id
@property (nonatomic ,copy) NSString *category;         //服务类别Id
@property (nonatomic ,copy) NSString *orderId;          //流水号
@property (nonatomic ,copy) NSString *orderType;          //订单类型 0.普通订单 1.二维码订单  3.d金色飞鹰
@property (nonatomic ,copy) NSString *note;             //
@property (nonatomic ,assign) NSInteger countdown;      //倒计时
@property (nonatomic ,assign) NSInteger status;         //状态
@property (nonatomic ,assign) float fee;                //服务费
@property (nonatomic ,assign) float price;              //单价
@property (nonatomic ,assign) float freight;            //运费
@property (nonatomic ,assign) NSInteger quantity;       //数量
@property (nonatomic ,assign) CGFloat totalPrice;         //实际支付金额
@property (nonatomic ,assign) CGFloat goodsTotalPrice;    //商品总价
@property (nonatomic ,assign) BOOL commentable;         //是否已经评论
@property (nonatomic ,assign) BOOL refundable;          //可否退款
@property (nonatomic ,strong) NSArray <CNLiveEditGoodsModel *>* goodsInfo; //商品列表
    
    //获取订单列表页cellHeight
- (CGFloat)cellHeight;
    
@end

NS_ASSUME_NONNULL_END
