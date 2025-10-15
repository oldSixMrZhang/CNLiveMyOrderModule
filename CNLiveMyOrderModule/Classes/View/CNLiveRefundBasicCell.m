//
//  CNLiveRefundBasicCell.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/28.
//

#import "CNLiveRefundBasicCell.h"
#import <Masonry/Masonry.h>
#import "ColorMacro.h"
#import "CNLiveDefinesHeader.h"
#import "CNLiveOrderList.h"
#import "CNLiveSelectRefundButton.h"
#import "UIImage+Bundle.h"
#import "CNLiveVoucherView.h"
#import <SDWebImage/SDWebImage.h>
#import "CNLiveSelectedRefundReasonView.h"
#import "CNLiveUploadVoucher.h"
#import "UIImage+CNLiveAdd.h"
#import "UIImage+Bundle.h"
#import <QMUIKit/QMUIKit.h>
#define KDefaultLeftSpace  15
#define KDefaultBottomSpace 10
@interface CNLiveRefundBasicCell ()
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *detailLabel;
@property (nonatomic, strong) NSIndexPath *indexPath;
@end

@implementation CNLiveRefundBasicCell
//基本信息那一栏的cell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier  indexPath:(NSIndexPath *)indexPath{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.indexPath = indexPath;
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self addSubViews];
    }
    return self;
}
- (void)addSubViews {
    __weak typeof(self) weakSelf = self;
    [self.contentView addSubview:self.titleLabel];
    [self.contentView addSubview:self.detailLabel];
    [_titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(weakSelf.contentView.mas_left).offset(KDefaultLeftSpace);
        make.top.mas_equalTo(weakSelf.contentView.mas_top).offset (10);
        make.width.mas_equalTo(weakSelf.width).multipliedBy(0.2);
        make.height.mas_equalTo(15);
    }];
    [_detailLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(weakSelf.contentView.mas_right).offset(-KDefaultLeftSpace);
        make.top.mas_equalTo(weakSelf.contentView.mas_top).offset (10);
        make.width.mas_equalTo(weakSelf.width).multipliedBy(0.2);
        make.height.mas_equalTo(15);
    }];
}
#pragma mark - getterAndSetter
- (void)setText:(NSString *)text {
    _text = text;
    self.titleLabel.text = text;
}
- (void)setList:(CNLiveOrderList *)list {
    _list = list;
    CNLiveOrderListOrderItem *orderItem = list.orderItem;
    if (self.indexPath.row == 2) {
        self.detailLabel.text = orderItem.categoryName;
    }else if (self.indexPath.row == 3){
        self.detailLabel.text = [NSString stringWithFormat:@"%.2f",(float)orderItem.fee];
    }else if (self.indexPath.row == 4) {
        self.detailLabel.text = [NSString stringWithFormat:@"%.2f",orderItem.freight];
    }else if (self.indexPath.row == 5){
        self.detailLabel.text = orderItem.distributionContent;
    }
}
- (UILabel *)titleLabel {
    if (!_titleLabel) {
        _titleLabel = [[UILabel alloc]init];
        _titleLabel.font = [UIFont systemFontOfSize:15.0f];
        _titleLabel.textAlignment = NSTextAlignmentLeft;
    }
    return _titleLabel;
}
- (UILabel *)detailLabel {
    if (!_detailLabel) {
        _detailLabel = [[UILabel alloc]init];
        _detailLabel.font = [UIFont systemFontOfSize:15.0f];
        _detailLabel.textAlignment = NSTextAlignmentRight;
    }
    return _detailLabel;
}
@end
//基本信息里,价钱那一栏
@interface CNLiveRefundBasicPriceCell ()
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) UILabel *priceLabel;
@property (nonatomic, strong) UILabel *numberLabel;
@end

@implementation CNLiveRefundBasicPriceCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self addSubViews];
    }
    return self;
}
- (void)addSubViews {
    __weak typeof(self) weakSelf = self;
    [self.contentView addSubview:self.nameLabel];
    [self.contentView addSubview:self.priceLabel];
    [self.contentView addSubview:self.numberLabel];
    [_nameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(weakSelf.contentView.mas_left).offset(KDefaultLeftSpace);
        make.top.mas_equalTo(weakSelf.contentView.mas_top).offset(KDefaultBottomSpace);
        make.height.mas_equalTo(15);
        make.width.mas_equalTo(60);
        
    }];
    [_priceLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(weakSelf.contentView.mas_left).offset(KDefaultLeftSpace);
        make.top.mas_equalTo(weakSelf.nameLabel.mas_bottom).offset(KDefaultBottomSpace);
        make.height.mas_equalTo(15);
        make.width.mas_equalTo(60);
    }];
    [_numberLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(weakSelf.contentView.mas_right).offset(-KDefaultLeftSpace);
        make.top.mas_equalTo(weakSelf.nameLabel.mas_bottom).offset(KDefaultBottomSpace);
        make.height.mas_equalTo(15);
        make.width.mas_equalTo(60);
    }];
}
#pragma mark - getterAndSetter
- (void)setList:(CNLiveOrderList *)list {
    _list = list;
    for (CNLiveEditGoodsModel *model in list.orderItem.goodsInfo) {
        _nameLabel.text = model.title ;
        _priceLabel.text = [NSString stringWithFormat:@"¥ %.2f", model.price];
        _numberLabel.text = [NSString stringWithFormat:@"x %ld", (long)model.quantity];
        NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:_priceLabel.text];
           [string addAttribute:NSFontAttributeName value:UIFontCNMake(13) range:NSMakeRange(0, 1)];
           _priceLabel.attributedText = string;
    }
    
}
#pragma -Lazy
- (UILabel *)nameLabel {
    if (!_nameLabel) {
        _nameLabel = [[UILabel alloc]init];
        _nameLabel.font = [UIFont systemFontOfSize:15.0f];
        _nameLabel.textColor = KTextBlackColor;
        _nameLabel.text = @"啦啦啦";
        _nameLabel.textAlignment = NSTextAlignmentLeft;
    }
    return _nameLabel;
}
- (UILabel *)priceLabel {
    if (!_priceLabel) {
        _priceLabel = [[UILabel alloc]init];
        _priceLabel.font = [UIFont systemFontOfSize:15.0f];
        _priceLabel.textColor = KTextBlackColor;
        _priceLabel.text = @"0.0.1";
        _priceLabel.textAlignment = NSTextAlignmentLeft;
    }
    return _priceLabel;
}
- (UILabel *)numberLabel {
    if (!_numberLabel) {
        _numberLabel = [[UILabel alloc]init];
        _numberLabel.font = [UIFont systemFontOfSize:15.0f];
        _numberLabel.textColor = KTextBlackColor;
        _numberLabel.textAlignment = NSTextAlignmentRight;
        _numberLabel.text = @"1";
    }
    return _numberLabel;
}
@end
//是否可以退款那一栏的cell
@interface CNLiveCanOrNoRefundCell ()
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *detaielLabel;
@end
@implementation CNLiveCanOrNoRefundCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self addSubViews];
    }
    return self;
}
#pragma mark - Init
- (void)addSubViews {
    __weak typeof(self) weakSelf = self;
    [self.contentView addSubview:self.titleLabel];
    [self.contentView addSubview:self.detaielLabel];
    [_titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(weakSelf.contentView.mas_left).offset(KDefaultLeftSpace);
        make.top.mas_equalTo(weakSelf.contentView.mas_top).offset (10);
        make.width.mas_equalTo(weakSelf.width).multipliedBy(0.2);
        make.height.mas_equalTo(15);
    }];
    [_detaielLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(weakSelf.contentView.mas_right).offset(-KDefaultLeftSpace);
        make.top.mas_equalTo(weakSelf.contentView.mas_top).offset (10);
        make.width.mas_equalTo(weakSelf.width).multipliedBy(0.2);
        make.height.mas_equalTo(15);
    }];
}
- (void)setList:(CNLiveOrderList *)list {
    _list = list;
    CNLiveOrderListOrderItem *orderItem = list.orderItem;
    self.detaielLabel.text = orderItem.refundable == true ? @"是":@"否";
}
#pragma mark -Lazy
- (UILabel *)titleLabel {
    if (!_titleLabel) {
       _titleLabel = [[UILabel alloc]init];
       _titleLabel.font = [UIFont systemFontOfSize:15.0f];
       _titleLabel.textAlignment = NSTextAlignmentLeft;
        _titleLabel.text = @"是否可以退款";
        
    }
    return _titleLabel;
}
- (UILabel *)detaielLabel {
    if (!_detaielLabel) {
        _detaielLabel = [[UILabel alloc]init];
        _detaielLabel.font = [UIFont systemFontOfSize:15.0f];
        _detaielLabel.textAlignment = NSTextAlignmentRight;
        _detaielLabel.text = @"是";
    }
    return _detaielLabel;
}
@end
//商品总价那一栏
@interface CNLiveRefundGoodsPriceCell ()
@property (nonatomic, strong) UILabel *titleLabel ;//前面展示
@property (nonatomic, strong) UILabel *detaielLabel; //后面的具体Label
@property (nonatomic, strong) UIView  *lineView;
@property (nonatomic, strong) UILabel *amountLabel; //实付金额
@property (nonatomic, strong) UILabel *priceLabel; //具体实付金额
@property (nonatomic, strong) NSArray *titles;
@property (nonatomic, strong) NSMutableArray *detaielArray; //存放后面Label的数组
@end
@implementation CNLiveRefundGoodsPriceCell
- (void)dealloc {
    NSLog(@"商品总价那一栏走了dealloc了吗");
}
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self addSubViews];
        self.backgroundColor = [UIColor whiteColor];
    }
    return self;
}
#pragma mark - init
- (void)addSubViews {
    self.titles = @[@"商品总价",@"运费(快递)",@"服务费"];
    for (int i = 0; i < self.titles.count ; i++) {
        UILabel *titleLabel = [[UILabel alloc]init];
        titleLabel.frame = CGRectMake(10, 20 +i*(10+2), 70, 10);
        titleLabel.font = [UIFont systemFontOfSize:12.0f];
        titleLabel.textColor = KGray153Color;
        titleLabel.text = self.titles[i];
        titleLabel.textAlignment = NSTextAlignmentLeft;
        self.titleLabel = titleLabel;
        [self.contentView addSubview:titleLabel];
    }
    for (int i = 0; i < 3; i++) {
        UILabel *detaielLabel = [[UILabel alloc]init];
        detaielLabel.frame = CGRectMake(KScreenWidth - 60, 20+ i*(10+2), 50, 10);
        detaielLabel.font = [UIFont systemFontOfSize:12.0f];
        detaielLabel.textColor = KGray153Color;
        detaielLabel.textAlignment = NSTextAlignmentRight;
        detaielLabel.text = @"0.0.1";
        [self.detaielArray addObject:detaielLabel];
        [self.contentView addSubview:detaielLabel];
    }
    [self.contentView addSubview:self.amountLabel];
    [self.contentView addSubview:self.priceLabel];
    [self.contentView addSubview:self.lineView];
    [self setUPLayout];
}
- (void)setUPLayout {
    __weak typeof(self) weakSelf = self;
    [_amountLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(weakSelf.contentView.mas_bottom).offset(-10);
        make.left.mas_equalTo(weakSelf.contentView.mas_left).offset(KDefaultLeftSpace);
        make.height.mas_equalTo(20);
        make.width.mas_equalTo(70);
    }];
    [_priceLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(weakSelf.amountLabel.mas_bottom);
        make.right.mas_equalTo(weakSelf.contentView.mas_right).offset(-KDefaultLeftSpace);
        make.width.mas_equalTo(70);
    }];
    [_lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(weakSelf.amountLabel.mas_top).offset(-15);
        make.left.right.mas_equalTo(weakSelf.contentView);
        make.height.mas_equalTo(0.5);
    }];
}
#pragma mark - SetterAndGetter
- (void)setList:(CNLiveOrderList *)list {
    _list = list;
    CNLiveOrderListOrderItem *orderItem = list.orderItem;
    UILabel *totalLabel = self.detaielArray[0];
    UILabel *freightLabel = self.detaielArray[1];
    UILabel *serviceLabel = self.detaielArray[2];
    totalLabel.text = [NSString stringWithFormat:@"¥ %.2f", orderItem.goodsTotalPrice];
    freightLabel.text = [NSString stringWithFormat:@"¥ %.2f", orderItem.freight];
    serviceLabel.text = [NSString stringWithFormat:@"¥ %.2f", orderItem.fee];
    _priceLabel.text = [NSString stringWithFormat:@"¥ %.2f", orderItem.totalPrice];
}
#pragma mark -Lazy

