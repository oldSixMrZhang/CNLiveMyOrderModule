//
//  CNLiveNoOrderView.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/18.
//

#import "CNLiveNoOrderView.h"
#import "Masonry.h"
#import <QMUIKit/QMUIKit.h>
#import "CNLiveCommonCategory.h"
#import "CNLiveBaseKit.h"
@interface CNLiveNoOrderView ()
@property (nonatomic ,strong) UIImageView *             iconView;
@property (nonatomic ,strong) QMUILabel *               noOrderLbl;
@end

@implementation CNLiveNoOrderView
- (instancetype)initWithFrame:(CGRect)frame
    {
        if (self = [super initWithFrame:frame]) {
            self.backgroundColor = kWhiteColor;
            [self initSubViews];
        }
        return self;
    }
    
- (void)initSubViews
    {
        self.iconView = [[UIImageView alloc] init];
        [self addSubview:self.iconView];
        
        self.noOrderLbl = [[QMUILabel alloc] init];
        self.noOrderLbl.font = UIFontMake(15);
        self.noOrderLbl.textColor = KSubTitleGrayColor;
        self.noOrderLbl.textAlignment = NSTextAlignmentCenter;
        [self addSubview:self.noOrderLbl];
        
        [self.iconView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.width.height.mas_equalTo(80);
            make.centerX.mas_equalTo(self.mas_centerX);
            make.top.mas_equalTo(self.mas_top).mas_offset(56);
        }];
        
        [self.noOrderLbl mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self.iconView.mas_bottom).mas_offset(10);
            make.centerX.mas_equalTo(self.mas_centerX);
        }];
        
    }
    
- (void)setImageName:(UIImage *)image title:(NSString *)title customTopH:(CGFloat)topH{
    self.noOrderLbl.text = title;
    self.iconView.image = image;
    
    if (topH) {
        [self.iconView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self).mas_offset(topH);
        }];
    }
    
}

@end
