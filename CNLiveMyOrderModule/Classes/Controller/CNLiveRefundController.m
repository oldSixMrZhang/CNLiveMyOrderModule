//
//  CNLiveRefundController.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/25.
//

#import "CNLiveRefundController.h"
#import "CNLiveMineOrderTableViewCell.h"
#import "CNLiveOrderModel.h"
#import "CNLiveOrderDetailController.h"
#import "CNLiveNoOrderView.h"
#import "UIColor+CNLiveExtension.h"
#import <DSCnliveShopSDK/DSAfterSaleListViewController.h>
#import "CNLiveOrderViewModel.h"
#import "CNLiveNetworking.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryIndicatorLineView.h"
#import "CNLiveDefinesHeader.h"
#import "UIColor+CNLiveExtension.h"
#import "MJRefresh.h"
#import "CNLiveOrderEventHandle.h"
#import "CNLiveCommonCategory.h"
#import <DSCnliveShopSDK/DSAfterSaleListViewController.h>
//#import "TIMAdapter.h"
//#import "CommonLibrary.h"
#import "CNLiveRefreshHeader.h"
#import "HUDHelper.h"
#import "CNLiveErrorOrNoNetView.h"
static const CGFloat KCategoryViewHeight = 44;
@interface CNLiveRefundController ()<UITableViewDelegate,UITableViewDataSource,CNLiveMineOrderTableViewCellDelegate,JXCategoryViewDelegate>
{
   
}
@property (nonatomic, weak) UIView *line;
@property (nonatomic, strong) NSMutableArray *titleLists;
@property (nonatomic, strong) NSMutableArray *listArr;  //数据源
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) CNLiveNoOrderView *noDataView;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, assign) BOOL next;
@property (nonatomic, strong) NSArray *titles;
@property (nonatomic, strong) JXCategoryTitleView *titleCategoryView;
@property (nonatomic, strong) JXCategoryIndicatorLineView *lineView;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, assign) NSInteger index;
@property (nonatomic, strong) DSAfterSaleListViewController *listVc;
@end

@implementation CNLiveRefundController

- (void)dealloc {
    NSLog(@"退款/售后走了dealloc吗");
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
//    self.title = @"退款/售后";
    self.titles = @[@"服务售后",@"商品售后"];
    _listArr = [NSMutableArray array];
    _page = 1;
    self.index = 0;
    UIBarButtonItem *callItem = [[UIBarButtonItem alloc]initWithImage:[UIImage cnliveImageInBundleWithImageName:@"dd_dianhua" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]] style:UIBarButtonItemStylePlain target:self action:@selector(callItemAction)];
    self.navigationItem.rightBarButtonItem = callItem;
//    [self.view addSubview:self.tableView];
    [self.view addSubview:self.scrollView];
    [self requestRefundDataWithPage:_page];
   
    
}
- (void)viewDidLayoutSubviews {
     [super viewDidLayoutSubviews];
    self.titleCategoryView.frame = CGRectMake(60, kVerticalStatusHeight, KScreenWidth - 160 , KCategoryViewHeight);
}
- (JXCategoryTitleView *)myCategoryView {
    return (JXCategoryTitleView *)self.titleCategoryView;
}