- (UIView *)lineView {
    if (!_lineView) {
        _lineView = [[UIView alloc]init];
        _lineView.backgroundColor = KGray227Color;
    }
    return _lineView;
}
- (UILabel *)amountLabel {
    if (!_amountLabel) {
        _amountLabel = [[UILabel alloc]init];
        _amountLabel.font = [UIFont systemFontOfSize:14];
        _amountLabel.textColor = RGB(63, 68, 71);
        _amountLabel.text = @"实付金额";
        _amountLabel.textAlignment = NSTextAlignmentLeft;
        
    }
    return _amountLabel;
}
- (UILabel *)priceLabel {
    if (!_priceLabel) {
        _priceLabel = [[UILabel alloc]init];
        _priceLabel.font = [UIFont systemFontOfSize:14];
        _priceLabel.textColor = RGB(242, 48, 48);
        _priceLabel.textAlignment = NSTextAlignmentRight;
        _priceLabel.text = @"0.0.1";
        
    }
    return _priceLabel;
}
- (NSMutableArray *)detaielArray {
    if (!_detaielArray) {
        _detaielArray = [NSMutableArray array];
    }
    return _detaielArray;
}
@end
@interface CNLiveRefundReasonCell ()
@property (nonatomic, strong) UILabel *refundReasonL; //退款原因
@property (nonatomic, strong) CNLiveSelectRefundButton *refundReasonBtn;
@end
@implementation CNLiveRefundReasonCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self addSubViews];
    }
    return self;
}
#pragma mark - init
- (void)addSubViews {
    [self.contentView addSubview:self.refundReasonL];
    [self.contentView addSubview:self.refundReasonBtn];
    [self setUPLayout];
}
- (void)setUPLayout {
    __weak typeof(self) weakSelf = self;
    [_refundReasonL mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(weakSelf.contentView.mas_centerY);
        make.left.mas_equalTo(weakSelf.contentView.mas_left).offset(KDefaultLeftSpace);
        make.width.mas_equalTo(66);
    }];
    [_refundReasonBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(weakSelf.contentView.mas_centerY);
        make.left.mas_equalTo(weakSelf.refundReasonL.mas_right).offset(KDefaultLeftSpace);
        make.right.mas_equalTo(weakSelf.contentView.mas_right).offset(-KDefaultLeftSpace);
        make.height.mas_equalTo(29);
    }];
}
- (void)moreBtnAAction {
    __weak typeof(self) weakSelf = self;
    CNLiveSelectedRefundReasonView *reaasonView = [[CNLiveSelectedRefundReasonView alloc]init];
    reaasonView.refundReasonBlock = ^(NSString * _Nonnull text) {
        [weakSelf.refundReasonBtn setTitle:text forState:UIControlStateNormal];
        [weakSelf.refundReasonBtn setTitleColor:KTextBlackColor forState:UIControlStateNormal];
        if (weakSelf.refundReasonBlock) {
            weakSelf.refundReasonBlock(text);
        }
    };
    [reaasonView refundReasonShow];
}
#pragma mark - Lazy
- (UILabel *)refundReasonL {
    if (!_refundReasonL) {
        _refundReasonL = [[UILabel alloc]init];
        _refundReasonL.textColor = KTextBlackColor;
        _refundReasonL.font = [UIFont systemFontOfSize:15];
        _refundReasonL.text = @"退款原因:";
        _refundReasonL.textAlignment = NSTextAlignmentLeft;
        
    }
    return _refundReasonL;
}
- (CNLiveSelectRefundButton *)refundReasonBtn {
    if (!_refundReasonBtn) {
        _refundReasonBtn = [CNLiveSelectRefundButton buttonWithType:UIButtonTypeCustom];
        [_refundReasonBtn setTitle:@"点击选取退款原因" forState:UIControlStateNormal];
        [_refundReasonBtn setTitleColor:KGray153Color forState:UIControlStateNormal];
        [_refundReasonBtn setImage:[UIImage cnliveImageInBundleWithImageName:@"dd_xialajiantou" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]] forState:UIControlStateNormal];
        [_refundReasonBtn addTarget:self action:@selector(moreBtnAAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _refundReasonBtn;
}
@end
#pragma mark - 退款金额和退款说明

@interface CNLiveRefundInstructionsCell ()<UITextFieldDelegate>
@property (nonatomic, strong) UILabel *refundLabel;//前面的Label
@property (nonatomic, strong) UITextField *refunTextField; //后面的textField
@property (nonatomic, strong) NSIndexPath *indexPath; //是第几个cell
@property (nonatomic, assign) BOOL isHavePoint; //是否有小数点
@end

@implementation CNLiveRefundInstructionsCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier indexPath:(NSIndexPath *)indexPath {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.indexPath = indexPath;
        [self addSubViews];
    }
    return self;
}
#pragma mark - Init
- (void)addSubViews {
    [self.contentView addSubview:self.refundLabel];
    [self.contentView addSubview:self.refunTextField];
    [self setUpLayout];
}
- (void)setUpLayout {
    __weak typeof(self) weakSelf = self;
    [_refundLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo (weakSelf.contentView.mas_left).offset(KDefaultLeftSpace);
        make.centerY.mas_equalTo(weakSelf.contentView.mas_centerY);
        make.width.mas_equalTo(66);
    }];
    [_refunTextField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(weakSelf.refundLabel.mas_right).offset(KDefaultLeftSpace);
        make.right.mas_equalTo(weakSelf.contentView.mas_right).offset(-KDefaultLeftSpace);
        make.centerY.mas_equalTo(weakSelf.contentView.mas_centerY);
    }];
}
#pragma mark - TextFieldDelegate
- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    if (self.indexPath.row == 1) {
        if ([textField.text rangeOfString:@"."].location == NSNotFound) {
            self.isHavePoint = NO;
        }
        if ([string length] > 0) {
            unichar single = [string characterAtIndex:0]; //当前输入的字符
            if ((single >= '0' && single <= '9')|| (single == '.')) {//当前输入的数据正确
                //首字母不能为0和小数点
                if ([textField.text length] == 0) {
                    if (single == '.') {
                        //第一个数字不能为小数点
                        [textField.text stringByReplacingCharactersInRange:range withString:@""];
                        return NO;
                    }
                }
                //输入的字符是否是小数点
                if (single == '.') {
                    if (!_isHavePoint) { //text中还没有小数点
                        _isHavePoint = YES;
                        return YES;
                    }else {
                        //已经输入过小数点了
                        [textField.text stringByReplacingCharactersInRange:range withString:@""];
                        return NO;
                    }
                }else {
                    if (self.isHavePoint) { //存在小数点
                        //判断小数点的位置
                        NSRange range = [textField.text rangeOfString:@"."];
                            if (range.location - range.location <=2) {
                                return YES;
                            }else{
                                //最多输入两位小数
                                return NO;
                            }
                    }else {
                        return YES;
                    }
                }
            }else { //输入的数据格式不正确
                [textField.text stringByReplacingCharactersInRange:range withString:@""];
                return NO;
                
            }
        }else {
            return YES;
        }
    }else if (self.indexPath.row == 2) {
        if (range.length == 1 && string.length == 0) {
            return YES;
        }else if (textField.text.length >= 200){
            textField.text = [textField.text substringToIndex:200];
        }
    }
    return YES;
}
- (void)textFieldDidEndEditing:(UITextField *)textField {
    
    NSString *totalText = textField.text;
    NSString *trimmText = [totalText stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];//去除 空格 \n 后
    if (self.refundDetailsBlock) {
        self.refundDetailsBlock(trimmText);
    }
    
}
#pragma mark - Lazy
- (UILabel *)refundLabel {
    if (!_refundLabel) {
        _refundLabel = [[UILabel alloc]init];
        _refundLabel.font = [UIFont systemFontOfSize:15.0f];
        _refundLabel.textColor = KTextBlackColor;
        if (_indexPath.row == 1) {
            _refundLabel.text = @"退款金额:";
        }else if (_indexPath.row == 2){
            _refundLabel.text = @"退款说明:";
        }
    }
    return _refundLabel;
}
- (UITextField *)refunTextField {
    if (!_refunTextField) {
        _refunTextField = [[UITextField alloc]init];
        _refunTextField.textColor = KTextBlackColor;
        _refunTextField.font = [UIFont systemFontOfSize:15];
        _refunTextField.delegate = self;
        if (_indexPath.row == 1) {
            _refunTextField.placeholder = @"0.00";
            _refunTextField.keyboardType = UIKeyboardTypeDecimalPad;
        }else if (_indexPath.row == 2){
            _refunTextField.placeholder = @"选填(文字限制在200字以内)";
            _refunTextField.keyboardType = UIKeyboardTypeDefault;
        }
    }
    return _refunTextField;
}
@end
#pragma mark - 上传凭证
@interface CNLiveRefundCredentialCell ()<CNUploadVoucherDelegate>
@property (nonatomic, strong) CNLiveUploadVoucher *voucherView; //上传凭证(图片)
@end

