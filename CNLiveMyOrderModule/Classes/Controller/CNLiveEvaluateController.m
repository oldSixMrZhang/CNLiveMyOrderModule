//
//  CNLiveEvaluateController.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/21.
//

#import "CNLiveEvaluateController.h"
#import "CNLiveMineOrderView.h"
#import "CNLiveNetworking.h"
#import "CNLiveBaseKit.h"
#import "QMUIKit.h"
#import "CNLiveUploadVoucher.h"
#import "Masonry.h"
#import "AFNetworking.h"
#import "CNLiveOrderHeader.h"
#import "CNLiveOrderViewModel.h"
#import "CNLiveOrderList.h"
#import "CNLiveOrderHeader.h"
@interface CNLiveEvaluateController ()<CNUploadVoucherDelegate,CNLiveEvaluateStarViewDelegate,UIGestureRecognizerDelegate,QMUITextViewDelegate,CNUploadVoucherDelegate>
@property (nonatomic, assign) int score;
@property (nonatomic, strong) NSArray *images;
@property (nonatomic, assign) CGFloat keyboardHeight;
@property (nonatomic, strong) QMUIButton *closeKeyBtn; //关闭键盘btn
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) CNLiveEvaluateStarView *evaluateView;
@property (nonatomic, strong) QMUITextView *textView;
@property (nonatomic, strong) CNLiveUploadVoucher *voucherView;
@end

