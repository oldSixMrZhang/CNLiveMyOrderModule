//
//  CNLiveServiceOrderController.m
//  AFNetworking
//
//  Created by 殷巧娟 on 2019/11/15.
//

#import "CNLiveServiceOrderController.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryIndicatorLineView.h"
#import "UIColor+CNLiveExtension.h"
#import "CNLiveDefinesHeader.h"
#import <Masonry/Masonry.h>
#import "CNLiveOrderListCommonView.h"
#import "CNLiveOrderDetailController.h"
#import "CNLiveEvaluateController.h"
#import "CNLiveApplyRefundController.h"
//#import "CNLiveMyOrderDetaielController.h"
#define kLineGrayColor [UIColor colorWithRed:0.95 green:0.95 blue:0.95 alpha:1.00]
static const CGFloat KCategoryViewHeight = 44;
@interface CNLiveServiceOrderController ()<JXCategoryViewDelegate>
@property (nonatomic, strong) NSArray *titles;
@property (nonatomic, strong) JXCategoryTitleView *categoryView;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, assign) NSInteger Page;
@property (nonatomic, strong) NSMutableArray *dataSource;
@property (nonatomic, strong) CNLiveOrderListCommonView *allTblView; //全部订单
@property (nonatomic, strong) CNLiveOrderListCommonView *payTblView; //待付款
@property (nonatomic, strong) CNLiveOrderListCommonView *goodsTblView; //待收货
@property (nonatomic, strong) CNLiveOrderListCommonView *evaluateTblView; //待评价
@property (nonatomic, strong) UIView      *line;
@end

@implementation CNLiveServiceOrderController

