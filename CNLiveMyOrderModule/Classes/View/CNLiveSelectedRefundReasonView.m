//
//  CNLiveSelectedRefundReasonView.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/28.
//

#import "CNLiveSelectedRefundReasonView.h"
#import <Masonry/Masonry.h>
#import "ColorMacro.h"
#import "CNLiveDefinesHeader.h"
#import "CNLiveOrderViewModel.h"
#import "QMUIKit.h"
//#import "HUDHelper.h"
//#import "CNLiveSelectedRefundReasonCell.h"
#define Cell_H 55
@interface CNLiveSelectedRefundReasonView ()<UITableViewDelegate,UITableViewDataSource>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, assign) CGFloat height;
@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, strong) UIButton *clostBtn;
@property (nonatomic, strong) NSMutableArray *dataArray;
@end

@implementation CNLiveSelectedRefundReasonView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.frame = [UIScreen mainScreen].bounds;
        self.backgroundColor = [UIColor clearColor];
        [self addSubViews];
        [self requestRefundReason];
    }
    return self;
}
- (void)addSubViews {
    __weak typeof(self) weakSelf = self;
    [self addSubview:self.containerView];
     [self.containerView addSubview:self.clostBtn];
    [self.containerView addSubview:self.tableView];
    [_containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(weakSelf);
        make.height.mas_equalTo(KScreenHeight /2);
        make.bottom.mas_equalTo(weakSelf.mas_bottom);
    }];
    [_clostBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(weakSelf.containerView.mas_bottom);
        make.left.right.mas_equalTo(weakSelf.containerView);
        make.height.mas_equalTo(40);
    }];
    [_tableView mas_makeConstraints:^(MASConstraintMaker *make) {
           make.top.left.mas_equalTo(weakSelf.containerView);
           make.width.mas_equalTo(KScreenWidth);
           make.height.mas_equalTo((KScreenHeight /2) - 45);
       }];
    
}
#pragma mark - requestData
- (void)requestRefundReason {
    __weak typeof(self) weakSelf = self;
    [CNLiveOrderViewModel requestRefundReason:^(NSMutableArray * _Nonnull array) {
        [weakSelf.dataArray addObjectsFromArray:array];
        weakSelf.height = weakSelf.dataArray.count < 7 ?weakSelf.dataArray.count *Cell_H : 6*Cell_H;
        if (weakSelf.height == weakSelf.dataArray.count *Cell_H) {
            weakSelf.tableView.scrollEnabled = NO;
        }
        [weakSelf.tableView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(weakSelf.height);
        }];
        [weakSelf.containerView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo (weakSelf.height +45);
        }];
        [weakSelf.tableView reloadData];
    } failure:^(NSError * _Nonnull error) {
        if (error) {
            [QMUITips showError:@"获取退款原因失败,请返回重试" inView:self hideAfterDelay:1.5f];
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf refundReasonDismiss];
            });
        }
    }];
}
#pragma mark - Action
- (void)clostBtnAction {
    [self refundReasonDismiss];
}
#pragma mark -show
- (void)refundReasonShow {
    __weak typeof(self) weakSelf = self;
    UIWindow *window = [[[UIApplication sharedApplication]delegate]window];
    [window addSubview:self];
    [UIView animateWithDuration:0.15 delay:0.0f options:UIViewAnimationOptionCurveEaseInOut animations:^{
        weakSelf.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.5f];
        CGRect frame = weakSelf.containerView.frame;
        frame.origin.y = frame.origin.y - frame.size.height;
        weakSelf.containerView.frame = frame;
    } completion:^(BOOL finished) {
        
    }];
}
#pragma mark -diss
- (void)refundReasonDismiss {
    __weak typeof(self) weakSelf = self;
    [UIView animateWithDuration:0.15f delay:0.0f options:UIViewAnimationOptionCurveEaseIn animations:^{
                weakSelf.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.0f];
        CGRect frame = weakSelf.containerView.frame;
        frame.origin.y = frame.origin.y + frame.size.height;
        weakSelf.containerView.frame = frame;
    } completion:^(BOOL finished) {
        [weakSelf removeFromSuperview];
    }];
}
#pragma mark - tableViewDelegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArray.count;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *cellId = @"CNLiveSelectedRefundReasonCell";
    CNLiveSelectedRefundReasonCell *cell = [tableView dequeueReusableCellWithIdentifier:cellId];
    if (!cell) {
        cell = [[CNLiveSelectedRefundReasonCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellId];
    }
    NSString *text = _dataArray[indexPath.row];
    if ([text hasPrefix:@"/"]) {
        //去除首字母
        cell.text = [[text componentsSeparatedByString:@"/"]lastObject];
    }else {
        cell.text = text;
    }
    return cell;
    
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return Cell_H;
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSString *text = _dataArray[indexPath.row];
    if ([text hasPrefix:@"/"]) {
        //去除首字母
       text = [[text componentsSeparatedByString:@"/"]lastObject];
    }
    
    if (self.refundReasonBlock) {
        self.refundReasonBlock(text);
    }
    [self refundReasonDismiss];
}
#pragma mark -Lazy
- (UIView *)containerView {
    if (!_containerView) {
        _containerView = [[UIView alloc]init];
        _containerView.backgroundColor = KGrayBgColor;
//        _containerView.backgroundColor = [UIColor cyanColor];
    }
    return _containerView;
}
- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.backgroundColor = KGrayBgColor;
//        _tableView.backgroundColor = [UIColor greenColor];
        _tableView.delegate = self;
        _tableView.dataSource = self;
    }
    return _tableView;
}
- (UIButton *)clostBtn {
    if (!_clostBtn) {
        _clostBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_clostBtn setTitle:@"关闭" forState:UIControlStateNormal];
        [_clostBtn setBackgroundColor:kWhiteColor];
        _clostBtn.titleLabel.font = [UIFont systemFontOfSize:15.0f];
        [_clostBtn setTitleColor:KYellowColor forState:UIControlStateNormal];
        [_clostBtn addTarget:self action:@selector(clostBtnAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _clostBtn;
}
- (NSMutableArray *)dataArray {
    if (!_dataArray) {
        _dataArray = [NSMutableArray array];
    }
    return _dataArray;
}
@end

@interface CNLiveSelectedRefundReasonCell ()
@property (nonatomic, strong) UILabel *titleLabel;
@end
@implementation CNLiveSelectedRefundReasonCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self addSubViews];
        self.selectionStyle = UITableViewCellSelectionStyleNone;
    }
    return self;
}
- (void)setText:(NSString *)text {
    _text = text;
    _titleLabel.text = text;
}
- (void)addSubViews {
     [self.contentView addSubview:self.titleLabel];
    __weak typeof(self) weaakSelf = self;
    [_titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(weaakSelf);
        make.centerY.mas_equalTo(weaakSelf.contentView.mas_centerY);
        make.height.mas_equalTo(40);
    }];
}
- (UILabel *)titleLabel {
    if (!_titleLabel) {
        _titleLabel = [[UILabel alloc]init];
        _titleLabel.textAlignment = NSTextAlignmentCenter;
        _titleLabel.font = [UIFont systemFontOfSize:15];
        _titleLabel.textColor = KTextBlackColor;
    }
    return _titleLabel;
}
@end
