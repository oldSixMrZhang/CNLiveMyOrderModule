//
//  CNLiveMineOrderView.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/18.
//

#import "CNLiveMineOrderView.h"
#import "CNLiveVoucherView.h"
#import "UIColor+CNLiveExtension.h"
#import "Masonry.h"
#import <QMUIKit/QMUIKit.h>
#import "CNLiveCommonCategory.h"
#import "CNLiveBaseKit.h"
#import "TIMAdapter.h"
#import <SDWebImage/SDWebImage.h>
#import <DSCnliveShopSDK/DSCnliveShopSDK.h>
#import "CNLiveSelectRefundButton.h"
#import "CNLiveMineOrderItem.h"
#import "CNLiveOrderList.h"
#import "HUDHelper.h"
#define Large_Font      [UIFont systemFontOfSize:15.0f]
#define Default_Font    [UIFont systemFontOfSize:15.0f]
#define Small_Font      [UIFont systemFontOfSize:14.0f]
#define Icon_Width              40
#define Small_Icon_Width        30
#define Default_Space           15
//25
#define OrderContent_H          80
@interface CNLiveMineOrderView ()
@property (nonatomic, strong) UILabel *titleLab;
@end
@implementation CNLiveMineOrderView
- (void)dealloc {
    NSLog(@"CNLiveMineOrderView走了dealloc了吗");
}
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
        [self addSubview:self.titleLab];
        [self p_addMasonry];
    }
    return self;
}
- (void)setTitle:(NSString *)title {
    _titleLab.text = title;
}
- (void)p_addMasonry {
    
    [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self).mas_offset(Default_Space);
        make.centerY.mas_equalTo(self.mas_centerY);
    }];
    
}
#pragma mark - Getter
- (UILabel *)titleLab {
    if (!_titleLab) {
        _titleLab = [[UILabel alloc] init];
        _titleLab.font = UIFontCNMake(15);
    }
    return _titleLab;
}
@end
#pragma mark - CNLiveIconView
@interface CNLiveIconView ()
@property (nonatomic, strong) UIImageView       *iconView;
@property (nonatomic, strong) QMUIButton        *nameBtn;
@property (nonatomic ,strong) UIImageView       *detailView;
@property (nonatomic ,strong) QMUILabel         *statusLab;
@end
@implementation CNLiveIconView

- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.backgroundColor = [UIColor whiteColor];
        [self addSubview:self.iconView];
        [self addSubview:self.nameBtn];
        [self addSubview:self.detailView];
        [self addSubview:self.statusLab];
    }
    return self;
}
- (void)setSmallIcon:(BOOL)smallIcon {
    
    if (smallIcon) {
        
        self.iconView.layer.cornerRadius = 15;
        
        [self.iconView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.mas_left).mas_offset(15);
            make.width.height.mas_equalTo(Small_Icon_Width);
            make.top.mas_equalTo(10);
        }];
        
        [self.nameBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(self.iconView.mas_centerY);
            make.left.mas_equalTo(self.iconView.mas_right).mas_offset(Default_Space);
        }];
        
        [self.detailView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(self.iconView.mas_centerY);
            make.left.mas_equalTo(self.nameBtn.mas_right).mas_offset(Default_Space);
            make.right.mas_lessThanOrEqualTo(self.statusLab.mas_left).mas_offset(-Default_Space);
        }];
        
        [self.statusLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(self.iconView.mas_centerY);
            make.right.mas_equalTo(self.mas_right).mas_offset(-15);
        }];
    } else {
        [self p_addMasonry];
    }
    
}
- (void)setList:(CNLiveOrderList *)list {
    _list = list;
    CNLiveOrderListIconBean *iconBean = list.iconBean;
    [self.iconView sd_setImageWithURL:[NSURL URLWithString:iconBean.image] placeholderImage:[UIImage cnliveImageInBundleWithImageName:@"touxiang2" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]]];
    [self.nameBtn setTitle:iconBean.nickName forState:UIControlStateNormal];
    
}
    
- (void)setStatusLabText:(NSString *)text {
    self.statusLab.text = text;
}
    
- (void)nameBtnDidSelected {
    if (self.darenHomeBlock) {
        self.darenHomeBlock(_list);
    }
}
    
#pragma mark - Masonry
- (void)p_addMasonry {
    
    [self.iconView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.mas_left).mas_offset(Default_Space);
        make.width.height.mas_equalTo(Icon_Width);
        make.top.mas_equalTo(21);
    }];
    
    [self.nameBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.iconView.mas_centerY);
        make.left.mas_equalTo(self.iconView.mas_right).mas_offset(10);
    }];
    
    [self.detailView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.iconView.mas_centerY);
        make.left.mas_equalTo(self.nameBtn.mas_right).mas_offset(10);
    }];
    
}
#pragma mark - Getter
- (UIImageView *)iconView{
    if (!_iconView) {
        _iconView = [UIImageView new];
        _iconView.backgroundColor = kRedColor;
        _iconView.layer.masksToBounds = YES;
        _iconView.layer.cornerRadius = 20;
    }
    return _iconView;
}
    
- (UIImageView *)detailView{
    if (!_detailView) {
        _detailView = [UIImageView new];
        _detailView.image = [UIImage cnliveImageInBundleWithImageName:@"pyq_gengduo" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]];
    }
    return _detailView;
}
    
- (QMUIButton *)nameBtn{
    if (!_nameBtn) {
        _nameBtn = [QMUIButton buttonWithType:UIButtonTypeCustom];
        [_nameBtn setTitle:@"昵称" forState:UIControlStateNormal];
        _nameBtn.titleLabel.font = UIFontCNMake(15);
        [_nameBtn addTarget:self action:@selector(nameBtnDidSelected) forControlEvents:UIControlEventTouchUpInside];
        [_nameBtn setTitleColor:KTextBlackColor forState:UIControlStateNormal];
        _nameBtn.qmui_outsideEdge = UIEdgeInsetsMake(-20, -50, -20, -50);
    }
    return _nameBtn;
}
    
- (QMUILabel *)statusLab {
    if (!_statusLab) {
        QMUILabel* label = [[QMUILabel alloc]init];
        label.backgroundColor = [UIColor clearColor];
        label.textColor = KOrderRedColor;
        label.font = UIFontCNMake(15);
        label.textAlignment = NSTextAlignmentRight;
        _statusLab = label;
    }
    return _statusLab;
}
@end
#pragma mark - OrderListContentTitleView
@interface OrderListContentTitleView : UIView
@property (nonatomic, strong) UILabel *titleLab;
@property (nonatomic, strong) UILabel *quantityLab;
@property (nonatomic, strong) UILabel *priceLab;
@end

@implementation OrderListContentTitleView
    
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = kWhiteColor;
        [self addSubview:self.titleLab];
        [self addSubview:self.quantityLab];
        [self addSubview:self.priceLab];
        [self p_addMasonry];
    }
    return self;
}
    
- (void)p_addMasonry {
    
    [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self).mas_offset(Default_Space);
        make.top.mas_equalTo(self).mas_offset(17);
        make.right.mas_equalTo(self.quantityLab.mas_left).mas_offset(-14);
    }];
    
    [self.priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self).mas_offset(-Default_Space);
        make.top.mas_equalTo(self.titleLab.mas_top);
        make.width.mas_equalTo(self.mas_width).multipliedBy(0.2);
    }];
    
    [self.quantityLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.priceLab.mas_left).mas_offset(-10);
        make.top.mas_equalTo(self.titleLab.mas_top);
        make.width.mas_equalTo(self.mas_width).multipliedBy(0.2);
    }];
    
}
    
#pragma mark -
#pragma mark - Getter
- (UILabel *)titleLab{
    if (!_titleLab) {
        _titleLab = [[UILabel alloc] init];
        _titleLab.text = @"种类";
        _titleLab.font = UIFontCNMake(15);
        _titleLab.textColor = KTextBlackColor;
        _titleLab.textAlignment = NSTextAlignmentLeft;
    }
    return _titleLab;
}
    
- (UILabel *)quantityLab{
    if (!_quantityLab) {
        _quantityLab = [[UILabel alloc] init];
        _quantityLab.text = @"数量";
        _quantityLab.font = UIFontCNMake(15);
        _quantityLab.textColor = KTextBlackColor;
        _quantityLab.textAlignment = NSTextAlignmentCenter;
    }
    return _quantityLab;
}
    
- (UILabel *)priceLab{
    if (!_priceLab) {
        _priceLab = [[UILabel alloc] init];
        _priceLab.text = @"价格";
        _priceLab.font = UIFontCNMake(15);
        _priceLab.textColor = KTextBlackColor;
        _priceLab.textAlignment = NSTextAlignmentRight;
    }
    return _priceLab;
}
@end
#pragma mark - CNLiveOrderListContentItemView
#import "CNLiveEditGoodsModel.h"
#import "YYKit.h"
@interface CNLiveOrderListContentItemView : UIView
    
@property (nonatomic, strong) UILabel *titleLab;
@property (nonatomic, strong) UILabel *quantityLab;
@property (nonatomic, strong) UILabel *priceLab;
@property (nonatomic, strong) UILabel *bottomLine;
@property (nonatomic, strong) CNLiveEditGoodsModel *model;
@end

@implementation CNLiveOrderListContentItemView
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        [self addSubview:self.titleLab];
        [self addSubview:self.quantityLab];
        [self addSubview:self.priceLab];
        [self addSubview:self.bottomLine];
        
        [self p_addMasonry];
    }
    return self;
}
    
- (void)setModel:(CNLiveEditGoodsModel *)model {
    _model = model;
    _titleLab.text = [model.title stringByURLDecode];
    _quantityLab.text = [NSString stringWithFormat:@"x %ld", model.quantity];
    _priceLab.text = [NSString stringWithFormat:@"¥ %.2f", model.price];
    
    
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:_priceLab.text];
    [string addAttribute:NSFontAttributeName value:UIFontCNMake(13) range:NSMakeRange(0, 1)];
    _priceLab.attributedText = string;
}
    
- (void)p_addMasonry {
    
    [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(20);
        make.top.mas_equalTo(20);
        make.width.mas_equalTo(KScreenWidth - 50);
        make.height.mas_equalTo(14);
    }];
    [self.priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.titleLab.mas_left);
        make.top.mas_equalTo(self.titleLab.mas_bottom).offset(15);
        make.width.mas_equalTo(KScreenWidth - 80);
        make.height.mas_equalTo(15);
    }];
    
    [self.quantityLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.mas_right).mas_offset(-14);
        make.bottom.mas_equalTo(self.priceLab.mas_bottom);
        make.width.mas_equalTo(50);
        make.height.mas_equalTo(13);
    }];
    [self.bottomLine mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.bottom.mas_equalTo(self.mas_bottom).offset(-0.5);
        make.width.mas_equalTo(KScreenWidth - 30);
        make.height.mas_equalTo(0.5);
    }];
}
    
