//
//  CNLiveErrorOrNoNetView.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/19.
//

#import <UIKit/UIKit.h>
typedef void(^RetryHandle)(void);

typedef NS_ENUM(NSUInteger, OrderRetryType) {
    OrderRetryTypeError  = 0,
    OrderRetryTypeNoNet,
};
NS_ASSUME_NONNULL_BEGIN

@interface CNLiveErrorOrNoNetView : UIView
+ (CNLiveErrorOrNoNetView *)showErrorByType:(OrderRetryType)type view:(UIView *)view hidenRetry:(BOOL)hidenRetry handle:(RetryHandle)handle;

+ (CNLiveErrorOrNoNetView *)showErrorByType:(OrderRetryType)type view:(UIView *)view hidenRetry:(BOOL)hidenRetry handle:(RetryHandle)handle frame:(CGRect)frame;
@end

NS_ASSUME_NONNULL_END