- (void)dealloc {
    NSLog(@"订单页面dealloc走了吗");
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
    self.titles = @[@"全部",@"待付款",@"待收货",@"待评价"];
    [self addSubViews];
}
- (void)setStatus:(NSInteger)status {
    _status  = status;
    _categoryView.defaultSelectedIndex = status;
    if (self.status == 0) {
        [self.allTblView refreshData:0];
         [self allJumpAction];
    }else if (self.status == 1) {
        [self.payTblView refreshData:1];
         [self allJumpAction];
    }else if (self.status == 2) {
        [self.goodsTblView refreshData:2];
         [self allJumpAction];
    }else if (self.status == 3){
        [self.evaluateTblView refreshData:3];
         [self allJumpAction];
    }
}
#pragma mark - initView
- (void)addSubViews {
    [self.view addSubview:self.scrollView];
    [self.scrollView addSubview:self.allTblView];
    [self.scrollView addSubview:self.payTblView];
    [self.scrollView addSubview:self.goodsTblView];
    [self.scrollView addSubview:self.evaluateTblView];
    [self.view addSubview:self.categoryView];
    [self.view addSubview:self.line];
    [self setUpLayout];
}
- (void)setUpLayout {
    [_line mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(self.view);
        make.top.mas_equalTo(self.categoryView.mas_bottom);
        make.height.mas_equalTo(1);
    }];
}
#pragma mark -各种跳转
- (void)allJumpAction {
    [self cellDidSelected];
    [self evaluateOrderAction];
}
#pragma mark -CategoryViewDelegate
- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index {
    self.status = index;
    switch (index) {
        case 0:
        {
            //全部订单
            [_allTblView refreshData:0];
            [self allJumpAction];
        }
            break;
        case 1:{
            //待付款
            [_payTblView refreshData:1];
            [self allJumpAction];
        }
            break;
        case 2:{
            //待收货
            [_goodsTblView refreshData:2];
            [self allJumpAction];
        }
            break;
        case 3:{
            //待评价
            [_evaluateTblView refreshData:3];
            [self allJumpAction];
        }
            break;
        default:
            break;
    }
}
#pragma mark - cell被点击
- (void)cellDidSelected {
    __weak typeof(self) weakSelf = self;
   
    switch (self.status) {
        case 0:{
            self.allTblView.orderDetaielCellDidSelectedBlock = ^(NSIndexPath * _Nonnull indexPath, NSString * _Nonnull orderId) {
                CNLiveOrderDetailController *vc = [[CNLiveOrderDetailController alloc]init];
                vc.orderId = orderId;
                [weakSelf.navigationController pushViewController:vc animated:NO];
//                CNLiveMyOrderDetaielController *vc = [[CNLiveMyOrderDetaielController alloc]init];
//                vc.orderId = orderId;
//                [weakSelf.navigationController pushViewController:vc animated:YES];
                
            };
        }
            break;
        case 1: {
            self.payTblView.orderDetaielCellDidSelectedBlock = ^(NSIndexPath * _Nonnull indexPath, NSString * _Nonnull orderId) {
                CNLiveOrderDetailController *vc = [[CNLiveOrderDetailController alloc]init];
                vc.orderId = orderId;
                [weakSelf.navigationController pushViewController:vc animated:NO];
            };
        }
            break;
        case 2: {
            self.goodsTblView.orderDetaielCellDidSelectedBlock = ^(NSIndexPath * _Nonnull indexPath, NSString * _Nonnull orderId) {
                 CNLiveOrderDetailController *vc = [[CNLiveOrderDetailController alloc]init];
                vc.orderId = orderId;
                [weakSelf.navigationController pushViewController:vc animated:NO];
            };
        }
            break;
        case 3:{
            self.evaluateTblView.orderDetaielCellDidSelectedBlock = ^(NSIndexPath * _Nonnull indexPath, NSString * _Nonnull orderId) {
                 CNLiveOrderDetailController *vc = [[CNLiveOrderDetailController alloc]init];
                vc.orderId = orderId;
                [weakSelf.navigationController pushViewController:vc animated:NO];
            };
        }
            break;
        default:
            break;
    }
}
#pragma mark - 评价按钮点击
- (void)evaluateOrderAction {
    __weak typeof(self) weakSelf = self;
    switch (self.status) {
        case 0:{
            self.allTblView.evaluateOrderBlock = ^(CNLiveOrderList * _Nonnull orderModel) {
                CNLiveEvaluateController *vc = [[CNLiveEvaluateController alloc]init];
                vc.list = orderModel;
                [weakSelf.navigationController pushViewController:vc animated:YES];
            };
            self.allTblView.applyForRefundBlock = ^(CNLiveOrderList * _Nonnull orderList) {
                CNLiveApplyRefundController *refundVc = [[CNLiveApplyRefundController alloc]init];
                refundVc.list = orderList;
                [weakSelf.navigationController pushViewController:refundVc animated:YES];
                
            };
        }
            break;
        case 1:{
            self.payTblView.evaluateOrderBlock = ^(CNLiveOrderList * _Nonnull orderModel) {
                CNLiveEvaluateController *vc = [[CNLiveEvaluateController alloc]init];
                vc.list = orderModel;
                [weakSelf.navigationController pushViewController:vc animated:YES];
            };
        }
            break;
        case 2:{
            self.goodsTblView.evaluateOrderBlock = ^(CNLiveOrderList * _Nonnull orderModel) {
                CNLiveEvaluateController *vc = [[CNLiveEvaluateController alloc]init];
                vc.list = orderModel;
                [weakSelf.navigationController pushViewController:vc animated:YES];
            };
            self.goodsTblView.applyForRefundBlock = ^(CNLiveOrderList * _Nonnull orderList) {
                CNLiveApplyRefundController *refundVc = [[CNLiveApplyRefundController alloc]init];
                refundVc.list = orderList;
                [weakSelf.navigationController pushViewController:refundVc animated:YES];
            };
        }
            break;
        case 3:{
            self.evaluateTblView.evaluateOrderBlock = ^(CNLiveOrderList * _Nonnull orderModel) {
                CNLiveEvaluateController *vc = [[CNLiveEvaluateController alloc]init];
                vc.list = orderModel;
                [weakSelf.navigationController pushViewController:vc animated:YES];
            };
        }
        default:
            break;
    }
}