#pragma mark -
#pragma mark - Getter
- (UILabel *)titleLab {
    if (!_titleLab) {
        _titleLab = [[UILabel alloc] init];
        _titleLab.font = UIFontCNMake(15);
        _titleLab.textColor = [UIColor blackColor];
        _titleLab.textAlignment = NSTextAlignmentLeft;
    }
    return _titleLab;
}
    
- (UILabel *)quantityLab{
    if (!_quantityLab) {
        _quantityLab = [[UILabel alloc] init];
        _quantityLab.font = UIFontCNMake(15);
        _quantityLab.textColor = [UIColor blackColor];
        _quantityLab.textAlignment = NSTextAlignmentCenter;
    }
    return _quantityLab;
}
    
- (UILabel *)priceLab{
    if (!_priceLab) {
        _priceLab = [[UILabel alloc] init];
        _priceLab.font = UIFontCNMake(15);
        _priceLab.textColor = [UIColor blackColor];
        _priceLab.textAlignment = NSTextAlignmentLeft;
    }
    return _priceLab;
}
- (UILabel *)bottomLine{
    if (!_bottomLine) {
        _bottomLine = [[UILabel alloc] init];
        _bottomLine.backgroundColor = KGray227Color;
    }
    return _bottomLine;
}
@end
@interface OrderListContentCollectView : UIView
    
@property (nonatomic, strong) NSMutableArray *modelArr;
    @property (nonatomic ,strong) NSArray <CNLiveEditGoodsModel *>* goodsInfo;
    
@end
@implementation OrderListContentCollectView
    
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = kWhiteColor;
    }
    return self;
}
    
- (void)setModelArr:(NSMutableArray *)modelArr {
    
    __block CNLiveOrderListContentItemView *tempView;
    [self.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];
    
    for (int i = 0 ; i < modelArr.count; i ++ ) {
        
        CNLiveOrderListContentItemView *contentView = [[CNLiveOrderListContentItemView alloc] init];
        contentView.model = (CNLiveEditGoodsModel *)modelArr[i];
        [self addSubview:contentView];
        
        [contentView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(self);
            make.height.mas_equalTo(OrderContent_H);
            if (tempView) {
                make.top.mas_equalTo(tempView.mas_bottom);
            } else {
                make.top.mas_equalTo(0);
            }
            
            tempView = contentView;
            
        }];
        
    }
    
    [self mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(OrderContent_H*modelArr.count);
    }];
}
    
- (void)setGoodsInfo:(NSArray<CNLiveEditGoodsModel *> *)goodsInfo {
    
    __block CNLiveOrderListContentItemView *tempView;
    
    [self.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];
    
    for (int i = 0 ; i < goodsInfo.count; i ++ ) {
        CNLiveOrderListContentItemView *contentView = [[CNLiveOrderListContentItemView alloc] init];
        contentView.model = (CNLiveEditGoodsModel *)goodsInfo[i];
        [self addSubview:contentView];
        [contentView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(self);
            make.height.mas_equalTo(OrderContent_H);
            if (tempView) {
                make.top.mas_equalTo(tempView.mas_bottom);
            } else {
                make.top.mas_equalTo(0);
            }
            tempView = contentView;
        }];
    }
    
    [self mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(OrderContent_H*[goodsInfo count]);
    }];
}
@end
#pragma mark -
#pragma mark - CNLiveKindView
@interface CNLiveKindView ()
@property (nonatomic, strong) OrderListContentTitleView *titleView;
@property (nonatomic, strong) OrderListContentCollectView *contentCollectView;
@end

@implementation CNLiveKindView
    
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
        //        [self addSubview:self.titleView];
        [self addSubview:self.contentCollectView];
        [self p_addMasonry];
    }
    return self;
}
- (void)setList:(CNLiveOrderList *)list {
    
    CNLiveOrderListOrderItem *orderItem = list.orderItem;
    
    if ([orderItem.goodsInfo count] > 0) {
        _contentCollectView.goodsInfo = orderItem.goodsInfo;
    } else {
        NSMutableArray *modelArr = [[NSMutableArray alloc] init];
        CNLiveEditGoodsModel *goodsModel = [[CNLiveEditGoodsModel alloc] init];
        goodsModel.title = orderItem.title;
        goodsModel.quantity = orderItem.quantity;
        goodsModel.price = orderItem.price;
        [modelArr addObject:goodsModel];
        _contentCollectView.modelArr = modelArr;
    }
    
    [self mas_updateConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(self.contentCollectView.mas_bottom).mas_offset(5);
    }];
}
    
- (void)p_addMasonry {
    [self.contentCollectView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.top.mas_equalTo(self);
        make.right.mas_equalTo(self);
    }];
}
    
#pragma mark - Getter
- (OrderListContentTitleView *)titleView{
    if (!_titleView) {
        _titleView = [[OrderListContentTitleView alloc] init];
    }
    return _titleView;
}
    
- (OrderListContentCollectView *)contentCollectView{
    if (!_contentCollectView) {
        _contentCollectView = [[OrderListContentCollectView alloc] init];
    }
    return _contentCollectView;
}
@end
#pragma mark - CNLiveServiceTypeView
@interface CNLiveServiceTypeView ()
    
    @property (nonatomic, strong) QMUILabel *titleLab;
    @property (nonatomic, strong) QMUILabel *subTitle;
    
    @end

@implementation CNLiveServiceTypeView
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
        [self addSubview:self.titleLab];
        [self addSubview:self.subTitle];
        [self p_addMasonry];
    }
    return self;
}
    
- (void)setList:(CNLiveOrderList *)list {
    
    CNLiveOrderListOrderItem *orderItem = list.orderItem;
    self.subTitle.text = orderItem.categoryName;
    
}
    
- (void)p_addMasonry {
    
    [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.left.mas_equalTo(15);
    }];
    
    [self.subTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.right.mas_equalTo(self.mas_right).mas_offset(-15);
    }];
    
}
    
#pragma mark - Getter
- (QMUILabel *)titleLab {
    if (!_titleLab) {
        QMUILabel* label = [[QMUILabel alloc]init];
        label.textColor = KTextBlackColor;
        label.font = UIFontCNMake(15);
        label.text = @"服务内容";
        _titleLab = label;
    }
    return _titleLab;
}
    
- (QMUILabel *)subTitle {
    if (!_subTitle) {
        QMUILabel* label = [[QMUILabel alloc]init];
        label.textColor = KGray101Color;
        label.font = UIFontCNMake(15);
        label.textAlignment = NSTextAlignmentRight;
        _subTitle = label;
    }
    return _subTitle;
}
@end
#pragma mark - CNFeeView
@interface CNLiveOrderNormalView ()
@property (nonatomic, strong) QMUILabel *titleLab;
@property (nonatomic, strong) QMUILabel *subTitle;
@end

@implementation CNLiveOrderNormalView
    
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
        [self addSubview:self.titleLab];
        [self addSubview:self.subTitle];
        [self p_addMasonry];
    }
    return self;
}
    
- (void)setList:(CNLiveOrderList *)list {
    CNLiveOrderListOrderItem *orderItem = list.orderItem;
    if (_isFee) {
        _titleLab.text = @"服务费";
        _subTitle.text = [NSString stringWithFormat:@"%.2f", (float)orderItem.fee];
    } else {
        _titleLab.text = @"总价";
        _subTitle.text = [NSString stringWithFormat:@"%.2f",orderItem.totalPrice];
    }
}
- (void)setTitle:(NSString *)title subTitle:(NSString *)subTitle {
    _titleLab.text = title;
    _subTitle.text = [NSString stringWithFormat:@"%@", subTitle];
}
- (void)p_addMasonry {
    
    [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.left.mas_equalTo(15);
    }];
    
    [self.subTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.right.mas_equalTo(self.mas_right).mas_offset(-15);
    }];
    
}
    
#pragma mark - Getter
- (QMUILabel *)titleLab {
    if (!_titleLab) {
        QMUILabel* label = [[QMUILabel alloc]init];
        label.textColor = KTextBlackColor;
        label.font = UIFontCNMake(15);
        label.text = @"服务费";
        _titleLab = label;
    }
    return _titleLab;
}
    
- (QMUILabel *)subTitle {
    if (!_subTitle) {
        QMUILabel* label = [[QMUILabel alloc]init];
        label.textColor = KGray101Color;
        label.font = UIFontCNMake(15);
        label.textAlignment = NSTextAlignmentRight;
        _subTitle = label;
    }
    return _subTitle;
}
@end
#pragma mark - CNTotalView
@interface CNLiveTotalView ()
@property (nonatomic, strong) QMUILabel *totalLab;
@end
@implementation CNLiveTotalView
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
        [self addSubview:self.totalLab];
        [self p_addMasonry];
    }
    return self;
}
    
- (void)setList:(CNLiveOrderList *)list {
    CNLiveOrderListOrderItem *orderItem = list.orderItem;
    _totalLab.text = [NSString stringWithFormat:@"实付金额: ¥ %.2f元", orderItem.totalPrice];
}
    
- (void)p_addMasonry {
    
    [self.totalLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
    }];
}
    
#pragma mark - Getter
- (QMUILabel *)totalLab {
    if (!_totalLab) {
        QMUILabel* label = [[QMUILabel alloc]init];
        label.font = UIFontCNMake(13);
        label.textColor = KTextBlackColor;
        label.textAlignment = NSTextAlignmentRight;
        label.numberOfLines = 0;
        _totalLab = label;
    }
    return _totalLab;
}
@end
#pragma mark - CNLiveActuallyPaidView
@interface CNLiveActuallyPaidView ()
@property (nonatomic, strong) UILabel *totalTitleLab;
@property (nonatomic, strong) UILabel *totalLab;
@property (nonatomic, strong) UILabel *freightTitleLab;
@property (nonatomic, strong) UILabel *freightLab;
@property (nonatomic, strong) UILabel *feeTitleLab;
@property (nonatomic, strong) UILabel *feeLab;
@property (nonatomic, strong) UILabel *actuallyTitleLab;
@property (nonatomic, strong) UILabel *actuallyLab;
@property (nonatomic, strong) UIView *line;
@end

@implementation CNLiveActuallyPaidView
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
        [self addSubview:self.totalLab];
        [self addSubview:self.totalTitleLab];
        [self addSubview:self.freightLab];
        [self addSubview:self.freightTitleLab];
        [self addSubview:self.feeLab];
        [self addSubview:self.feeTitleLab];
        [self addSubview:self.actuallyLab];
        [self addSubview:self.actuallyTitleLab];
        [self addSubview:self.line];
        [self p_addMasonry];
    }
    return self;
}
    