- (JXCategoryBaseView *)preferredCategoryView {
    return [[JXCategoryTitleView alloc] init];
}
#pragma mark -打电话
- (void)callItemAction {
     NSString *callPhone = [NSString stringWithFormat:@"telprompt://%@",@"010-65832485"];
        // 大于等于10.0系统使用此openURL方法
        if (@available(iOS 10.0, *)) {
            [[UIApplication sharedApplication]openURL:[NSURL URLWithString:callPhone] options:@{} completionHandler:nil];
        } else {
           [[UIApplication sharedApplication]openURL:[NSURL URLWithString:callPhone]];
        }
}
#pragma mark - 请求数据
- (void)requestRefundDataWithPage:(NSInteger)page {
    if (![CNLiveNetworking isNetworking]) {
        [QMUITips showError:@"网络不给力" inView:self.view hideAfterDelay:1.5f];
        return;
    }
    __weak typeof(self) weakSelf = self;
//    [QMUITips showLoadingInView:self.view];
    [CNLiveOrderViewModel requestRefundDataWithPage:page success:^(NSMutableArray * _Nonnull array, BOOL haveNext) {
//        [QMUITips hideAllToastInView:self.view animated:YES];
        __strong typeof(weakSelf) strongSelf = weakSelf;
        if (!strongSelf) {
            return ;
        }
        if ([strongSelf.tableView.mj_header isRefreshing]) {
            [strongSelf.tableView.mj_header endRefreshing];
        }
        if ([strongSelf.tableView.mj_footer isRefreshing]) {
            [strongSelf.tableView.mj_footer endRefreshing];
        }
        self.next = haveNext;
        strongSelf.tableView.mj_footer.hidden = !strongSelf.next;
        if (haveNext) {
            strongSelf.page ++;
        }else {
            [strongSelf.tableView.mj_footer endRefreshingWithNoMoreData];
        }
        [strongSelf.listArr addObjectsFromArray:array];
        if (strongSelf.listArr.count == 0) {
            [strongSelf.view addSubview:self.noDataView];
        }else {
            [strongSelf.noDataView removeFromSuperview];
            [strongSelf.tableView reloadData];
        }
        
    } failure:^(NSError * _Nonnull error) {
        weakSelf.tableView.mj_footer.hidden = YES;
        [weakSelf.tableView.mj_footer endRefreshing];
        [weakSelf.tableView.mj_header endRefreshing];
        if (weakSelf.listArr.count > 0) {
            [QMUITips showWithText:error.localizedDescription inView:self.view hideAfterDelay:1.5f];
        } else {
            if (error.code == -1009 || error.code == -1001) {
                [self showErrorRetryType:OrderRetryTypeNoNet noNet:YES];
            } else {
                [self showErrorRetryType:OrderRetryTypeError noNet:NO];
            }
            
        }
    }];
}
#pragma mark -显示错误页
- (void)showErrorRetryType:(OrderRetryType)type noNet:(BOOL)noNet {
    [CNLiveErrorOrNoNetView showErrorByType:type view:self.view hidenRetry:self.listArr.count > 0 handle:^{
        [self retryLoadData];
    }];
}