#pragma mark - 懒加载
- (JXCategoryTitleView *)categoryView{
    if (!_categoryView) {
        _categoryView= [[JXCategoryTitleView alloc]initWithFrame:CGRectMake(0, 0, KScreenWidth, KCategoryViewHeight)];
        _categoryView.titles = self.titles;
        _categoryView.delegate = self;
        _categoryView.titleColor = CNLiveColorWithHexString(@"333333");
        _categoryView.titleSelectedColor = CNLiveColorWithHexString(@"23D41E");
        _categoryView.titleFont = [UIFont systemFontOfSize:16];
        _categoryView.titleLabelZoomScale = 1.0;
        _categoryView.collectionView.scrollEnabled = NO;
        _categoryView.titleLabelZoomEnabled = NO;
        _categoryView.cellWidth = 60;
        _categoryView.collectionView.frame = _categoryView.bounds;
        _categoryView.separatorLineShowEnabled = YES;
//        _titleCategoryView.selectedIndex = 0
        _categoryView.defaultSelectedIndex = self.status;
        JXCategoryIndicatorLineView *lineView = [[JXCategoryIndicatorLineView alloc] init];
        lineView.indicatorColor = CNLiveColorWithHexString(@"23D41E");
        lineView.indicatorWidth = JXCategoryViewAutomaticDimension;
        _categoryView.indicators = @[lineView];
        _categoryView.contentScrollView = self.scrollView;
    }
    return _categoryView;
}
- (UIScrollView *)scrollView {
    if (!_scrollView) {
        CGFloat scrollW = KScreenWidth;
        CGFloat scrollH = KScreenHeight - KCategoryViewHeight - kNavigationBarHeight;
       _scrollView = [[UIScrollView alloc]initWithFrame:CGRectMake(0,KCategoryViewHeight, scrollW, scrollH)];
//      _scrollView.backgroundColor = [UIColor cyanColor];
        _scrollView.contentSize = CGSizeMake(scrollW *4, scrollH);
        _scrollView.showsHorizontalScrollIndicator = NO;
        _scrollView.showsVerticalScrollIndicator = NO;
        _scrollView.pagingEnabled = NO;
        _scrollView.scrollEnabled = NO;
    }
    return _scrollView;
}
- (JXCategoryTitleView *)myCategoryView {
    return (JXCategoryTitleView *)self.categoryView;
}

- (JXCategoryBaseView *)preferredCategoryView {
    return [[JXCategoryTitleView alloc] init];
}
- (UIView *)line {
    if (!_line) {
        _line = [[UIView alloc]init];
        _line.backgroundColor = kLineGrayColor;
    }
    return _line;
}
- (CNLiveOrderListCommonView *)allTblView {
    if (!_allTblView) {
        _allTblView = [[CNLiveOrderListCommonView alloc]initWithFrame:CGRectMake(0, 0, KScreenWidth, KScreenHeight - KCategoryViewHeight - kNavigationBarHeight) orderStatus:0];
//        _allTblView.backgroundColor = [UIColor cyanColor];
    }
    return _allTblView;
}
- (CNLiveOrderListCommonView *)payTblView {
    if (!_payTblView) {
        _payTblView = [[CNLiveOrderListCommonView alloc]initWithFrame:CGRectMake(KScreenWidth, 0, KScreenWidth, KScreenHeight - KCategoryViewHeight -kNavigationBarHeight) orderStatus:1];
//        _payTblView.backgroundColor = [UIColor greenColor];
    }
    return _payTblView;
}
- (CNLiveOrderListCommonView *)goodsTblView {
    if (!_goodsTblView) {
        _goodsTblView = [[CNLiveOrderListCommonView alloc]initWithFrame:CGRectMake(KScreenWidth *2, 0, KScreenWidth, KScreenHeight - KCategoryViewHeight - kNavigationBarHeight) orderStatus:2];
//        _goodsTblView.backgroundColor = [UIColor orangeColor];
        
    }
    return _goodsTblView;
}
- (CNLiveOrderListCommonView *)evaluateTblView {
    if (!_evaluateTblView) {
        _evaluateTblView = [[CNLiveOrderListCommonView alloc]initWithFrame:CGRectMake(KScreenWidth *3, 0, KScreenWidth, KScreenHeight - KCategoryViewHeight -kNavigationBarHeight) orderStatus:3];
    }
    return _evaluateTblView;
}
@end
