//
//  CNLiveOrderRefundItem.h
//  CNLiveMyOrder
//
//  Created by 殷巧娟 on 2019/6/13.
//

#import <Foundation/Foundation.h>
#import "CNLiveRefundImgPathItem.h"
NS_ASSUME_NONNULL_BEGIN
@interface CNLiveOrderRefundItem : NSObject
@property (nonatomic ,copy) NSString *note;                 //备注
@property (nonatomic ,copy) NSString *payType;              //类型，微信还是支付宝
@property (nonatomic ,copy) NSString *refundTime;           //退款完成时间
@property (nonatomic ,copy) NSString *sellerAcceptTime;     //达人受理时间
@property (nonatomic ,copy) NSString *platAcceptTime;       //平台受理时间
@property (nonatomic ,copy) NSString *applyTime;            //申请退款时间
@property (nonatomic ,copy) NSString *cause;                //退款原因
@property (nonatomic ,assign) float refundSum;          //退款金额
@property (nonatomic ,copy) NSString *reasonForRefusal;     //拒绝退款原因
@property (nonatomic ,strong) NSArray <CNLiveRefundImgPathItem *>*             imgPathArray;//图片URL数组
    
@end

NS_ASSUME_NONNULL_END
