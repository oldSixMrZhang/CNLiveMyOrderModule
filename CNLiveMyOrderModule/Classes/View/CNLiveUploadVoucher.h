//
//  CNLiveUploadVoucher.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/21.
//

#import <UIKit/UIKit.h>
NS_ASSUME_NONNULL_BEGIN
@protocol CNUploadVoucherDelegate <NSObject>

- (void)updateImages:(NSArray *_Nonnull)images;

@end
@interface CNLiveUploadVoucher : UIView
@property (nonatomic, assign) id<CNUploadVoucherDelegate> delegate;

@property (nonatomic, strong) UILabel *titleLabel;

- (void)configCollectionView;
@end

NS_ASSUME_NONNULL_END