- (void)setList:(CNLiveOrderList *)list {
    CNLiveOrderListOrderItem *orderItem = list.orderItem;
    _totalLab.text = [NSString stringWithFormat:@"¥ %.2f", orderItem.goodsTotalPrice];
    _freightLab.text = [NSString stringWithFormat:@"¥ %.2f", orderItem.freight];
    _feeLab.text = [NSString stringWithFormat:@"¥ %.2f", orderItem.fee];
    _actuallyLab.text = [NSString stringWithFormat:@"¥ %.2f", orderItem.totalPrice];
    [self mas_updateConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(self.actuallyTitleLab.mas_bottom).mas_offset(17);
    }];
}
    
- (void)p_addMasonry {
    
    [self.totalTitleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self).mas_offset(Default_Space);
        make.top.mas_equalTo(self).mas_offset(18);
    }];
    
    [self.totalLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
        make.top.mas_equalTo(self.totalTitleLab);
    }];
    
    [self.freightTitleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self).mas_offset(Default_Space);
        make.top.mas_equalTo(self.totalTitleLab.mas_bottom).mas_offset(6);
    }];
    
    [self.freightLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
        make.top.mas_equalTo(self.freightTitleLab);
    }];
    
    [self.feeTitleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self).mas_offset(Default_Space);
        make.top.mas_equalTo(self.freightTitleLab.mas_bottom).mas_offset(6);
    }];
    
    [self.feeLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
        make.top.mas_equalTo(self.feeTitleLab);
    }];
    
    [self.line mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(self);
        make.top.mas_equalTo(self.feeTitleLab.mas_bottom).mas_offset(10);
        make.size.mas_equalTo(CGSizeMake(KScreenWidth, 0.5));
    }];
    
    [self.actuallyTitleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self).mas_offset(Default_Space);
        make.top.mas_equalTo(self.line.mas_bottom).mas_offset(12);
    }];
    
    [self.actuallyLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
        make.top.mas_equalTo(self.actuallyTitleLab);
    }];
}
    
#pragma mark - Getter
- (UILabel *)totalLab {
    if (!_totalLab) {
        UILabel* label = [[UILabel alloc]init];
        label.font = UIFontCNMake(12);
        label.textColor = KGray153Color;
        label.textAlignment = NSTextAlignmentRight;
        _totalLab = label;
    }
    return _totalLab;
}
    
- (UILabel *)freightLab {
    if (!_freightLab) {
        UILabel* label = [[UILabel alloc]init];
        label.font = UIFontCNMake(12);
        label.textColor = KGray153Color;
        label.textAlignment = NSTextAlignmentRight;
        _freightLab = label;
    }
    return _freightLab;
}
    
- (UILabel *)feeLab {
    if (!_feeLab) {
        UILabel* label = [[UILabel alloc]init];
        label.font = UIFontCNMake(12);
        label.textColor = KGray153Color;
        label.textAlignment = NSTextAlignmentRight;
        _feeLab = label;
    }
    return _feeLab;
}
    
- (UILabel *)actuallyLab {
    if (!_actuallyLab) {
        UILabel* label = [[UILabel alloc]init];
        label.font = UIFontCNMake(14);
        label.textColor = RGB(242, 48, 48);
        label.textAlignment = NSTextAlignmentRight;
        _actuallyLab = label;
    }
    return _actuallyLab;
}
    
- (UILabel *)totalTitleLab {
    if (!_totalTitleLab) {
        UILabel* label = [[UILabel alloc]init];
        label.font = UIFontCNMake(12);
        label.textColor = KGray153Color;
        label.text = @"商品总价";
        _totalTitleLab = label;
    }
    return _totalTitleLab;
}
    
- (UILabel *)freightTitleLab {
    if (!_freightTitleLab) {
        UILabel* label = [[UILabel alloc]init];
        label.font = UIFontCNMake(12);
        label.textColor = KGray153Color;
        label.text = @"运费(快递)";
        _freightTitleLab = label;
    }
    return _freightTitleLab;
}
    
- (UILabel *)feeTitleLab {
    if (!_feeTitleLab) {
        UILabel* label = [[UILabel alloc]init];
        label.font = UIFontCNMake(12);
        label.textColor = KGray153Color;
        label.text = @"服务费";
        _feeTitleLab = label;
    }
    return _feeTitleLab;
}
    
- (UILabel *)actuallyTitleLab {
    if (!_actuallyTitleLab) {
        UILabel* label = [[UILabel alloc]init];
        label.font = UIFontCNMake(14);
        label.textColor = RGB(63, 68, 71);
        label.text = @"实付金额";
        _actuallyTitleLab = label;
    }
    return _actuallyTitleLab;
}
    
- (UIView *)line{
    if (!_line) {
        _line = [[UIView alloc] init];
        _line.backgroundColor = KGray227Color;
    }
    return _line;
}
@end
#pragma mark - CNLiveAddressView
@interface CNLiveAddressView ()
@property (nonatomic, strong) QMUILabel *nameLab;
@property (nonatomic, strong) QMUILabel *phoneLab;
@property (nonatomic, strong) QMUILabel *addressLab;
@property (nonatomic, strong) QMUILabel *selectAddressLab;
@property (nonatomic, strong) UIImageView *moreImg;
    
@end
@implementation CNLiveAddressView
    
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
        [self addSubview:self.nameLab];
        [self addSubview:self.phoneLab];
        [self addSubview:self.addressLab];
        [self addSubview:self.selectAddressLab];
        [self addSubview:self.moreImg];
        [self p_addMasonry];
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(editAddress)];
        //修改地址
//        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(updateCurrentAddress:) name:kDSEditAddressNotification object:nil];
        //增加地址
//        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(addAddress:) name:kDSAddAddressNotification object:nil];
        
        [self addGestureRecognizer:tap];
    }
    return self;
}
    
- (void)editAddress {
    
    if (self.allowEdit) {
#pragma mark -TODO:这个地方等把电商framework导进来,再改
//        [self.superview layoutIfNeeded];
//        DSAddressViewController *sendVC = [[DSAddressViewController alloc] init];
//        weakself
//        sendVC.selectAddressCallBack = ^(DSAddressModel *addressObj) {
//            weakSelf.addressLab.text = [NSString stringWithFormat:@"收货地址: %@", addressObj.address];
//            weakSelf.nameLab.text = [NSString stringWithFormat:@"收货人: %@", addressObj.name];;
//            weakSelf.phoneLab.text = [NSString stringWithFormat:@"联系电话: %@" ,addressObj.phone];
//            weakSelf.addressModel = addressObj;
//            weakSelf.selectAddressLab.hidden = YES;
//
//            dispatch_async(dispatch_get_main_queue(), ^{
//                if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(selectedAddressComplete)]) {
//                    [weakSelf.delegate selectedAddressComplete];
//                }
//            });
//        };
//        [[AppDelegate sharedAppDelegate] pushViewController:sendVC withBackTitle:@" "];
    }
    
}
//- (void)setAddressModel:(CNLiveAdminAddressModel *)addressModel{
//    _addressModel = addressModel;
//    if (_addressModel== nil) {
//        _nameLab.text = @"";
//        _phoneLab.text = @"";
//        _addressLab.text = @"";
//    }
//}
- (void)setAllowEdit:(BOOL)allowEdit {
    _allowEdit = allowEdit;
    _moreImg.hidden = !allowEdit;
    if (allowEdit) {
        self.selectAddressLab.hidden = NO;
        self.moreImg.hidden = NO;
        
        [self.selectAddressLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self).mas_offset(27);
            make.left.mas_equalTo(Default_Space);
            make.right.mas_equalTo(self.moreImg.mas_left).mas_offset(-Default_Space);
        }];
        
        [self.moreImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
            make.centerY.mas_equalTo(self.selectAddressLab.mas_centerY);
            make.size.mas_equalTo(CGSizeMake(7, 14));
        }];
        
        [self mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(self.selectAddressLab.mas_bottom).mas_offset(27);
        }];
    }
}
    
- (void)setList:(CNLiveOrderList *)list {
    
    _list = list;
    if (![NSString isEmpty:_list.contactMsg.contactPhone]) {
        CNLiveOrderContactItem *contactItem = list.contactMsg;
        _nameLab.text = [NSString stringWithFormat:@"收货人: %@", contactItem.contactName];
        _phoneLab.text = [NSString stringWithFormat:@"联系电话: %@", contactItem.contactPhone];
        _addressLab.text = [NSString stringWithFormat:@"收货地址: %@", contactItem.contactAddress];
        self.selectAddressLab.hidden = YES;
        _moreImg.hidden = YES;
        
    }
    [self mas_updateConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(self.addressLab.mas_bottom).mas_offset(Default_Space);
    }];
    
}
- (void)updateFirstAddress:(DSAddressModel *)address
    {
        if (![NSString isEmpty:address.id]) {
            //前提存在首选地址
            if ([NSString isEmpty:_list.contactMsg.contactPhone])
            {
                //如果是刚生成的订单才显示首选地址
                _nameLab.text = [NSString stringWithFormat:@"收货人: %@", address.name];
                _phoneLab.text = [NSString stringWithFormat:@"联系电话: %@", address.phone];
                _addressLab.text = [NSString stringWithFormat:@"收货地址: %@", address.address];
                self.addressModel = address;
                self.selectAddressLab.hidden = YES;
                [self mas_updateConstraints:^(MASConstraintMaker *make) {
                    make.bottom.mas_equalTo(self.addressLab.mas_bottom).mas_offset(Default_Space);
                }];
            }
        }
        
    }
- (void)updateCurrentAddress:(NSNotification *)noti
    {
        DSAddressModel *addressModel = noti.object;
        if ([addressModel.id isEqualToString:self.addressModel.id]) {
            self.addressLab.text = [NSString stringWithFormat:@"收货地址: %@", addressModel.address];
            self.nameLab.text = [NSString stringWithFormat:@"收货人: %@", addressModel.name];;
            self.phoneLab.text = [NSString stringWithFormat:@"联系电话: %@" ,addressModel.phone];
            self.addressModel = addressModel;
            self.selectAddressLab.hidden = YES;
            dispatch_async(dispatch_get_main_queue(), ^{
                if (self.delegate && [self.delegate respondsToSelector:@selector(selectedAddressComplete)]) {
                    [self.delegate selectedAddressComplete];
                }
            });
            [self mas_updateConstraints:^(MASConstraintMaker *make) {
                make.bottom.mas_equalTo(self.addressLab.mas_bottom).mas_offset(Default_Space);
            }];
        }
        
    }