@implementation CNLiveEvaluateController
- (void)dealloc {
    NSLog(@"评论晒单走了dealloc了吗");
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    self.navigationController.navigationBarHidden = NO;
}
- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    self.navigationController.navigationBarHidden = NO;
}
- (void)viewDidLoad {
    [super viewDidLoad];
   self.title = @"评论晒单";
    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithTitle:@"提交" style:UIBarButtonItemStylePlain target:self action:@selector(publishAction:)];
    self.navigationItem.rightBarButtonItem = item;
    self.score = 6;
    [self.view addSubview:self.scrollView];
    [self.scrollView addSubview:self.evaluateView];
    [self.scrollView addSubview:self.textView];
    [self.scrollView addSubview:self.voucherView];
    [self p_addMasonry];
   __weak typeof(self)weakSelf = self;
    _textView.qmui_keyboardWillChangeFrameNotificationBlock = ^(QMUIKeyboardUserInfo *keyboardUserInfo) {
        [QMUIKeyboardManager handleKeyboardNotificationWithUserInfo:keyboardUserInfo showBlock:^(QMUIKeyboardUserInfo *keyboardUserInfo) {
            [weakSelf addCloseKeyBtnWithKeyboardUserInfo:keyboardUserInfo];
        } hideBlock:^(QMUIKeyboardUserInfo *keyboardUserInfo) {
        }];
    };
}
#pragma mark - 点击关闭键盘透明Btn Show And Hide
- (void)addCloseKeyBtnWithKeyboardUserInfo:(QMUIKeyboardUserInfo *)keyboardUserInfo {
    // 键盘
    __weak typeof(self) weakSelf = self;
    [QMUIKeyboardManager animateWithAnimated:YES keyboardUserInfo:keyboardUserInfo animations:^{
        CGFloat distanceFromBottom = [QMUIKeyboardManager distanceFromMinYToBottomInView:weakSelf.view keyboardRect:keyboardUserInfo.endFrame];
        weakSelf.keyboardHeight = distanceFromBottom;
        [weakSelf closeKeyBtn];
        weakSelf.closeKeyBtn.hidden = NO;
        
    } completion:NULL];
}
- (void)closKeyboard
{
    _closeKeyBtn.hidden = YES;
    [self.view endEditing:YES];
}
- (QMUIButton *)closeKeyBtn
{
    if (!_closeKeyBtn)
    {
        _closeKeyBtn = [[QMUIButton alloc] initWithFrame:CGRectMake(0, 0, KScreenWidth, KScreenHeight - _keyboardHeight)];
        [_closeKeyBtn addTarget:self action:@selector(closKeyboard) forControlEvents:UIControlEventTouchUpInside];
        [self.view addSubview:_closeKeyBtn];
    }
    return _closeKeyBtn;
}
- (void)p_addMasonry {
    
    CGFloat height = (KScreenWidth -20  - 2 * 8 - 4) / 3 - 8 + 60 + 20;
    [self.voucherView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.scrollView);
        make.top.mas_equalTo(self.textView.mas_bottom).mas_offset(1);
        make.width.mas_equalTo(KScreenWidth);
        make.height.mas_equalTo(height);
    }];
}
- (void)setList:(CNLiveOrderList *)list {
    
    _list = list;
    self.evaluateView.list = list;
}
#pragma mark - Action
- (void)publishAction:(UIBarButtonItem *)sender {
    sender.enabled = NO;
    [self performSelector:@selector(delayAction:) withObject:sender afterDelay:1.5];//防重复点
}
- (void)delayAction:(UIBarButtonItem *)sender {
    sender.enabled = YES;
    _textView.text = [_textView.text qmui_trim];
    if (_textView.text.length < 15) {
        [QMUITips showWithText:@"您的评价至少需要15个字!" inView:self.view hideAfterDelay:1.5];
        return;
    }
    CNLiveOrderListIconBean *iconBean = _list.iconBean;
    CNLiveOrderListOrderItem *orderItem = _list.orderItem;
    [QMUITips showLoadingInView:self.view];
    [CNLiveOrderViewModel uploadEvaluationwithDarenId:iconBean.userId orderId:orderItem.orderId score:_score comment:CNLiveStringIsEmpty(_textView.text)?@"":_textView.text images:self.images success:^(NSString * _Nonnull success) {
        if ([success isEqualToString:@"success"]) {
            [QMUITips hideAllToastInView:self.view animated:YES];
            [[NSNotificationCenter defaultCenter] postNotificationName:CNEvaluateSuccessNotioncation object:nil];
            [QMUITips showSucceed:@"感谢您的点评!" inView:self.view hideAfterDelay:1.5];
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [self.navigationController popViewControllerAnimated:YES];
            });
        }else {
            [QMUITips showError:@"评价失败，请重试" inView:self.view hideAfterDelay:1.5];
        }
    } failure:^(NSError * _Nonnull error) {
        [QMUITips hideAllToastInView:self.view animated:YES];
        [QMUITips showError:error.description inView:self.view hideAfterDelay:1.5];
    }];
}
#pragma mark - CNUploadVoucherDelegate
- (void)updateImages:(NSArray *)images {
    _images = images;
    self.scrollView.contentSize = CGSizeMake(KScreenWidth, self.voucherView.bottom);
}
#pragma mark - 返回
- (BOOL)shouldHoldBackButtonEvent {
    return YES;
}
-(BOOL)canPopViewController
{
    if ([self.textView.text isEqualToString:@""]) {
        return YES;
    }
    else
    {
        UIAlertController *alter = [UIAlertController alertControllerWithTitle:@"您有评论未发送，确定要返回吗？" message:nil preferredStyle:UIAlertControllerStyleAlert];
        weakself
        [alter addAction:[UIAlertAction actionWithTitle:@"确认返回" style:UIAlertActionStyleCancel handler:^(UIAlertAction * _Nonnull action) {
            [weakSelf.navigationController popViewControllerAnimated:YES];
        }]];
        [alter addAction:[UIAlertAction actionWithTitle:@"继续发布" style:UIAlertActionStyleDestructive handler:^(UIAlertAction * _Nonnull action) {
            
        }]];
        [self presentViewController:alter animated:YES completion:nil];
        
    }
    return NO;
    
}
#pragma mark - CNEvaluateStarViewDelegate
- (void)updateScore:(CGFloat)score {
    _score = (int)(score*2);
}
#pragma mark - QMUITextViewDelegate
- (void)textView:(QMUITextView *)textView didPreventTextChangeInRange:(NSRange)range replacementText:(NSString *)replacementText {
    [QMUITips showWithText:[NSString stringWithFormat:@"评论限制%@字以内", @(textView.maximumTextLength)] inView:self.view hideAfterDelay:1.5];
}
- (UIScrollView *)scrollView
{
    if (!_scrollView) {
        _scrollView = [[UIScrollView alloc] initWithFrame:CGRectMake(0, kNavigationBarHeight, KScreenWidth, KScreenHeight-kNavigationBarHeight)];
        _scrollView.contentSize = CGSizeMake(KScreenWidth, KScreenHeight-kNavigationBarHeight);
        _scrollView.backgroundColor = kWhiteColor;
    }
    return _scrollView;
}
- (CNLiveEvaluateStarView *)evaluateView
{
    if (!_evaluateView) {
        _evaluateView = [[CNLiveEvaluateStarView alloc] initWithFrame:CGRectMake(0, 0, KScreenWidth, 91)];
        _evaluateView.delagete = self;
    }
    return _evaluateView;
}

- (QMUITextView *)textView
{
    if (!_textView) {
        _textView = [[QMUITextView alloc] initWithFrame:CGRectMake(0, _evaluateView.bottom+1, KScreenWidth, 120)];
        _textView.backgroundColor = KGrayBgColor;
        _textView.font = [UIFont systemFontOfSize:12];
        _textView.placeholder = @"评价内容需要超过15个字~";
        _textView.maximumTextLength = 1000;
        [_textView setTintColor:[UIColor blueColor]];
        _textView.delegate = self;
    }
    return _textView;
}
- (CNLiveUploadVoucher *)voucherView
{
    if (!_voucherView) {
        _voucherView = [[CNLiveUploadVoucher alloc] init];
//        [_voucherView configCollectionView];
        _voucherView.delegate = self;
    }
    return _voucherView;
}
@end