#pragma mark - 下拉刷新
-(void)refreshData {
    _page = 1;
    if (self.listArr.count > 0) {
        [self.listArr removeAllObjects];
    }
    [self requestRefundDataWithPage:_page];
}
#pragma mark - 上拉加载更多
- (void)loadMoreData {
    [self requestRefundDataWithPage:_page];
}
#pragma mark - 重试
- (void)retryLoadData {
    _page = 1;
    if (self.listArr.count > 0) {
        [self.listArr removeAllObjects];
    }
    [self requestRefundDataWithPage:_page];
}
#pragma mark -JXCategoryViewDelegate
- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index {
    self.index = index;
    switch (index) {
        case 0:{
            [self.tableView reloadData];
        }
            break;
        case 1:{
            [self.scrollView addSubview:self.listVc.view];
        }
            break;
            
        default:
            break;
    }
}
#pragma mark - CNMineOrderTableViewCellDelegate
- (void)cellWithOrderModel:(CNLiveOrderList *)model type:(CNLiveMineOrderButtonItemType)type {
    switch (type) {
        case CNLiveMineOrderButtonItemTypeContactDaRen:
        {
#pragma mark -TODO联系达人(这里需要)CNChatViewController还没有封装
            
        }
        break;
        case CNLiveMineOrderButtonItemTypeRefundDetail: {
            [CNLiveOrderEventHandle refundDetail:model jumpBlock:^(NSString * _Nonnull orderId) {
                CNLiveOrderDetailController *vc = [[CNLiveOrderDetailController alloc]init];
                vc.orderId = orderId;
                [self.navigationController pushViewController:vc animated:YES];
            }];
        }
            break;
        case CNLiveMineOrderButtonItemTypeReminder:{
            [CNLiveOrderEventHandle reminderOrder:model superView:self.view complete:^(NSString * _Nonnull msg) {
                [[HUDHelper sharedInstance]tipMessage:msg];
            }];
        }
            break;
        case CNLiveMineOrderButtonItemTypeRefund:{
#pragma mark -申请退款
        }
            break;
        case CNLiveMineOrderButtonItemTypeConfirmReceipt: { //确认收货
            [CNLiveOrderEventHandle confirmRecv:model itemId:@"" superView:self.view complete:^(BOOL ret) {
                if (ret) {
#pragma mark -这里要在看看,为什么传0呢
                    [self requestRefundDataWithPage:0];
                }
            }];
        }
            break;
        default:
            break;
    }
}
#pragma mark - UITableViewDelegate,UITableViewDataSource
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.listArr.count;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *cellId = @"CNMineOrderTableViewCell";
    CNLiveMineOrderTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellId];
    if (!cell) {
        cell = [[CNLiveMineOrderTableViewCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellId];
    }
    CNLiveOrderList *model = self.listArr[indexPath.row];
    cell.delegate = self;
    [cell configOrderList:model delegate:self];
    return cell;
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    CNLiveOrderList *model = self.listArr[indexPath.row];
    return [model.orderItem cellHeight];
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self.tableView qmui_clearsSelection];
    CNLiveMineOrderTableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    [CNLiveOrderEventHandle orderDetail:cell.list orderBlock:^(NSString * _Nonnull orderId) {
        CNLiveOrderDetailController *vc= [[CNLiveOrderDetailController alloc]init];
        vc.orderId = orderId;
        [self.navigationController pushViewController:vc animated:YES];
    }];
}
#pragma mark - lazy
- (JXCategoryTitleView *)titleCategoryView{
    if (!_titleCategoryView) {
        _titleCategoryView = [[JXCategoryTitleView alloc]initWithFrame:CGRectMake(60, kVerticalStatusHeight, KScreenWidth -160 , KCategoryViewHeight)];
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
        _scrollView = [[UIScrollView alloc]initWithFrame:CGRectMake(0,kNavigationBarHeight,scrollW, scrollH)];
        _scrollView.contentSize = CGSizeMake(scrollW *2, scrollH);
        _scrollView.backgroundColor = [UIColor whiteColor];
        _scrollView.showsHorizontalScrollIndicator = NO;
        _scrollView.showsVerticalScrollIndicator = NO;
        _scrollView.pagingEnabled = NO;
        _scrollView.scrollEnabled = NO;
        _scrollView.delegate = self;
        [_scrollView addSubview:self.tableView];
    }
    return _scrollView;
}
- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 0, KScreenWidth, KScreenHeight-kNavigationBarHeight) style:UITableViewStylePlain];
        _tableView.backgroundColor = [UIColor whiteColor];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.mj_header = [CNLiveRefreshHeader headerWithRefreshingTarget:self refreshingAction:@selector(refreshData)];
        _tableView.mj_footer = [MJRefreshBackNormalFooter footerWithRefreshingTarget:self refreshingAction:@selector(loadMoreData)];
    }
    return _tableView;
}
- (DSAfterSaleListViewController *)listVc{
    if (!_listVc) {
        _listVc = [[DSAfterSaleListViewController alloc]init];
        _listVc.view.frame = CGRectMake(KScreenWidth, 0, KScreenWidth, KScreenHeight - kNavigationBarHeight);
        _listVc.isNeedNavigationBar = YES;
    }
    return _listVc;
}
- (CNLiveNoOrderView *)noDataView {
    if (!_noDataView) {
        _noDataView = [[CNLiveNoOrderView alloc]initWithFrame:CGRectMake(0, 0, KScreenWidth, KScreenHeight - kNavigationBarHeight)];
        [_noDataView setImageName:[UIImage cnliveImageInBundleWithImageName:@"dd_wutuikuan" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]] title:@"您还没有相关退款的订单" customTopH:109];
    }
    return _noDataView;
}

@end