- (void)addAddress:(NSNotification *)noti{
    DSAddressModel *addressModel = noti.object;
    if (self.addressModel == nil) {
        //如果还没地址，就把添加的第一个地址作显示出来
        self.addressLab.text = [NSString stringWithFormat:@"收货地址: %@", addressModel.address];
        self.nameLab.text = [NSString stringWithFormat:@"收货人: %@", addressModel.name];;
        self.phoneLab.text = [NSString stringWithFormat:@"联系电话: %@" ,addressModel.phone];
        self.addressModel = addressModel;
        self.selectAddressLab.hidden = YES;
        dispatch_async(dispatch_get_main_queue(), ^{
            if (self.delegate && [self.delegate respondsToSelector:@selector(selectedAddressComplete)]) {
                [self.delegate selectedAddressComplete];
            }
        });
        [self mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(self.addressLab.mas_bottom).mas_offset(Default_Space);
        }];
    }
}
- (void)p_addMasonry {
    
    [self.nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self).mas_offset(Default_Space);
        make.left.mas_equalTo(Default_Space);
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
    }];
    
    [self.phoneLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.nameLab.mas_bottom).mas_offset(10);
        make.left.mas_equalTo(Default_Space);
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
    }];
    
    [self.addressLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.phoneLab.mas_bottom).mas_offset(10);
        make.left.mas_equalTo(Default_Space);
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
    }];
    
}
    
#pragma mark - Getter
- (QMUILabel *)nameLab {
    if (!_nameLab) {
        QMUILabel* label = [[QMUILabel alloc]init];
        label.font = UIFontCNMake(15);
        label.textColor = KGray102Color;
        _nameLab = label;
    }
    return _nameLab;
}
    
- (QMUILabel *)phoneLab {
    if (!_phoneLab) {
        QMUILabel* label = [[QMUILabel alloc]init];
        label.font = UIFontCNMake(15);
        label.textColor = KGray102Color;
        _phoneLab = label;
    }
    return _phoneLab;
}
    
- (QMUILabel *)addressLab {
    if (!_addressLab) {
        QMUILabel* label = [[QMUILabel alloc]init];
        label.font = UIFontCNMake(15);
        label.textColor = KGray102Color;
        label.numberOfLines = 0;
        _addressLab = label;
    }
    return _addressLab;
}
    
- (QMUILabel *)selectAddressLab {
    if (!_selectAddressLab) {
        QMUILabel* label = [[QMUILabel alloc]init];
        label.font = UIFontCNMake(16);
        label.textColor = KTextBlackColor;
        label.numberOfLines = 0;
        label.text = @"您现在还没有选择地址，请点击选择！";
        _selectAddressLab = label;
    }
    return _selectAddressLab;
}
    
- (UIImageView *)moreImg{
    if (!_moreImg) {
        _moreImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"pyq_gengduo"]];
        _moreImg.hidden = YES;
    }
    return _moreImg;
}
@end
#pragma mark - CNLiveFuncView
@interface CNLiveFuncView ()
    
@end
@implementation CNLiveFuncView
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
    }
    return self;
}
    
- (void)buttonDidClicked:(UIButton *)sender {
    if (self.funcBlock) {
        self.funcBlock(sender.tag);
    }
}
- (void)setFuncItems:(NSArray<CNLiveMineOrderButtonItem *> *)funcItems {
    CGSize size;
    UIFont *font;
    if (KScreenWidth == 320) {
        size = CGSizeMake((320-15*5)/4*RATIO, 25*RATIO);
        font = UIFontCNMake(12);
    } else {
        size = CGSizeMake(70*RATIO, 29*RATIO);
        font = UIFontCNMake(14);
    }
    NSInteger i = 0;
    
    [self removeAllSubviews];
    
    for (CNLiveMineOrderButtonItem *item in funcItems) {
        UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
        [button setTitle:item.title forState:UIControlStateNormal];
        if (item.type == CNLiveMineOrderButtonTypeGray) {
            [button setTitleColor:KOrderButtonGrayColor forState:UIControlStateNormal];
            button.layer.borderColor = KGray195Color.CGColor;
            [button setBackgroundImage:CNLiveUIImageWithColor(kWhiteColor) forState:UIControlStateNormal];
            [button setBackgroundImage:CNLiveUIImageWithColor(RGB(238, 238, 238)) forState:UIControlStateHighlighted];
            
        } else {
            [button setTitleColor:KOrderRedColor forState:UIControlStateNormal];
            button.layer.borderColor = KOrderRedColor.CGColor;
            [button setBackgroundImage:CNLiveUIImageWithColor(kWhiteColor) forState:UIControlStateNormal];
            [button setBackgroundImage:CNLiveUIImageWithColor(RGB(254,135,155)) forState:UIControlStateHighlighted];
        }
        button.layer.borderWidth = 1;
        button.layer.cornerRadius = 6;
        button.layer.masksToBounds = YES;
        button.titleLabel.font = font;
        button.tag = item.tag;
        [button addTarget:self action:@selector(buttonDidClicked:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:button];
        CGFloat right = i*(size.width + 10 ) + 10;
        [button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(size);
            make.centerY.mas_equalTo(self.mas_centerY);
            make.right.mas_equalTo(self.mas_right).mas_offset(-right);
        }];
        i++;
    }
}
@end
#pragma mark -
#pragma mark - CNLiveWaitReceivingView
@interface CNLiveWaitReceivingView ()
@property (nonatomic, strong) UILabel *statusLab;
@property (nonatomic, strong) UILabel *timeLab;
@end
@implementation CNLiveWaitReceivingView
    
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor orangeColor];
        [self addSubview:self.statusLab];
        [self addSubview:self.timeLab];
        [self p_addMasonry];
    }
    return self;
}
    
- (void)p_addMasonry {
    
    [self.statusLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self).mas_offset(2*Default_Space);
        make.top.mas_equalTo(self).mas_offset(Default_Space);
        make.height.mas_equalTo(20);
    }];
    
    [self.timeLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self).mas_offset(2*Default_Space);
        make.top.mas_equalTo(self.statusLab.mas_bottom);
        make.height.mas_equalTo(17);
    }];
}
    
#pragma mark - Getter
- (UILabel *)statusLab{
    if (!_statusLab) {
        _statusLab = [[UILabel alloc] init];
        _statusLab.textColor = [UIColor whiteColor];
        _statusLab.font = UIFontCNMake(17);
        _statusLab.text = @"待收货";
    }
    return _statusLab;
}
    
- (UILabel *)timeLab{
    if (!_timeLab) {
        _timeLab = [[UILabel alloc] init];
        _timeLab.textColor = [UIColor whiteColor];
        _timeLab.font = UIFontCNMake(15);
        _timeLab.text = @"还有6天2小时自动确认";
    }
    return _timeLab;
}
@end
#pragma mark -
#pragma mark - CNLiveRefundNumView
@interface CNLiveRefundNumView ()
@property (nonatomic, strong) UIButton *chatBtn;
@property (nonatomic, strong) UILabel *numberLab;
@property (nonatomic, strong) UILabel *statusLab;
@end
@implementation CNLiveRefundNumView
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
        [self addSubview:self.chatBtn];
        [self addSubview:self.numberLab];
        [self addSubview:self.statusLab];
        [self p_addMasonry];
    }
    return self;
}
    
- (void)setList:(CNLiveOrderList *)list {
    CNLiveOrderListOrderItem *orderItem = list.orderItem;
    _numberLab.text = [NSString stringWithFormat:@"订单编号: %@", orderItem.orderId];
}
- (void)setStatusLabText:(NSString *)text {
    _statusLab.text = text;
}
- (void)p_addMasonry {
    [self.chatBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.mas_equalTo(self).mas_offset(Default_Space);
        make.size.mas_equalTo(CGSizeMake(40, 40));
    }];
    [self.numberLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.left.mas_equalTo(self.chatBtn.mas_right).mas_offset(Default_Space);
    }];
    
    [self.statusLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
    }];
    
}
    
#pragma mark - Getter
- (UIButton *)chatBtn{
    if (!_chatBtn) {
        _chatBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_chatBtn setImage:[UIImage imageNamed:@"icon_tabbar_lab"] forState:UIControlStateNormal];
    }
    return _chatBtn;
}
    
- (UILabel *)numberLab{
    if (!_numberLab) {
        _numberLab = [[UILabel alloc] init];
        _numberLab.font = UIFontCNMake(15);
    }
    return _numberLab;
}
    
- (UILabel *)statusLab{
    if (!_statusLab) {
        _statusLab = [[UILabel alloc] init];
        _statusLab.font = UIFontCNMake(15);
        _statusLab.textColor = kRedColor;
        _statusLab.textAlignment = NSTextAlignmentRight;
    }
    return _statusLab;
}
@end
#pragma mark -
#pragma mark - CNLiveOrderDetailStatusView
@interface CNLiveOrderDetailStatusView ()
@property (nonatomic, strong) UILabel *sumLab;
@property (nonatomic, strong) UILabel *numberLab;
@property (nonatomic, strong) UILabel *statusLab;
@property (nonatomic, strong) UILabel *receivingLab;
@property (nonatomic, strong) UIButton *copyingBtn;
@end
@implementation CNLiveOrderDetailStatusView
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = CNLiveColorWithHexString(KGrayColor);
        [self addSubview:self.statusLab];
        [self addSubview:self.numberLab];
        [self addSubview:self.sumLab];
        [self addSubview:self.receivingLab];
        [self addSubview:self.copyingBtn];
        [self p_addMasonry];
    }
    return self;
}
    
