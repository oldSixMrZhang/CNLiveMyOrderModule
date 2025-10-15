//
//  CNLiveMineOrderView.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/18.
//

#import <UIKit/UIKit.h>
#import "CNLiveMineOrderItem.h"
@class CNLiveMineOrderItem;
@class DSAddressModel;
@class CNLiveSelectRefundButton;
@class SDAnimatedImageView;
@class CNLiveOrderList;
NS_ASSUME_NONNULL_BEGIN

@interface CNLiveMineOrderView : UIView
    @property (nonatomic, strong) CNLiveMineOrderItem *item;
- (void)setTitle:(NSString *)title;
    @end
/**
 *  头像view
 */
typedef void(^DarenHomeBlock)(CNLiveOrderList *list);
@interface CNLiveIconView : UIView
@property (nonatomic, strong) CNLiveOrderList *list;
@property (nonatomic, assign) BOOL smallIcon;
@property (nonatomic, copy) DarenHomeBlock darenHomeBlock;
    
- (void)setStatusLabText:(NSString *)text;
@end
/**
 *  订单内容view
 */
@interface CNLiveKindView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
    
@end
/**
 *  服务内容view
 */
@interface CNLiveServiceTypeView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
    
@end

/**
 *  服务费view / 总价
 */
@interface CNLiveOrderNormalView : UIView
    
@property (nonatomic, assign) BOOL isFee;
@property (nonatomic, strong) CNLiveOrderList *list;
    
- (void)setTitle:(NSString *)title subTitle:(NSString *)subTitle;
@end
/**
 *  总价view
 */
@interface CNLiveTotalView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
@end
/**
 *  实付金额view
 */
@interface CNLiveActuallyPaidView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
    
@end
/**
 *  收货地址view
 */
@protocol CNLiveAddressViewDelegate <NSObject>
    
- (void)selectedAddressComplete;
    
@end
@interface CNLiveAddressView : UIView
@property (nonatomic, strong) CNLiveOrderList *list;
@property (nonatomic, assign) BOOL allowEdit;
@property (nonatomic, assign) id<CNLiveAddressViewDelegate> delegate;
@property (nonatomic, strong) DSAddressModel *addressModel;
    
/**
    更新首选地址
    @param address 地址
*/
- (void)updateFirstAddress:(id)address;
    
@end
/**
 *  功能按钮view
 */

typedef void(^CNOrderFuncViewBlock)(CNLiveMineOrderButtonItemType tag);
@interface CNLiveFuncView : UIView
@property (nonatomic, strong) NSArray<CNLiveMineOrderButtonItem *> *funcItems;
@property (nonatomic, strong) CNOrderFuncViewBlock funcBlock;
@end


/**
 *  待收货状态view
 */
@interface CNLiveWaitReceivingView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
@end
/**
 *  达人端，订单编号view
 */
@interface CNLiveRefundNumView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
    
- (void)setStatusLabText:(NSString *)text;
    
@end


/**
 *  交易状态view
 */
@interface CNLiveOrderDetailStatusView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
    
- (void)updateCutdown:(NSInteger)seconds;
    
@end

/**
 *  联系达人view
 */

typedef void(^ContactDarenBlock)(CNLiveOrderList *list);
@interface CNLiveContactDarenView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
@property (nonatomic, copy) ContactDarenBlock contactDarenBlock;
@end

/**
 *  退款流程view
 */
@interface CNLiveRefundProcessView : UIView
@property (nonatomic, strong) CNLiveOrderList *list;
@end
/**
 *  退款失败view
 */
@interface CNLiveRefundFailView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
    
@end

/**
 *  退款原因view
 */
typedef void(^ReasonHandle)(void);
@interface CNLiveRefundReasonView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
@property (nonatomic, copy) ReasonHandle handle;
@property (nonatomic, strong) CNLiveSelectRefundButton *reasonBtn;
    
- (void)setReasonText:(NSString *)text showMore:(BOOL)show;
    
@end
/**
 *  退款金额
 */
@interface CNLiveRefundSumView : UIView
    
@property (nonatomic, strong) UITextField *sumTextField;
@property (nonatomic, strong) CNLiveOrderList *list;
@end

/**
 *  退款说明
 */
@interface CNLiveRefundNoteView : UIView
    
@property (nonatomic, strong) UITextField *noteTextField;
@property (nonatomic, strong) CNLiveOrderList *list;
@end
/**
 *  退款原因和说明，退款详情页面使用
 */
@interface CNLiveRefundReasonAndNoteView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
    
@end
/**
 *  退款详情凭证view
 */
@protocol CNLiveRefundVoucherViewDelegate <NSObject>
    
@optional
- (void)picSelected:(NSArray *)imagesArr urls:(NSArray *)urls thumbUrlsArr:(NSArray *)thumbUrlsArr selectedView:(SDAnimatedImageView *)selectedView Index:(NSInteger)index;
@end
@interface CNLiveRefundVoucherView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
@property (nonatomic, assign) id<CNLiveRefundVoucherViewDelegate> delegate;
@end
/**
 *  评价星星view
 */

@protocol CNLiveEvaluateStarViewDelegate <NSObject>
    
- (void)updateScore:(CGFloat)score;
    
@end
@interface CNLiveEvaluateStarView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
@property (nonatomic, assign) id<CNLiveEvaluateStarViewDelegate> delagete;
@end

/**
 *  订单相关时间view
 */
@interface CNLiveOrderTimeView : UIView
    
@property (nonatomic, strong) CNLiveOrderList *list;
    
@end

NS_ASSUME_NONNULL_END


