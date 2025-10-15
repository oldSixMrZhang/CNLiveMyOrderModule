//
//  CNLiveVoucherView.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/18.
//

#import "CNLiveVoucherView.h"
#import "CNLiveRefundImgPathItem.h"
#import "CNLiveBaseKit.h"
#import "UIImageView+WebCache.h"
#import "QMUIKit.h"
#import <SDWebImage/SDWebImage.h>
#define kDefaultPicIcon(width)          [UIImage qmui_imageWithColor:[UIColor qmui_colorWithHexString:@"#f2f2f2"] size:CGSizeMake(width, width) cornerRadius:0]
#define kGAP 10

@interface CNLiveVoucherView ()
{
    NSMutableArray *_imageViews;
}
@property (nonatomic, strong) UILabel *titleLab;
@end

@implementation CNLiveVoucherView
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        _imageViews = [[NSMutableArray alloc] init];
    }
    return self;
}
    
- (void)setDataSource:(NSArray <CNLiveRefundImgPathItem *> *)dataSource {
    
    _dataSource = dataSource;
    [_imageViews removeAllObjects];
    
    CGFloat jgg_width = KScreenWidth-2*kGAP;
    
    CGFloat imageWidth =  (jgg_width-2*kGAP)/3;
    CGFloat imageHeight =  imageWidth;
    
    for (NSUInteger i=0; i<dataSource.count; i++) {
        SDAnimatedImageView *iv = [[SDAnimatedImageView alloc]initWithFrame:CGRectMake(0+(imageWidth+kGAP)*(i%3),floorf(i/3.0)*(imageHeight+kGAP),imageWidth, imageHeight)];
        iv.contentMode = UIViewContentModeScaleAspectFill;
        [iv sd_setImageWithURL:[NSURL URLWithString:dataSource[i].thumbnailPath] placeholderImage:kDefaultPicIcon(imageWidth)];
        iv.userInteractionEnabled = YES;//默认关闭NO，打开就可以接受点击事件
        [iv setClipsToBounds:YES];
        iv.tag = i;
        [self addSubview:iv];
        [_imageViews addObject:iv];
        
        UITapGestureRecognizer *singleTap = [[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(tapImageAction:)];
        [iv addGestureRecognizer:singleTap];
    }
    
}
    
- (void)tapImageAction:(UITapGestureRecognizer *)tap {
    
    SDAnimatedImageView *tapView = (SDAnimatedImageView *)tap.view;
    
    NSMutableArray *thumbArrs =[[NSMutableArray alloc] init];
    NSMutableArray *oriArrs =[[NSMutableArray alloc] init];
    
    for (CNLiveRefundImgPathItem *item in self.dataSource) {
        [thumbArrs addObject:item.thumbnailPath];
        [oriArrs addObject:item.imagePath];
    }
    if (self.picClick) {
        self.picClick(_imageViews, oriArrs, thumbArrs, tapView,tap.view.tag);
    }
    
}


@end
