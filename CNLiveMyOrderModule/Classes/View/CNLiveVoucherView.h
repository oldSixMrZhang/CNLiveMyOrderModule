//
//  CNLiveVoucherView.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/18.
//

#import <UIKit/UIKit.h>
@class CNLiveRefundImgPathItem;
@class SDAnimatedImageView;

NS_ASSUME_NONNULL_BEGIN
typedef void(^VoucherViewBlock)(NSArray *imageViews, NSArray *urlsArr,NSArray *thumbUrlsArr, SDAnimatedImageView *selectedView,NSInteger index);
@interface CNLiveVoucherView : UIView
@property (nonatomic, strong) NSArray <CNLiveRefundImgPathItem *> *dataSource;
@property (nonatomic ,copy) VoucherViewBlock  picClick;
@end

NS_ASSUME_NONNULL_END
