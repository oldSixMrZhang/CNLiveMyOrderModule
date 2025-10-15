//
//  CNLiveRefundBasicCell.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/28.
//

#import <UIKit/UIKit.h>
@class SDAnimatedImageView;
@class CNLiveOrderList;
NS_ASSUME_NONNULL_BEGIN
//基本信息cell
@interface CNLiveRefundBasicCell : UITableViewCell
@property (nonatomic, strong)CNLiveOrderList *list;
@property (nonatomic, copy) NSString *text;
@property (nonatomic, copy) NSString *detaielText;
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier  indexPath:(NSIndexPath *)indexPath;
@end
//基本信息里的价格
@interface CNLiveRefundBasicPriceCell : UITableViewCell
@property (nonatomic, strong) CNLiveOrderList *list;
@end
//是否可以退款
@interface CNLiveCanOrNoRefundCell : UITableViewCell
@property (nonatomic, strong) CNLiveOrderList *list;
@end
//商品总价那一栏
@interface CNLiveRefundGoodsPriceCell : UITableViewCell
@property (nonatomic, strong) CNLiveOrderList *list;
@end
//退款原因
@interface CNLiveRefundReasonCell : UITableViewCell
@property (nonatomic, copy) void (^refundReasonBlock) (NSString *reasonStr);
@end

//退款金额和退款说明
@interface CNLiveRefundInstructionsCell : UITableViewCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier indexPath:(NSIndexPath *)indexPath;
@property (nonatomic, strong) CNLiveOrderList *list;
@property (nonatomic, copy) void (^refundDetailsBlock)(NSString *refundText); //退款金额和退款说明
@end

//上传凭证cell

@protocol CNLiveUploadVoucherHeightDelegate <NSObject>

- (void)updateSelectedPhotos:(NSArray *)selectedPhotos;

@end
@interface CNLiveRefundCredentialCell : UITableViewCell
@property (nonatomic, weak) id <CNLiveUploadVoucherHeightDelegate> delegate;
@end
//订单详情那里,最上面个人信息的两个cell
@interface CNliveOrdeInformationCell : UITableViewCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier indexPath:(NSIndexPath *)indexPath;
@property (nonatomic, copy) NSString *title; //前面的展示
@property (nonatomic, strong) CNLiveOrderList *orderList;
@end
//联系达人
@interface CNLiveOrderContactCell : UITableViewCell
@property (nonatomic, strong) CNLiveOrderList *orderList;
@end
//个人信息
@interface CNLiveOrderPersonCell : UITableViewCell
@property (nonatomic, strong) CNLiveOrderList *orderList;
@end
//创建时间,支付时间等那里显示
@interface CNLiveOrderTimeCell : UITableViewCell
@property (nonatomic, strong) CNLiveOrderList *orderList;
@property (nonatomic, copy) NSString *title;
@end
NS_ASSUME_NONNULL_END
