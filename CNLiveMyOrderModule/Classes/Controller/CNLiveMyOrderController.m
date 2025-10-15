//
//  CNLiveMyOrderController.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/15.
//

#import "CNLiveMyOrderController.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryIndicatorLineView.h"
#import "UIColor+CNLiveExtension.h"
#import "CNLiveDefinesHeader.h"
#import <Masonry/Masonry.h>
#import "CNLiveServiceOrderController.h"
#import <DSCnliveShopSDK/DSOrderListViewController.h>
#import <DSCnliveShopSDK/DSROrderListViewController.h>
static const CGFloat KCategoryViewHeight = 44;
@interface CNLiveMyOrderController ()<JXCategoryViewDelegate,UIScrollViewDelegate>
@property (nonatomic, strong) JXCategoryTitleView *titleCategoryView;
@property (nonatomic, strong) NSArray *titles;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) DSOrderListViewController *orderVc; //商品订单
@property (nonatomic, strong) DSROrderListViewController *foodVc; //餐饮订单
@property (nonatomic, strong) CNLiveServiceOrderController *serviveVc; //服务订单
@property (nonatomic, strong) JXCategoryIndicatorLineView *lineView;
@property (nonatomic, assign) NSInteger index;

@end

@implementation CNLiveMyOrderController

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
     self.navigationController.navigationBarHidden = NO;
}
- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    self.navigationController.navigationBarHidden = NO;
}
#pragma mark - 前一个页面传过来点击哪个
- (void)getOrderType:(NSInteger)type {
    self.status = type;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.titles = @[@"服务订单",@"商品订单",@"餐饮订单"];
    [self addSubViews];
}
#pragma mark - initWithViews
- (void)addSubViews {
    [self.view addSubview:self.scrollView];
}
- (void)viewDidLayoutSubviews {
     [super viewDidLayoutSubviews];
    self.titleCategoryView.frame = CGRectMake(60, kVerticalStatusHeight, KScreenWidth -120 , KCategoryViewHeight);
    NSLog(@"打印看看这里的status%d",kVerticalStatusHeight);
}
- (JXCategoryTitleView *)myCategoryView {
    return (JXCategoryTitleView *)self.titleCategoryView;
}

- (JXCategoryBaseView *)preferredCategoryView {
    return [[JXCategoryTitleView alloc] init];
}
#pragma mark - JXCategoryDelegate
- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index
{
    self.index = index;
    switch (index) {
        case 0:{
            self.lineView.indicatorColor = CNLiveColorWithHexString(@"333333");
            self.titleCategoryView.titleSelectedColor = CNLiveColorWithHexString(@"23D41E");
            [self.scrollView addSubview:self.serviveVc.view];
            
        }
            break;
        case 1:{
            self.lineView.indicatorColor = CNLiveColorWithHexString(@"#FF725C");
            self.titleCategoryView.titleSelectedColor = CNLiveColorWithHexString(@"#FF725C");
            [self.scrollView addSubview:_orderVc.view];
        }
            break;
        case 2:{
            self.lineView.indicatorColor = CNLiveColorWithHexString(@"#FF725C");
            self.titleCategoryView.titleSelectedColor = CNLiveColorWithHexString(@"#FF725C");
            [self.scrollView addSubview:self.foodVc.view];
            
        }
            break;
            
        default:
            break;
    }
}
- (void)setIndex:(NSInteger)index {
    _index = index;
    switch (index) {
        case 0:{
            self.lineView.indicatorColor = CNLiveColorWithHexString(@"333333");
                       self.titleCategoryView.titleSelectedColor = CNLiveColorWithHexString(@"23D41E");
        }
            break;
        case 1:{
            self.lineView.indicatorColor = CNLiveColorWithHexString(@"#FF725C");
            self.titleCategoryView.titleSelectedColor = CNLiveColorWithHexString(@"#FF725C");
        }
            break;
        case 2:{
            self.lineView.indicatorColor = CNLiveColorWithHexString(@"#FF725C");
                       self.titleCategoryView.titleSelectedColor = CNLiveColorWithHexString(@"#FF725C");
        }
            break;
        default:
            break;
    }
}
#pragma mark - 懒加载

- (JXCategoryTitleView *)titleCategoryView{
    if (!_titleCategoryView) {
        _titleCategoryView = [[JXCategoryTitleView alloc]initWithFrame:CGRectMake(60, kVerticalStatusHeight, KScreenWidth -120 , KCategoryViewHeight)];
        NSLog(@"打印看看这里的category高度%d",kVerticalStatusHeight);
        _titleCategoryView.titles = self.titles;
        _titleCategoryView.delegate = self;
        _titleCategoryView.titleColor = CNLiveColorWithHexString(@"333333");
        _titleCategoryView.titleSelectedColor = CNLiveColorWithHexString(@"23D41E");
        _titleCategoryView.titleFont = [UIFont systemFontOfSize:16];
        _titleCategoryView.titleLabelZoomScale = 1.0;
        _titleCategoryView.collectionView.scrollEnabled = NO;
        _titleCategoryView.titleLabelZoomEnabled = NO;
        _titleCategoryView.defaultSelectedIndex = 0;
        _titleCategoryView.cellWidth = 60;
        _titleCategoryView.collectionView.frame = _titleCategoryView.bounds;
        self.lineView = [[JXCategoryIndicatorLineView alloc] init];
        self.lineView.indicatorColor = CNLiveColorWithHexString(@"23D41E");
        self.lineView.indicatorWidth = JXCategoryViewAutomaticDimension;
        _titleCategoryView.indicators = @[self.lineView];
        _titleCategoryView.contentScrollView = self.scrollView;
        self.navigationItem.titleView = self.titleCategoryView;
    }
    return _titleCategoryView;
}
- (UIScrollView *)scrollView {
    
    if (!_scrollView) {
        CGFloat scrollW = KScreenWidth;
        CGFloat scrollH = KScreenHeight - kNavigationBarHeight;
        NSLog(@"打印看看这里的导航栏高度%d",kNavigationBarHeight);
        _scrollView = [[UIScrollView alloc]initWithFrame:CGRectMake(0,kNavigationBarHeight,scrollW, scrollH)];
        _scrollView.contentSize = CGSizeMake(scrollW *3, scrollH);
        _scrollView.backgroundColor = [UIColor whiteColor];
        _scrollView.showsHorizontalScrollIndicator = NO;
        _scrollView.showsVerticalScrollIndicator = NO;
        _scrollView.pagingEnabled = NO;
        _scrollView.scrollEnabled = NO;
        _scrollView.delegate = self;
        CNLiveServiceOrderController *serviceVc = [[CNLiveServiceOrderController alloc]init];
        serviceVc.view.frame = CGRectMake(0, 0, scrollW, scrollH);
        serviceVc.status = self.status;
        self.serviveVc = serviceVc;
        [self addChildViewController:serviceVc];
        [_scrollView addSubview:serviceVc.view];
        DSOrderListViewController *orderVc = [[DSOrderListViewController alloc]init];
        orderVc.view.frame = CGRectMake(KScreenWidth, 0, scrollW, scrollH);
        orderVc.display = DSOrderListDisplayTotal;
        orderVc.isNeedNavigationBar = NO;
        self.orderVc = orderVc;
        DSROrderListViewController *foofVc = [[DSROrderListViewController alloc]init];
        foofVc.view.frame = CGRectMake(KScreenWidth *2, 0, scrollW, scrollH);
        foofVc.isNeedNavigationBar = NO;
        self.foodVc = foofVc;
        
    }
    return _scrollView;
}
@end