@implementation CNLiveRefundCredentialCell
-(void)setSelected:(BOOL)selected animated:(BOOL)animated{
    [super setSelected:selected animated:animated];
    
}
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self addSubViews];
    }
    return self;
}
#pragma mark - Init
- (void)addSubViews {
    __weak typeof(self) weakSelf = self;
    CGFloat height = (KScreenWidth - 20 - 2*8 - 4)/3 - 8 + 60;
    [self.contentView addSubview:self.voucherView];
    [_voucherView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(weakSelf.contentView);
        make.top.mas_equalTo(weakSelf.contentView.mas_top).offset(KDefaultBottomSpace);
        make.width.mas_equalTo(KScreenWidth);
        make.height.mas_equalTo(height);
    }];
}

- (void)updateImages:(NSArray *)images {
    if (self.delegate && [self.delegate respondsToSelector:@selector(updateSelectedPhotos:)]) {
        [self.delegate updateSelectedPhotos:images];
    }
}
#pragma mark - Lazy
- (CNLiveUploadVoucher *)voucherView {
    if (!_voucherView) {
        _voucherView = [[CNLiveUploadVoucher alloc]init];
        UILabel *label = [[UILabel alloc]initWithFrame:CGRectMake(KDefaultLeftSpace, KDefaultLeftSpace, KScreenWidth - 2*KDefaultLeftSpace, KDefaultLeftSpace)];
        label.textColor = KTextBlackColor;
        label.text = @"上传凭证";
        label.font = [UIFont systemFontOfSize:15];
        _voucherView.titleLabel = label;
        _voucherView.delegate = self;
        _voucherView.userInteractionEnabled = YES;
    }
    return _voucherView;
}
@end
//订单详情最上面的两个cell
@interface CNliveOrdeInformationCell ()
@property (nonatomic, strong) UILabel *titleLabel; //前面的label
@property (nonatomic, strong) UILabel *detaielLabel; //后面的展示label
@property (nonatomic, strong) QMUIButton *copyBtn;   //复制编号
@property (nonatomic, strong) NSIndexPath *indexPath;
@end