- (void)setList:(CNLiveOrderList *)list {
    _list = list;
    CNLiveOrderListOrderItem *orderItem = list.orderItem;
    CNLiveOrderRefundItem *refundItem = list.refundMsg;
    _numberLab.text = [NSString stringWithFormat:@"订单编号: %@", orderItem.orderId];
    if (orderItem.status == 0) {    //待确认
        _statusLab.text = @"交易状态: 待确认";
        _sumLab.text = [NSString stringWithFormat:@"实付金额: %.2f元 (包含服务费: %.2f元)", (float)orderItem.totalPrice, (float)orderItem.fee];
    }
    if (orderItem.status == 1) {    //待修改
        _statusLab.text = @"交易状态: 待修改";
        _sumLab.text = [NSString stringWithFormat:@"实付金额: %.2f元 (包含服务费: %.2f元)", (float)orderItem.totalPrice, (float)orderItem.fee];
    }
    if (orderItem.status == 2) {    //订单已取消
        _statusLab.text = @"交易状态: 订单已取消";
        _sumLab.text = [NSString stringWithFormat:@"实付金额: %.2f元 (包含服务费: %.2f元)", (float)orderItem.totalPrice , (float)orderItem.fee];
    }
    if (orderItem.status == 3) {    //待支付
        _statusLab.text = @"交易状态: 待付款";
        _sumLab.text = [NSString stringWithFormat:@"实付金额: %.2f元 (包含服务费: %.2f元)", (float)orderItem.totalPrice, (float)orderItem.fee];
    }
    
    if (orderItem.status == 4) {    //取消确认
        _statusLab.text = @"交易状态: 交易关闭";
        _sumLab.hidden = YES;
    }
    
    if (orderItem.status == 5) {    //待发货
        _statusLab.text = @"交易状态: 待发货";
        _sumLab.text = [NSString stringWithFormat:@"实付金额: %.2f元 (包含服务费: %.2f元)", (float)orderItem.totalPrice, (float)orderItem.fee];
        
        [self.sumLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.statusLab);
            make.top.mas_equalTo(self.numberLab.mas_bottom).mas_offset(9);
        }];
    }
    
    if (orderItem.status == 6) {    //待收货
        _statusLab.text = @"交易状态: 待收货";
        _receivingLab.text = [NSString stringWithFormat:@"收货时间: 还有5天自动确认"];
        _sumLab.text = [NSString stringWithFormat:@"实付金额: %.2f元 (包含服务费: %.2f元)", (float)orderItem.totalPrice, (float)orderItem.fee];
        
        [self.receivingLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.statusLab);
            make.top.mas_equalTo(self.numberLab.mas_bottom).mas_offset(9);
            make.height.mas_equalTo(17);
        }];
        
        [self.sumLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.statusLab);
            make.top.mas_equalTo(self.receivingLab.mas_bottom).mas_offset(9);
        }];
    }
    
    if (orderItem.status == 7) {    //已收货，若已评价显示交易成功，未评价显示待评价
        
        if (!orderItem.commentable) {
            _statusLab.text = @"交易状态: 交易成功";
        }
        else
        _statusLab.text = @"交易状态: 待评价";
        
        _sumLab.text = [NSString stringWithFormat:@"实付金额: %.2f元 (包含服务费: %.2f元)", (float)orderItem.totalPrice, (float)orderItem.fee];
        
        [self.receivingLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.statusLab);
            make.top.mas_equalTo(self.numberLab.mas_bottom).mas_offset(9);
            make.height.mas_equalTo(0);
        }];
        
        [self.sumLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.statusLab);
            make.top.mas_equalTo(self.numberLab.mas_bottom).mas_offset(9);
        }];
    }
    
    if (orderItem.status == 8 || orderItem.status == 9 || orderItem.status == 11) {   //确认退款和申请退款为退款中状态
        _statusLab.text = @"交易状态: 退款中";
        _sumLab.text = [NSString stringWithFormat:@"退款金额: %.2f元 (包含服务费: %.2f元)", (float)refundItem.refundSum, (float)orderItem.fee];
    }
    
    if (orderItem.status == 10) {   //退款失败
        _statusLab.text = @"交易状态: 退款失败";
        _sumLab.text = [NSString stringWithFormat:@"退款金额: %.2f元 (包含服务费: %.2f元)", (float)refundItem.refundSum, (float)orderItem.fee];
    }
    
    if (orderItem.status == 12) {   //退款成功
        _statusLab.text = @"交易状态: 退款成功";
        _sumLab.text = [NSString stringWithFormat:@"退款金额: %.2f元 (包含服务费: %.2f元)", (float)refundItem.refundSum, (float)orderItem.fee];
    }
    
    [self mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.top.mas_equalTo(0);
        make.width.mas_equalTo(kScreenWidth);
        make.bottom.mas_equalTo(self.sumLab.mas_bottom).mas_offset(21);
    }];
}
    
- (void)copyingBtnDidSelected {
    
    CNLiveOrderListOrderItem *orderItem = _list.orderItem;
    
    UIPasteboard*pasteboard = [UIPasteboard generalPasteboard];
    pasteboard.string = orderItem.orderId;
    [[HUDHelper sharedInstance] tipMessage:@"复制成功且可以粘贴对应编号"];
//    [QMUITips showWithText:@"复制成功且可以粘贴对应编号" inView:self hideAfterDelay:1.5f];
}
- (void)updateCutdown:(NSInteger)seconds {
    
    int days = (int)(seconds/(3600*24));
    int hours = (int)((seconds - days*24*3600)/3600);
    int minute = (int)(seconds - days*24*3600 - hours*3600)/60;
    
    if (days == 0) {
        
        if (hours == 0) {
            _receivingLab.text = [NSString stringWithFormat:@"收货时间: 还有%d分自动确认", minute];
        } else {
            _receivingLab.text = [NSString stringWithFormat:@"收货时间: 还有%d小时%d分自动确认", hours, minute];
        }
        
    } else {
        _receivingLab.text = [NSString stringWithFormat:@"收货时间: 还有%d天%d小时%d分自动确认", days, hours, minute];
    }
    
    NSLog(@"%@", _receivingLab.text);
    
}
- (void)p_addMasonry {
    
    [self.statusLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self).mas_offset(21);
        make.left.mas_equalTo(self).mas_offset(Default_Space);
    }];
    
    [self.numberLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.statusLab);
        make.top.mas_equalTo(self.statusLab.mas_bottom).mas_offset(9);
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
    }];
    
    [self.copyingBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(85*RATIO, 20*RATIO));
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
        make.centerY.mas_equalTo(self.statusLab.mas_centerY);
    }];
    
    [self.sumLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.statusLab);
        make.top.mas_equalTo(self.numberLab.mas_bottom).mas_offset(9);
    }];
    
}
    
#pragma mark - Getter
- (UILabel *)numberLab{
    if (!_numberLab) {
        _numberLab = [[UILabel alloc] init];
        _numberLab.font = UIFontCNMake(15);
        _numberLab.textColor = [UIColor whiteColor];
    }
    return _numberLab;
}
    
- (UILabel *)statusLab{
    if (!_statusLab) {
        _statusLab = [[UILabel alloc] init];
        _statusLab.font = UIFontCNMake(15);
        _statusLab.textColor = [UIColor whiteColor];
    }
    return _statusLab;
}
    
- (UILabel *)sumLab{
    if (!_sumLab) {
        _sumLab = [[UILabel alloc] init];
        _sumLab.font = UIFontCNMake(15);
        _sumLab.textColor = [UIColor whiteColor];
    }
    return _sumLab;
}
    
- (UILabel *)receivingLab{
    if (!_receivingLab) {
        _receivingLab = [[UILabel alloc] init];
        _receivingLab.font = UIFontCNMake(15);
        _receivingLab.textColor = [UIColor whiteColor];
    }
    return _receivingLab;
}
    
- (UIButton *)copyingBtn{
    if (!_copyingBtn) {
        _copyingBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_copyingBtn setTitle:@"复制编号" forState:UIControlStateNormal];
        [_copyingBtn setImage:[UIImage cnliveImageInBundleWithImageName:@"dd_fuzhi2" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]] forState:UIControlStateNormal];
        [_copyingBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        _copyingBtn.titleLabel.font = UIFontCNMake(14);
        [_copyingBtn setTitleEdgeInsets:UIEdgeInsetsMake(0, 5, 0, 0)];
        [_copyingBtn addTarget:self action:@selector(copyingBtnDidSelected) forControlEvents:UIControlEventTouchUpInside];
    }
    return _copyingBtn;
}
@end
#pragma mark -
#pragma mark - CNLiveContactDarenView
@interface CNLiveContactDarenView ()
@property (nonatomic, strong) UIButton *contactBtn;
@end
@implementation CNLiveContactDarenView
    
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
        [self addSubview:self.contactBtn];
        [self p_addMasonry];
    }
    return self;
}
    
- (void)contactBtnDidSelected {
    if (self.contactDarenBlock) {
        self.contactDarenBlock(_list);
    }
}
    
- (void)setList:(CNLiveOrderList *)list {
    _list = list;
}
    
- (void)p_addMasonry {
    
    [self.contactBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(120, 40));
        make.center.mas_equalTo(self.center);
    }];
    
}
    
#pragma mark - Getter
- (UIButton *)contactBtn{
    if (!_contactBtn) {
        _contactBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_contactBtn setImage:[UIImage cnliveImageInBundleWithImageName:@"dd_sixindaren" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]] forState:UIControlStateNormal];
         [_contactBtn setTitle:@"联系达人" forState:UIControlStateNormal];
        [_contactBtn setTitleColor:KTextBlackColor forState:UIControlStateNormal];
        _contactBtn.titleLabel.font = UIFontCNMake(14);
        [_contactBtn addTarget:self action:@selector(contactBtnDidSelected) forControlEvents:UIControlEventTouchUpInside];
        _contactBtn.titleEdgeInsets = UIEdgeInsetsMake(0, 10, 0, -10);
    }
    return _contactBtn;
}
@end
#pragma mark -
#pragma mark - CNLiveCurRefundPrecessView
@interface CNLiveCurRefundPrecessView : UIView
@property (nonatomic, strong) UILabel *titleLab;
@property (nonatomic, strong) UILabel *subTitleLab;
@end
@implementation CNLiveCurRefundPrecessView
- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
        [self addSubview:self.titleLab];
        [self addSubview:self.subTitleLab];
        [self p_addMasonry];
    }
    return self;
}
    
- (void)setTitle:(NSString *)title subTitle:(NSString *)subTitle {
    _titleLab.text = title;
    _subTitleLab.text = subTitle;
}
    
- (void)p_addMasonry {
    
    [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.mas_equalTo(self);
        make.height.mas_equalTo(self).multipliedBy(0.6);
    }];
    
    [self.subTitleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(self);
        make.top.mas_equalTo(self.titleLab.mas_bottom);
        make.height.mas_equalTo(self).multipliedBy(0.4);
    }];
}
    
#pragma mark - Getter
- (UILabel *)titleLab {
    if (!_titleLab) {
        _titleLab = [[UILabel alloc] init];
        _titleLab.font = UIFontCNMake(14);
        _titleLab.textColor = KUserInfoGrayColor;
        _titleLab.textAlignment = NSTextAlignmentCenter;
    }
    return _titleLab;
}
    
