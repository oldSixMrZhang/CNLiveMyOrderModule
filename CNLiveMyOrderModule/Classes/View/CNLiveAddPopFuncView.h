//
//  CNLiveAddPopFuncView.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/20.
//

#import <UIKit/UIKit.h>
@class CNLiveAddPopFuncView;
NS_ASSUME_NONNULL_BEGIN
@protocol CNAddPopFuncViewDelegate <NSObject>

- (void)popFuncView:(CNLiveAddPopFuncView *)popView indexPath:(NSInteger)row;

@end

@interface CNLiveAddPopFuncView : UIView

@property (nonatomic, assign) id<CNAddPopFuncViewDelegate> delegate;

/**
 初始化

 @param frame frame
 @param arrayIcons 图片数组
 @param arrayTitles 名字数组
 @return self
 */
- (instancetype)initWithFrame:(CGRect)frame withIconArray:(NSArray *)arrayIcons withTitleArray:(NSArray *)arrayTitles;

- (void)showPopupViewInPosition:(UIButton *)button;
@end
@interface CNLiveAddPopFuncItem : NSObject
@property (nonatomic, strong) NSString *title;
@property (nonatomic, strong) NSString *icon;
+ (instancetype)popItemWithIcon:(NSString *)icon title:(NSString *)title;
@end

NS_ASSUME_NONNULL_END