@implementation CNliveOrdeInformationCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier indexPath:(NSIndexPath *)indexPath {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        if (indexPath.section == 0) {
            self.backgroundColor = [UIColor lightGrayColor];
        }else if (indexPath.section == 1) {
            self.backgroundColor = [UIColor whiteColor];
        }
        self.indexPath = indexPath;
        [self addSubViews];
    }
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    return self;
}
#pragma mark - Init
- (void)addSubViews {
    [self.contentView addSubview:self.titleLabel];
    [self.contentView addSubview:self.detaielLabel];
    [self setUPLayout];
    [self showOrHidenCopyBtn];
}

- (void)setUPLayout {
    __weak typeof(self) weakSelf = self;
    CGFloat topMargin = 0;
        if (self.indexPath.row == 0) {
            topMargin = 15;
        }else {
            topMargin = 10;
        }
    [_titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(weakSelf.contentView.mas_left).offset(10);
        make.top.mas_equalTo(weakSelf.contentView.mas_top).offset(topMargin);
        make.height.mas_equalTo(20);
        make.width.mas_equalTo(80);
    }];
    [_detaielLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(weakSelf.contentView.mas_top).offset(topMargin);
        make.left.mas_equalTo(weakSelf.titleLabel.mas_left).offset(5);
        make.height.mas_equalTo(20);
    }];
}
#pragma mark - getterAndSetter
- (void)setTitle:(NSString *)title {
    _title = title;
    _titleLabel.text = title;
}
- (void)setOrderList:(CNLiveOrderList *)orderList {
    _orderList = orderList;
}
#pragma mark - TargetAction
- (void)copyBtnAction {
    
}
- (void)showOrHidenCopyBtn {
    __weak typeof(self) weaakSelf = self;
    if (self.indexPath.section == 0) {
        if (self.indexPath.row == 0) {
            [self.contentView addSubview:self.copyBtn];
            [_copyBtn mas_makeConstraints:^(MASConstraintMaker *make) {
                make.top.mas_equalTo (weaakSelf.contentView.mas_top).offset(15);
                make.right.mas_equalTo(weaakSelf.contentView.mas_right).offset(-20);
                make.height.mas_equalTo(30);
                make.width.mas_equalTo(100);
            }];
        }else {
            self.copyBtn.hidden = YES;
            [self.copyBtn removeFromSuperview];
        }
    }else{
        self.copyBtn.hidden = YES;
        [self.copyBtn removeFromSuperview];
    }
}
#pragma mark -Lazy
- (UILabel *)titleLabel {
    if (!_titleLabel) {
        _titleLabel = [[UILabel alloc]init];
        _titleLabel.font = [UIFont systemFontOfSize:15.0f];
        if (self.indexPath.section == 0) {
            _titleLabel.textColor = [UIColor whiteColor];
        }else if (self.indexPath.section == 1) {
            _titleLabel.textColor = KTextBlackColor;
        }
    }
    return _titleLabel;
}
- (UILabel *)detaielLabel {
    if (!_detaielLabel) {
        _detaielLabel = [[UILabel alloc]init];
        _detaielLabel.font = [UIFont systemFontOfSize:15.0f];
        if (self.indexPath.section == 0) {
            _detaielLabel.textColor = [UIColor whiteColor];
        }else if (self.indexPath.section == 1){
            _detaielLabel.textColor = KTextBlackColor;
        }
        
    }
    return _detaielLabel;
}
- (QMUIButton *)copyBtn {
    if (!_copyBtn) {
        _copyBtn = [[QMUIButton alloc]init];
        [_copyBtn setTitle:@"复制编号" forState:UIControlStateNormal];
        [_copyBtn setImage:[UIImage cnliveImageInBundleWithImageName:@"dd_fuzhi2" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]] forState:UIControlStateNormal];
        _copyBtn.titleLabel.font = [UIFont systemFontOfSize:14.0f];
        [_copyBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        _copyBtn.imagePosition = QMUIButtonImagePositionLeft;
        _copyBtn.spacingBetweenImageAndTitle = 10;
        [_copyBtn addTarget:self action:@selector(copyBtnAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _copyBtn;
}
@end
@interface CNLiveOrderContactCell ()
@property (nonatomic, strong) QMUIButton *connectBtn; //联系达人
@end

@implementation CNLiveOrderContactCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self addSubViews];
    }
    return self;
}
- (void)addSubViews {
    [self.contentView addSubview:self.connectBtn];
    __weak typeof(self) weakSelf = self;
    [_connectBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(weakSelf.contentView.mas_centerX);
        make.centerY.mas_equalTo(weakSelf.contentView.mas_centerY);
        make.size.mas_equalTo(CGSizeMake(120, 40));
    }];
}
#pragma mark - targetAction
- (void)connectBtnAction {
    
}
#pragma mark -Lazy
- (QMUIButton *)connectBtn {
    if (!_connectBtn) {
        _connectBtn = [[QMUIButton alloc]init];
        [_connectBtn setTitle:@"联系达人" forState:UIControlStateNormal];
        [_connectBtn setImage:[UIImage cnliveImageInBundleWithImageName:@"dd_sixindaren" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]] forState:UIControlStateNormal];
        [_connectBtn setTitleColor:KTextBlackColor forState:UIControlStateNormal];
        _connectBtn.titleLabel.font = [UIFont systemFontOfSize:14];
        _connectBtn.imagePosition = QMUIButtonImagePositionLeft;
        _connectBtn.spacingBetweenImageAndTitle = 10;
        [_connectBtn addTarget:self action:@selector(connectBtnAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _connectBtn;
}
@end

//个人信息头像那个cell
@interface CNLiveOrderPersonCell ()
@property (nonatomic, strong) UIImageView *icon; //头像
@property (nonatomic, strong) QMUIButton *nameBtn; //名称
@end
@implementation CNLiveOrderPersonCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self addSubViews];
    }
    return self;
}
#pragma mark - init
- (void)addSubViews {
    [self.contentView addSubview:self.icon];
    [self.contentView addSubview:self.nameBtn];
    [self setUPLayout];
}
- (void)setUPLayout {
    __weak typeof(self) weakSelf = self;
    [_icon mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(weakSelf.contentView.mas_left).offset(15);
        make.top.mas_equalTo(weakSelf.contentView.mas_top).offset(15);
        make.size.mas_equalTo(CGSizeMake(40, 40));
    }];
    [_nameBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(weakSelf.icon.mas_right).offset(5);
        make.centerY.mas_equalTo(weakSelf.icon.mas_centerY);
        make.width.mas_equalTo(80);
        make.height.mas_equalTo(30);
    }];
}
#pragma mark - targetAction
- (void)nameBtnAction {
    
}
#pragma mark -lazy
- (UIImageView *)icon {
    if (!_icon) {
        _icon = [[UIImageView alloc]init];
        _icon.layer.cornerRadius = 20;
        _icon.image = [UIImage cnliveImageInBundleWithImageName:@"touxiang" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]];
    }
    return _icon;
}
- (QMUIButton *)nameBtn {
    if (!_nameBtn) {
        _nameBtn = [[QMUIButton alloc]init];
        [_nameBtn setTitle:@"昵称" forState:UIControlStateNormal];
        [_nameBtn setImage:[UIImage cnliveImageInBundleWithImageName:@"dd_gengduo2" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]] forState:UIControlStateNormal];
        _nameBtn.imagePosition = QMUIButtonImagePositionRight;
        _nameBtn.spacingBetweenImageAndTitle = 10;
        [_nameBtn addTarget:self action:@selector(nameBtnAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _nameBtn;
}
@end
//创建时间,支付时间那里
@interface CNLiveOrderTimeCell ()
@property (nonatomic, strong) UILabel *titleLabel; //前面的label
@property (nonatomic, strong) UILabel *detaielLabel; //后面的label
@end

@implementation CNLiveOrderTimeCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self addSubViews];
    }
    return self;
}
#pragma mark - init
- (void)addSubViews {
    __weak typeof(self) weakSelf = self;
    [self.contentView addSubview:self.titleLabel];
    [_titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(weakSelf.contentView.mas_left).offset(10);
        make.top.mas_equalTo(weakSelf.contentView.mas_top).offset(8);
        make.width.mas_equalTo(60);
        make.height.mas_equalTo(15);
    }];
    [_detaielLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(weakSelf.titleLabel.mas_right).offset(8);
        make.top.mas_equalTo(weakSelf.contentView.mas_top).offset(8);
        make.right.mas_equalTo(weakSelf.contentView.mas_right).offset(-10);
        make.height.mas_equalTo(20);
    }];
}
- (void)setTitle:(NSString *)title {
    _title = title;
    self.titleLabel.text = title;
}
- (void)setOrderList:(CNLiveOrderList *)orderList {
    _orderList = orderList;
}
#pragma mark - lazy
- (UILabel *)titleLabel {
    if (!_titleLabel) {
        _titleLabel = [[UILabel alloc]init];
        _titleLabel.textColor = KGray153Color;
        _titleLabel.font = [UIFont systemFontOfSize:12];
        _titleLabel.numberOfLines = 0;
        _titleLabel.textAlignment = NSTextAlignmentLeft;
    }
    return _titleLabel;
}
- (UILabel *)detaielLabel {
    if (!_detaielLabel) {
        _detaielLabel = [[UILabel alloc]init];
        _detaielLabel.textColor = KGray153Color;
        _detaielLabel.font = [UIFont systemFontOfSize:12];
        _detaielLabel.numberOfLines = 0;
        _detaielLabel.textAlignment = NSTextAlignmentLeft;
    }
    return _detaielLabel;
}
@end