- (UILabel *)subTitleLab {
    if (!_subTitleLab) {
        _subTitleLab = [[UILabel alloc] init];
        _subTitleLab.font = UIFontCNMake(10);
        _subTitleLab.textColor = KUserInfoGrayColor;
        _subTitleLab.textAlignment = NSTextAlignmentCenter;
        _subTitleLab.adjustsFontSizeToFitWidth = YES;
    }
    return _subTitleLab;
}
@end
#pragma mark -
#pragma mark - CNLiveRefundProcessView
@interface CNLiveRefundProcessView ()
@property (nonatomic, strong) UILabel *titleLab;    //退款流程
@property (nonatomic, strong) UILabel *accountLab;  //退回到xx账户
@property (nonatomic, strong) UILabel *sumLab;      //金额
@property (nonatomic, strong) UIView *firstView;    //第一个圆点
@property (nonatomic, strong) UIView *sencondView;  //第二个圆点
@property (nonatomic, strong) UIView *thirdView;    //第三个圆点
@property (nonatomic, strong) UIView *leftLine;     //左边线
@property (nonatomic, strong) UIView *rightLine;    //右边线
@property (nonatomic, strong) CNLiveCurRefundPrecessView *sellerView;
@property (nonatomic, strong) CNLiveCurRefundPrecessView *platformView;
@property (nonatomic, strong) CNLiveCurRefundPrecessView *successView;
@property (nonatomic, strong) UIImageView *firstSuccView;
@property (nonatomic, strong) UIImageView *secondSuccView;
@property (nonatomic, strong) UIImageView *thirdSuccView;
@property (nonatomic, strong) UIView *splitLine;
@end

@implementation CNLiveRefundProcessView
    
- (instancetype)init{
    self = [super init];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
        [self addSubview:self.titleLab];
        [self addSubview:self.accountLab];
        [self addSubview:self.sumLab];
        [self addSubview:self.firstView];
        [self addSubview:self.sencondView];
        [self addSubview:self.thirdView];
        [self addSubview:self.leftLine];
        [self addSubview:self.rightLine];
        [self addSubview:self.sellerView];
        [self addSubview:self.platformView];
        [self addSubview:self.successView];
        [self addSubview:self.firstSuccView];
        [self addSubview:self.secondSuccView];
        [self addSubview:self.thirdSuccView];
        [self addSubview:self.splitLine];
        
    }
    return self;
}
    
- (void)layoutSubviews {
    
    [self p_addMasonry];
    
}
    
- (void)setList:(CNLiveOrderList *)list {
    
    CNLiveOrderRefundItem *refundItem = list.refundMsg;
    CNLiveOrderListOrderItem *orderItem = list.orderItem;
    
    if ([refundItem.payType isEqualToString:@"ali"]) {
        _accountLab.text = @"退回到支付宝";
    }
    else if ([refundItem.payType isEqualToString:@"wjj"])
    {
        _accountLab.text = @"退回网家家平台";
        
    }
    else if ([refundItem.payType isEqualToString:@"union"])
    {
        _accountLab.text = @"退回银行卡";
    }
    else if ([refundItem.payType isEqualToString:@"wechat"])
    {
        _accountLab.text = @"退回到微信";
    }
    
    _sumLab.text = [NSString stringWithFormat:@"%.2f元", (float)refundItem.refundSum];
    
    if (![NSString isEmpty:refundItem.sellerAcceptTime]) {
        
        _firstSuccView.hidden = NO;
        _secondSuccView.hidden = NO;
        _leftLine.backgroundColor = KYellowColor;
        
        [_sellerView setTitle:@"卖家退款" subTitle:refundItem.sellerAcceptTime];
        [_platformView setTitle:@"平台受理" subTitle:refundItem.sellerAcceptTime];
    } else {
        [_sellerView setTitle:@"卖家退款" subTitle:@""];
        [_platformView setTitle:@"平台受理" subTitle:@""];
    }
    
    if (orderItem.status == 12) {
        _thirdSuccView.hidden = NO;
        _firstSuccView.hidden = NO;
        _secondSuccView.hidden = NO;
        _leftLine.backgroundColor = KYellowColor;
        _rightLine.backgroundColor = KYellowColor;
        [_successView setTitle:@"退款成功" subTitle:refundItem.refundTime];
    }
}
    
- (void)p_addMasonry {
    
    [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self).mas_offset(15);
        make.top.mas_equalTo(self).mas_offset(20);
    }];
    
    [self.splitLine mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self).mas_equalTo(Default_Space);
        make.top.mas_equalTo(self.titleLab.mas_bottom).mas_offset(20);
        make.size.mas_equalTo(CGSizeMake(KScreenWidth-20, 0.4));
    }];
    
    [self.accountLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self).mas_offset(15);
        make.top.mas_equalTo(self.splitLine.mas_bottom).mas_offset(Default_Space);
    }];
    
    [self.sumLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.accountLab);
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
    }];
    
    [self.firstView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self).mas_offset(50);
        make.centerY.mas_equalTo(self.accountLab.mas_bottom).mas_offset(21.5);
        make.size.mas_equalTo(CGSizeMake(5, 5));
    }];
    
    [self.sencondView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(self.mas_centerX);
        make.centerY.mas_equalTo(self.accountLab.mas_bottom).mas_offset(21.5);
        make.size.mas_equalTo(CGSizeMake(5, 5));
    }];
    
    [self.thirdView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.mas_right).mas_offset(-50);
        make.centerY.mas_equalTo(self.accountLab.mas_bottom).mas_offset(21.5);
        make.size.mas_equalTo(CGSizeMake(5, 5));
    }];
    
    [self.leftLine mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.firstView.mas_centerX);
        make.right.mas_equalTo(self.sencondView.mas_centerX);
        make.centerY.mas_equalTo(self.firstView.mas_centerY);
        make.height.mas_equalTo(0.5);
    }];
    
    [self.rightLine mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.sencondView.mas_centerX);
        make.right.mas_equalTo(self.thirdView.mas_centerX);
        make.centerY.mas_equalTo(self.firstView.mas_centerY);
        make.height.mas_equalTo(0.5);
    }];
    
    CGFloat width = (KScreenWidth)/3;
    
    [self.sellerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.firstView.mas_bottom).mas_offset(5);
        make.size.mas_equalTo(CGSizeMake(width, 40));
        make.centerX.mas_equalTo(self.firstView.mas_centerX);
    }];
    
    [self.platformView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.firstView.mas_bottom).mas_offset(5);
        make.size.mas_equalTo(CGSizeMake(width, 40));
        make.centerX.mas_equalTo(self.sencondView.mas_centerX);
    }];
    
    [self.successView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.firstView.mas_bottom).mas_offset(5);
        make.size.mas_equalTo(CGSizeMake(width, 40));
        make.centerX.mas_equalTo(self.thirdView.mas_centerX);
    }];
    
    [self.firstSuccView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(13, 13));
        make.centerX.mas_equalTo(self.firstView.mas_centerX);
        make.centerY.mas_equalTo(self.firstView.mas_centerY);
    }];
    
    [self.secondSuccView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(13, 13));
        make.centerX.mas_equalTo(self.sencondView.mas_centerX);
        make.centerY.mas_equalTo(self.sencondView.mas_centerY);
    }];
    
    [self.thirdSuccView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(13, 13));
        make.centerX.mas_equalTo(self.thirdView.mas_centerX);
        make.centerY.mas_equalTo(self.thirdView.mas_centerY);
    }];
    
}
    
#pragma mark - Getter
- (UILabel *)titleLab{
    if (!_titleLab) {
        _titleLab = [[UILabel alloc] init];
        _titleLab.font = UIFontCNMake(15);
        _titleLab.textColor = KTextBlackColor;
        _titleLab.text = @"退款流程";
    }
    return _titleLab;
}
    
- (UIView *)splitLine{
    if (!_splitLine) {
        _splitLine = [[UIView alloc] init];
        _splitLine.backgroundColor = KGray195Color;
    }
    return _splitLine;
}
    
- (UILabel *)accountLab{
    if (!_accountLab) {
        _accountLab = [[UILabel alloc] init];
        _accountLab.font = UIFontCNMake(15);
        _accountLab.textColor = KTextBlackColor;
    }
    return _accountLab;
}
    
- (UILabel *)sumLab{
    if (!_sumLab) {
        _sumLab = [[UILabel alloc] init];
        _sumLab.textAlignment = NSTextAlignmentRight;
        _sumLab.font = UIFontCNMake(15);
        _sumLab.textColor = KTextBlackColor;
        
    }
    return _sumLab;
}
    
- (UIView *)firstView{
    if (!_firstView) {
        _firstView = [[UIView alloc] init];
        _firstView.layer.cornerRadius = 2.5;
        _firstView.backgroundColor = kLightGrayColor;
    }
    return _firstView;
}
    
- (UIView *)sencondView{
    if (!_sencondView) {
        _sencondView = [[UIView alloc] init];
        _sencondView.layer.cornerRadius = 2.5;
        _sencondView.backgroundColor = kLightGrayColor;
    }
    return _sencondView;
}
    
- (UIView *)thirdView{
    if (!_thirdView) {
        _thirdView = [[UIView alloc] init];
        _thirdView.layer.cornerRadius = 2.5;
        _thirdView.backgroundColor = kLightGrayColor;
    }
    return _thirdView;
}
    
- (UIView *)leftLine{
    if (!_leftLine) {
        _leftLine = [[UIView alloc] init];
        _leftLine.backgroundColor = kLightGrayColor;
    }
    return _leftLine;
}
    
- (UIView *)rightLine{
    if (!_rightLine) {
        _rightLine = [[UIView alloc] init];
        _rightLine.backgroundColor = kLightGrayColor;
    }
    return _rightLine;
}
    
- (CNLiveCurRefundPrecessView *)sellerView{
    if (!_sellerView) {
        _sellerView = [[CNLiveCurRefundPrecessView alloc] init];
    }
    return _sellerView;
}
    
- (CNLiveCurRefundPrecessView *)platformView{
    if (!_platformView) {
        _platformView = [[CNLiveCurRefundPrecessView alloc] init];
    }
    return _platformView;
}
    
- (CNLiveCurRefundPrecessView *)successView{
    if (!_successView) {
        _successView = [[CNLiveCurRefundPrecessView alloc] init];
    }
    return _successView;
}
    
- (UIImageView *)firstSuccView{
    if (!_firstSuccView) {
        _firstSuccView = [[UIImageView alloc] init];
        _firstSuccView.image = [UIImage cnliveImageInBundleWithImageName:@"dd_tuikuanchenggong" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]];
        _firstSuccView.hidden = YES;
    }
    return _firstSuccView;
}
    
- (UIImageView *)secondSuccView{
    if (!_secondSuccView) {
        _secondSuccView = [[UIImageView alloc] init];
        _secondSuccView.image = [UIImage cnliveImageInBundleWithImageName:@"dd_tuikuanchenggong" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]];
        _secondSuccView.hidden = YES;
    }
    return _secondSuccView;
}
    
