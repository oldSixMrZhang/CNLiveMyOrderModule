//
//  CNLiveMineOrderTableViewCell.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/18.
//

#import <QMUIKit/QMUIKit.h>
#import "CNLiveOrderList.h"
#import "CNLiveMineOrderItem.h"
NS_ASSUME_NONNULL_BEGIN
@protocol CNLiveMineOrderTableViewCellDelegate <NSObject>
- (void)cellWithOrderModel:(CNLiveOrderList *)model type:(CNLiveMineOrderButtonItemType)type;
@end
@interface CNLiveMineOrderTableViewCell : QMUITableViewCell
@property (nonatomic, strong) CNLiveOrderList *list;
@property (nonatomic, assign) id<CNLiveMineOrderTableViewCellDelegate> delegate;
    
- (void)configOrderList:(CNLiveOrderList *)list delegate:(id<CNLiveMineOrderTableViewCellDelegate>)delegate;
@end

NS_ASSUME_NONNULL_END
