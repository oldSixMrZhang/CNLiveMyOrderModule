//
//  CNLiveStarButton.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/18.
//

#import <QMUIKit/QMUIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface CNLiveStarButton : QMUIButton
@property (nonatomic, strong) UIImage *normalImage;
@property (nonatomic, strong) UIImage *highlightedImage;
@property (nonatomic, assign) CGFloat fractionPart;
- (instancetype)initWithSize:(CGSize)size;
- (CGFloat)fractionPartOfPoint:(CGPoint)point;

@end

NS_ASSUME_NONNULL_END