- (UIImageView *)thirdSuccView{
    if (!_thirdSuccView) {
        _thirdSuccView = [[UIImageView alloc] init];
        _thirdSuccView.image = [UIImage cnliveImageInBundleWithImageName:@"dd_tuikuanchenggong" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]];
        _thirdSuccView.hidden = YES;
    }
    return _thirdSuccView;
}
@end
#pragma mark -
#pragma mark - CNRefundFailView
@interface CNLiveRefundFailView ()
    
@property (nonatomic, strong) UILabel *reasonLab;
    
@end

@implementation CNLiveRefundFailView
    
- (instancetype)initWithFrame:(CGRect)frame
    {
        self = [super initWithFrame:frame];
        if (self) {
            self.backgroundColor = [UIColor whiteColor];
            [self addSubview:self.reasonLab];
            [self p_addMasonry];
        }
        return self;
    }
    
- (void)setList:(CNLiveOrderList *)list {
    CNLiveOrderRefundItem *refundItem = list.refundMsg;
    _reasonLab.text = [NSString stringWithFormat:@"退款失败原因: %@", refundItem.reasonForRefusal];
    
    CGSize size = [_reasonLab.text textSizeIn:CGSizeMake(KScreenWidth-30, HUGE_VAL) font:UIFontCNMake(15)];
    
    if (size.height < 55) {
        
        [self mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(55);
        }];
        
    } else {
        [self mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(self.reasonLab.mas_bottom).mas_offset(20);
        }];
    }
    
}
    
- (void)p_addMasonry {
    
    [self.reasonLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.left.mas_equalTo(15);
        make.right.mas_equalTo(self.mas_right).mas_offset(-15);
    }];
    
}
    
#pragma mark - Getter
- (UILabel *)reasonLab
    {
        if (!_reasonLab) {
            _reasonLab = [[UILabel alloc] init];
            _reasonLab.font = UIFontCNMake(15);
            _reasonLab.textColor = KOrderRedColor;
            _reasonLab.numberOfLines = 0;
        }
        return _reasonLab;
    }
    
@end
#pragma mark -
#pragma mark - CNRefundReasonView
@interface CNLiveRefundReasonView ()
@property (nonatomic, strong) UILabel *reasonLab;
@end

@implementation CNLiveRefundReasonView
- (instancetype)initWithFrame:(CGRect)frame
    {
        self = [super initWithFrame:frame];
        if (self) {
            self.backgroundColor = [UIColor whiteColor];
            [self addSubview:self.reasonLab];
            [self addSubview:self.reasonBtn];
            [self p_addMasonry];
        }
        return self;
    }
    
- (void)setReasonText:(NSString *)text showMore:(BOOL)show {
    _reasonBtn.hidden = !show;
    _reasonLab.text = text;
}
    
- (void)moreBtnDidSelected {
    if (self.handle) {
        self.handle();
    }
}
    
- (void)p_addMasonry {
    
    [self.reasonLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.left.mas_equalTo(self).mas_offset(Default_Space);
        make.width.mas_equalTo(66);
    }];
    
    [self.reasonBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.left.mas_equalTo(self.reasonLab.mas_right).mas_offset(10);
        make.right.mas_equalTo(self.mas_right).mas_offset(-16);
        make.height.mas_equalTo(29);
    }];
    
}
    
#pragma mark - Getter
- (UILabel *)reasonLab
    {
        if (!_reasonLab) {
            _reasonLab = [[UILabel alloc] init];
            _reasonLab.textColor = KTextBlackColor;
            _reasonLab.font = UIFontCNMake(15);
            _reasonLab.text = @"退款原因: ";
        }
        return _reasonLab;;
    }
    
- (CNLiveSelectRefundButton *)reasonBtn
    {
        if (!_reasonBtn) {
            _reasonBtn = [CNLiveSelectRefundButton buttonWithType:UIButtonTypeCustom];
            [_reasonBtn setTitle:@"点击选取退款原因" forState:UIControlStateNormal];
            [_reasonBtn setTitleColor:KGray153Color forState:UIControlStateNormal];
            [_reasonBtn setImage:[UIImage cnliveImageInBundleWithImageName:@"dd_xialajiantou" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]] forState:UIControlStateNormal];
            [_reasonBtn addTarget:self action:@selector(moreBtnDidSelected) forControlEvents:UIControlEventTouchUpInside];
        }
        return _reasonBtn;
}
@end
@interface CNLiveRefundSumView ()<UITextFieldDelegate>
    
@property (nonatomic, strong) UILabel *titleLab;
    
@end

@implementation CNLiveRefundSumView{
    BOOL isHaveDian;
}
- (instancetype)initWithFrame:(CGRect)frame
    {
        self = [super initWithFrame:frame];
        if (self) {
            self.backgroundColor = [UIColor whiteColor];
            [self addSubview:self.titleLab];
            [self addSubview:self.sumTextField];
        }
        return self;
    }
    
- (void)layoutSubviews {
    [self p_addMasonry];
}
    
- (void)p_addMasonry {
    
    [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.left.mas_equalTo(self.mas_left).mas_offset(Default_Space);
    }];
    
    [self.sumTextField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.left.mas_equalTo(self.titleLab.mas_right).mas_offset(Default_Space);
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
    }];
    
}
    
#pragma mark - Getter
- (UILabel *)titleLab
    {
        if (!_titleLab) {
            _titleLab = [[UILabel alloc] init];
            _titleLab.font = UIFontCNMake(15);
            _titleLab.textColor = KTextBlackColor;
            _titleLab.text = @"退款金额: ";
        }
        return _titleLab;
    }
    
- (UITextField *)sumTextField
    {
        if (!_sumTextField) {
            _sumTextField = [[UITextField alloc] init];
            _sumTextField.keyboardType = UIKeyboardTypeDecimalPad;
            _sumTextField.placeholder = @"0.00";
            _sumTextField.textColor = KTextBlackColor;
            _sumTextField.delegate = self;
            _sumTextField.font = UIFontCNMake(15);
        }
        return _sumTextField;
    }
- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(nonnull NSString *)string{
    if ([textField.text rangeOfString:@"."].location == NSNotFound) {
        isHaveDian = NO;
    }
    
    if ([string length] > 0) {
        
        unichar single = [string characterAtIndex:0];//当前输入的字符
        if ((single >= '0' && single <= '9') || single == '.') {//数据格式正确
            
            //首字母不能为0和小数点
            if([textField.text length] == 0){
                if(single == '.') {
                    //                   第一个数字不能为小数点
                    [textField.text stringByReplacingCharactersInRange:range withString:@""];
                    return NO;
                }
            }
            //输入的字符是否是小数点
            if (single == '.') {
                if(!isHaveDian)//text中还没有小数点
                {
                    isHaveDian = YES;
                    return YES;
                    
                }else{
                    //                    已经输入过小数点了
                    [textField.text stringByReplacingCharactersInRange:range withString:@""];
                    return NO;
                }
            }else{
                if (isHaveDian) {//存在小数点
                    
                    //判断小数点的位数
                    NSRange ran = [textField.text rangeOfString:@"."];
                    if (range.location - ran.location <= 2) {
                        return YES;
                    }else{
                        //                       最多输入两位小数
                        return NO;
                    }
                }else{
                    return YES;
                }
            }
        }else{//输入的数据格式不正确
            //            输入的格式不正确
            [textField.text stringByReplacingCharactersInRange:range withString:@""];
            return NO;
        }
    }
    else
    {
        return YES;
    }
}
    @end


@interface CNLiveRefundNoteView ()<UITextFieldDelegate>
    
@property (nonatomic, strong) UILabel *titleLab;
    
@end

@implementation CNLiveRefundNoteView
    
- (instancetype)initWithFrame:(CGRect)frame
    {
        self = [super initWithFrame:frame];
        if (self) {
            self.backgroundColor = [UIColor whiteColor];
            [self addSubview:self.titleLab];
            [self addSubview:self.noteTextField];
        }
        return self;
    }
    
- (void)layoutSubviews {
    [self p_addMasonry];
}
    
#pragma mark - UITextFieldDelegate
- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    
    if (textField == self.noteTextField) {
        
        if (range.length == 1 && string.length == 0) {
            return YES;
        }
        
        else if (self.noteTextField.text.length >= 200) {
            self.noteTextField.text = [textField.text substringToIndex:200];
            return NO;
        }
    }
    return YES;
}
    
- (void)p_addMasonry {
    
    [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.left.mas_equalTo(self.mas_left).mas_offset(Default_Space);
        make.width.mas_equalTo(70);
    }];
    
    [self.noteTextField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.mas_centerY);
        make.left.mas_equalTo(self.titleLab.mas_right).mas_offset(Default_Space);
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
    }];
    
}
    
#pragma mark - Getter
- (UILabel *)titleLab
    {
        if (!_titleLab) {
            _titleLab = [[UILabel alloc] init];
            _titleLab.textColor = KTextBlackColor;
            _titleLab.font = UIFontCNMake(15);
            _titleLab.text = @"退款说明: ";
        }
        return _titleLab;
    }
    
- (UITextField *)noteTextField
    {
        if (!_noteTextField) {
            _noteTextField = [[UITextField alloc] init];
            _noteTextField.placeholder = @"选填（文字限制在200字以内）";
            _noteTextField.textColor = KTextBlackColor;
            _noteTextField.font = UIFontCNMake(15);
            _noteTextField.clearButtonMode = UITextFieldViewModeWhileEditing;
            _noteTextField.delegate = self;
        }
        return _noteTextField;
    }
    
    
    
    @end


#pragma mark -
#pragma mark - CNLiveRefundReasonAndNoteView
@interface CNLiveRefundReasonAndNoteView ()
@property (nonatomic, strong) UILabel *noteLab;
@property (nonatomic, strong) UILabel *reasonLab;
@end

@implementation CNLiveRefundReasonAndNoteView
    
- (instancetype)initWithFrame:(CGRect)frame
    {
        self = [super initWithFrame:frame];
        if (self) {
            self.backgroundColor = [UIColor whiteColor];
            [self addSubview:self.noteLab];
            [self addSubview:self.reasonLab];
            [self p_addMasonry];
        }
        return self;
    }
    
- (void)setList:(CNLiveOrderList *)list {
    
    CNLiveOrderRefundItem *refundItem = list.refundMsg;
    NSString *note = [NSString isEmpty:refundItem.note] ? @"无" : refundItem.note;
    _noteLab.text = [NSString stringWithFormat:@"退款说明: %@", note];
    _reasonLab.text = [NSString stringWithFormat:@"退款原因: %@", refundItem.cause];
    [self mas_updateConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(self.noteLab.mas_bottom).mas_offset(15);
    }];
    
}
    
