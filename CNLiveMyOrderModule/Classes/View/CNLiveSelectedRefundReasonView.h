//
//  CNLiveSelectedRefundReasonView.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/28.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface CNLiveSelectedRefundReasonView : UIView
- (void)refundReasonShow;
- (void)refundReasonDismiss;
@property (nonatomic, copy)void (^refundReasonBlock)(NSString *text);
@end
@interface CNLiveSelectedRefundReasonCell : UITableViewCell
@property (nonatomic, copy) NSString *text;
@end

NS_ASSUME_NONNULL_END
