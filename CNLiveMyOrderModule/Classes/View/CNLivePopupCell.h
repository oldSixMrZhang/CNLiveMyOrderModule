//
//  CNLivePopupCell.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/20.
//

#import <UIKit/UIKit.h>
@class CNLiveAddPopFuncView;
@class CNLiveAddPopFuncItem;
NS_ASSUME_NONNULL_BEGIN

@interface CNLivePopupCell : UITableViewCell

@property (nonatomic, strong) CNLiveAddPopFuncItem *item;
+ (instancetype)cellWithTableView:(UITableView *)tableView;
@end

NS_ASSUME_NONNULL_END