- (void)p_addMasonry {
    
    [self.reasonLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self).mas_offset(15);
        make.left.mas_equalTo(self).mas_offset(Default_Space);
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
    }];
    
    [self.noteLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.reasonLab.mas_bottom).mas_offset(Default_Space);
        make.left.mas_equalTo(self).mas_offset(Default_Space);
        make.right.mas_equalTo(self.mas_right).mas_offset(-Default_Space);
    }];
    
}
    
#pragma mark - Getter
- (UILabel *)noteLab
    {
        if (!_noteLab) {
            _noteLab = [[UILabel alloc] init];
            _noteLab.font = UIFontCNMake(14);
            _noteLab.textColor = KTextBlackColor;
            _noteLab.numberOfLines = 0;
        }
        return _noteLab;
    }
    
- (UILabel *)reasonLab
    {
        if (!_reasonLab) {
            _reasonLab = [[UILabel alloc] init];
            _reasonLab.font = UIFontCNMake(14);
            _reasonLab.textColor = KTextBlackColor;
            _reasonLab.numberOfLines = 0;
        }
        return _reasonLab;
    }
    
@end


#pragma mark -
#pragma mark - CNLiveRefundVoucherView
@interface CNLiveRefundVoucherView ()
    
@property (nonatomic, strong) UILabel *titleLab;
@property (nonatomic, strong) CNLiveVoucherView *voucherView;
@end

@implementation CNLiveRefundVoucherView
    
- (instancetype)initWithFrame:(CGRect)frame
    {
        self = [super initWithFrame:frame];
        if (self) {
            self.backgroundColor = [UIColor whiteColor];
            [self addSubview:self.titleLab];
        }
        return self;
    }
    
- (void)setList:(CNLiveOrderList *)list {
    
    CNLiveOrderRefundItem *refundItem = list.refundMsg;
    
    if (refundItem.imgPathArray.count > 0) {
        
        [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self).mas_offset(15);
            make.top.mas_equalTo(self).mas_offset(15);
            make.right.mas_equalTo(self).mas_offset(-15);
        }];
        
        self.voucherView.dataSource = refundItem.imgPathArray;
        
        CGFloat voucher_width = kScreenWidth-2*10;
        CGFloat image_width = (voucher_width-2*20)/3;
        CGFloat voucher_height = 0.0;
        
        if (refundItem.imgPathArray.count == 0) {
            voucher_height = 0;
        }else if (refundItem.imgPathArray.count <= 3) {
            voucher_height = image_width;
        }else if (refundItem.imgPathArray.count > 3 && refundItem.imgPathArray.count <= 6){
            voucher_height = 2*image_width+20;
        }else  if (refundItem.imgPathArray.count > 6 && refundItem.imgPathArray.count <= 9){
            voucher_height = 3*image_width+2*20;
        }
        
        [self addSubview:self.voucherView];
        
        [self.voucherView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self).mas_offset(Default_Space);
            make.top.mas_equalTo(self.titleLab.mas_bottom).mas_offset(11);
            make.size.mas_equalTo(CGSizeMake(voucher_width, voucher_height));
        }];
        
        [self mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(self.voucherView.mas_bottom).mas_offset(2*Default_Space);
        }];
        
    }
    
}
    
#pragma mark - Getter
- (UILabel *)titleLab
    {
        if (!_titleLab) {
            _titleLab = [[UILabel alloc] init];
            _titleLab.font = UIFontCNMake(14);
            _titleLab.textColor = KTextBlackColor;
            _titleLab.text = @"上传凭证";
            _titleLab.numberOfLines = 0;
        }
        return _titleLab;
    }
    
- (CNLiveVoucherView *)voucherView
    {
        if (!_voucherView) {
            _voucherView = [[CNLiveVoucherView alloc] init];
            __weak typeof(self) weakSelf = self;
            _voucherView.picClick = ^(NSArray *imageViews, NSArray *urlsArr,NSArray *thumbUrlsArr, SDAnimatedImageView *selectedView,NSInteger index) {
                //            if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(picSelected:urls:selectedView:)]) {
                //                [weakSelf.delegate picSelected:imageViews urls:urlsArr selectedView:selectedView];
                //            }
                if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(picSelected:urls:thumbUrlsArr:selectedView:Index:)]) {
                    [weakSelf.delegate picSelected:imageViews urls:urlsArr thumbUrlsArr:thumbUrlsArr selectedView:selectedView Index:index];
                }
            };
        }
        return _voucherView;
    }
    
@end


#import "CNLiveStarsControl.h"
@interface CNLiveEvaluateStarView ()<CNStarsControlDelegate>
    
    @property (nonatomic, strong) CNLiveStarsControl *starsControlView;
    @property (nonatomic, strong) UIImageView *iconImgView;
    @property (nonatomic, strong) UILabel *scoreLab;
    @property (nonatomic, strong) UILabel *titleLab;
    
    @end

@implementation CNLiveEvaluateStarView
    
- (instancetype)initWithFrame:(CGRect)frame
    {
        self = [super initWithFrame:frame];
        if (self) {
            self.backgroundColor = [UIColor whiteColor];
            [self addSubview:self.iconImgView];
            [self addSubview:self.titleLab];
            [self addSubview:self.starsControlView];
            [self addSubview:self.scoreLab];
        }
        return self;
    }
    
- (void)setList:(CNLiveOrderList *)list {
    CNLiveOrderListIconBean *icon = list.iconBean;
//    [_iconImgView sd_setImageWithURL:[NSURL URLWithString:icon.image] placeholderImage:kDefaultUserIcon];
}
    
- (void)starsControl:(CNLiveStarsControl *)starsControl didChangeScore:(CGFloat)score {
    _scoreLab.text = [NSString stringWithFormat:@"%.1f分",2*score];
    
    if (self.delagete && [self.delagete respondsToSelector:@selector(updateScore:)]) {
        [self.delagete updateScore:score];
    }
    
}
    
    
#pragma mark - Getter
- (UIImageView *)iconImgView
    {
        if (!_iconImgView) {
            _iconImgView = [[UIImageView alloc] initWithFrame:CGRectMake(10, 21, 50, 50)];
            _iconImgView.backgroundColor = kRedColor;
            _iconImgView.layer.masksToBounds = YES;
            _iconImgView.layer.cornerRadius = 25;
        }
        return _iconImgView;
    }
    
- (UILabel *)scoreLab
    {
        if (!_scoreLab) {
            _scoreLab = [[UILabel alloc] initWithFrame:CGRectMake(KScreenWidth-60, 50, 50, 20)];
            _scoreLab.font = UIFontCNMake(15);
            _scoreLab.textColor = KYellowColor;
            _scoreLab.textAlignment = NSTextAlignmentRight;
            _scoreLab.text = @"6.0分";
        }
        return _scoreLab;
    }
    
- (UILabel *)titleLab
    {
        if (!_titleLab) {
            _titleLab = [[UILabel alloc] initWithFrame:CGRectMake(_iconImgView.right+19, 20, 100, 20)];
            _titleLab.font = UIFontCNMake(15);
            _titleLab.textColor = KTextBlackColor;
            _titleLab.text = @"达人评分";
        }
        return _titleLab;
    }
    
- (CNLiveStarsControl *)starsControlView
    {
        if (!_starsControlView) {
            _starsControlView = [[CNLiveStarsControl alloc]initWithFrame:CGRectMake(_iconImgView.right+19, 36, 185 , 55) stars:5 starSize:CGSizeMake(25, 25) noramlStarImage:[UIImage cnliveImageInBundleWithImageName:@"drd_xing_kong" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]] highlightedStarImage:[UIImage cnliveImageInBundleWithImageName:@"drd_xing_quan" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]]];
            _starsControlView.delegate = self;
            _starsControlView.allowFraction = YES;
            _starsControlView.score = 3.f;
        }
        return _starsControlView;
    }
    @end



#pragma mark -
#pragma mark - CNOrderTimeView
@interface CNLiveOrderTimeView ()
    
    @property (nonatomic, strong) UILabel *timeLab;
    
    @end

@implementation CNLiveOrderTimeView
    
- (instancetype)initWithFrame:(CGRect)frame
    {
        self = [super initWithFrame:frame];
        if (self) {
            self.backgroundColor = kWhiteColor;
            [self addSubview:self.timeLab];
            [self p_addMasonry];
        }
        return self;
    }
    
- (void)setList:(CNLiveOrderList *)list {
    
    CNLiveOrderListOrderItem *item = list.orderItem;
    NSMutableString *timeText = [[NSMutableString alloc] init];
    
    //创建时间
    if (![NSString isEmpty:item.createTime]) {
        [timeText appendString:[NSString stringWithFormat:@"创建时间：%@", item.createTime]];
    }
    
    //确认时间
    if (![NSString isEmpty:item.confirmTime]) {
        [timeText appendString:[NSString stringWithFormat:@"\n确认时间：%@", item.confirmTime]];
    }
    
    //付款时间
    if (![NSString isEmpty:item.payTime]) {
        [timeText appendString:[NSString stringWithFormat:@"\n支付时间：%@", item.payTime]];
    }
    
    //发货时间
    if (![NSString isEmpty:item.deliveryTime]) {
        [timeText appendString:[NSString stringWithFormat:@"\n发货时间：%@", item.deliveryTime]];
    }
    
    //收货时间
    if (![NSString isEmpty:item.takeDeliveryTime]) {
        [timeText appendString:[NSString stringWithFormat:@"\n收货时间：%@", item.takeDeliveryTime]];
    }
    
    NSMutableParagraphStyle *paraStyle = [[NSMutableParagraphStyle alloc] init];
    paraStyle.lineSpacing = 5;
    NSDictionary *dic = @{NSFontAttributeName:UIFontCNMake(12), NSParagraphStyleAttributeName:paraStyle};
    NSAttributedString *attributeStr = [[NSAttributedString alloc] initWithString:timeText attributes:dic];
    
    _timeLab.attributedText = attributeStr;
    
    [self mas_updateConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(self.timeLab.mas_bottom).mas_offset(13);
    }];
}
    
- (void)p_addMasonry {
    
    [self.timeLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self).mas_offset(14);
        make.top.mas_equalTo(self).mas_offset(14);
        make.right.mas_equalTo(self.mas_right).mas_offset(-14);
    }];
    
}
    
#pragma mark - Getter
- (UILabel *)timeLab
    {
        if (!_timeLab) {
            _timeLab = [[UILabel alloc] init];
            _timeLab.textColor = KGray153Color;
            _timeLab.font = UIFontCNMake(12);
            _timeLab.numberOfLines = 0;
        }
        return _timeLab;
    }
    
    @end




