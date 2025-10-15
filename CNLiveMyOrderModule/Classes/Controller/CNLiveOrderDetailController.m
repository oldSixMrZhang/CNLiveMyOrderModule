//
//  CNLiveOrderDetailController.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/20.
//

#import "CNLiveOrderDetailController.h"
#import "CNLiveMineOrderView.h"
#import "CNLiveCutDown.h"
#import "QMUIKit.h"
#import "CNLiveBaseKit.h"
#import "YYKit.h"
#import "MJExtension.h"
#import "CNLiveOrderList.h"
#import "Masonry.h"
#import "CNLiveErrorOrNoNetView.h"
#import "CNLiveOrderEventHandle.h"
#import "TIMAdapter.h"
#import "CommonLibrary.h"
#import "CNLiveCommonCategory.h"
#import "CNLiveAddPopFuncView.h"
#import "CNLiveOrderDetailContentView.h"
#import "CNLiveOrderViewModel.h"
#import "CNLiveEvaluateController.h"
#import <DSCnliveShopSDK/DSCnliveShopSDK.h>
#import "CNLiveApplyRefundController.h"
#import "CNLiveQrCodeServiceProtocol.h"
#define Default_H   45
@interface CNLiveOrderDetailController ()<CNLiveRefundVoucherViewDelegate,CNAddPopFuncViewDelegate,CNLiveAddressViewDelegate>
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) CNLiveAddPopFuncView *popFunItemView;
//点击navbar右上角弹出的view
@property (nonatomic, strong) CNLiveOrderDetailStatusView *statusView;
//订单状态
@property (nonatomic, strong) CNLiveRefundFailView *failView;
//退款失败
@property (nonatomic, strong) CNLiveAddressView *addressView;
@property (nonatomic, strong) CNLiveRefundProcessView *progressView;
//退款进度
@property (nonatomic, strong) CNLiveContactDarenView *contactDarenView;
//联系卖家
@property (nonatomic, strong) CNLiveIconView *iconView;
//头像
@property (nonatomic, strong) CNLiveOrderDetailContentView *kindView;
//订单详情
@property (nonatomic, strong) CNLiveServiceTypeView *serviceView;
//服务内容
@property (nonatomic, strong) CNLiveOrderNormalView *feeView;
//服务费
@property (nonatomic, strong) CNLiveOrderNormalView *freightView;           //运费
@property (nonatomic, strong) CNLiveOrderNormalView *deliveryView;          //配送方式
@property (nonatomic, strong) CNLiveActuallyPaidView *totalView;            //总价
@property (nonatomic, strong) CNLiveOrderNormalView *refunEnableView;;      //是否允许退款
@property (nonatomic, strong) CNLiveRefundReasonAndNoteView *noteView;      //退款原因
@property (nonatomic, strong) CNLiveRefundVoucherView *voucherView;         //凭证
@property (nonatomic, strong) CNLiveFuncView *funcView;
//底部工具栏
@property (nonatomic, strong) CNLiveOrderNormalView *goodsInfoView;         //商品信息
@property (nonatomic, strong) CNLiveOrderTimeView *timeView;//订单时间
@property (nonatomic, strong) UIView *line1;
@property (nonatomic, strong) UIView *line2;
@property (nonatomic, strong) UIView *line3;
@property (nonatomic, strong) UIView *line4;
@property (nonatomic, strong) UIView *line5;
@property (nonatomic, strong) UIView *line6;
@property (nonatomic, strong) UIView *line7;
@property (nonatomic, strong) CNLiveOrderList *list;
@property (nonatomic, assign) BOOL showFuncView;
@property (nonatomic, assign) BOOL showRejectedView;
@property (nonatomic, assign) BOOL showReason; //是否显示退款原因view
@property (nonatomic, assign) BOOL refund; //是否为退款状态
@property (nonatomic, assign) BOOL showVoucher; //是否显示凭证view
@property (nonatomic, strong) CNLiveCutDown *cutdownTimer;
@property (nonatomic, assign) BOOL isShowPicOrVideo; //隐藏状态栏
@property (nonatomic, strong) NSDictionary *qrParameterDic; // 保存生成的二维码数据
@property (nonatomic, strong) UIButton *moreBtn;//右上角按钮
@end

@implementation CNLiveOrderDetailController
- (void)dealloc
{
    NSLog(@"走了详情页的dealloc了吗");
}
- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [QMUITips hideAllToastInView:self.view animated:YES];
    [_cutdownTimer destroyTimer];   //销毁计时器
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
    self.title = @"订单详情";
    [self addSubViews];
    [self initNavBar];
    _showReason = NO;
    _showRejectedView = NO ;
    _showFuncView = YES;
    _refund = NO;
    _showVoucher = NO;
     self.view.backgroundColor = kWeChatBgColor;
     [self.view addSubview:self.scrollView];
    [self requestData:self.orderId];
//    [self loadData];
    //底部工具栏响应事件
    [self bottomFuncEvent];
}
- (void)addSubViews {
    [self.scrollView addSubview:self.statusView];
    [self.scrollView addSubview:self.failView];
    [self.scrollView addSubview:self.addressView];
    [self.scrollView addSubview:self.progressView];
    [self.scrollView addSubview:self.contactDarenView];
    [self.scrollView addSubview:self.goodsInfoView];
    [self.scrollView addSubview:self.iconView];
    [self.scrollView addSubview:self.kindView];
    [self.scrollView addSubview:self.serviceView];
    [self.scrollView addSubview:self.feeView];
    [self.scrollView addSubview:self.freightView];
    [self.scrollView addSubview:self.deliveryView];
    [self.scrollView addSubview:self.totalView];
    [self.scrollView addSubview:self.timeView];
    
    [self.scrollView addSubview:self.refunEnableView];
    [self.scrollView addSubview:self.noteView];
    [self.scrollView addSubview:self.voucherView];
    [self.scrollView addSubview:self.funcView];
    
    [self.scrollView addSubview:self.line1];
    [self.scrollView addSubview:self.line2];
    [self.scrollView addSubview:self.line3];
    [self.scrollView addSubview:self.line4];
    [self.scrollView addSubview:self.line5];
    [self.scrollView addSubview:self.line6];
    [self.scrollView addSubview:self.line7];
    [self p_addMasonry];
    
}
- (void)initNavBar
{
    _moreBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    _moreBtn.frame = CGRectMake(0, 0, 30, 30);
    [_moreBtn setImage:[UIImage cnliveImageInBundleWithImageName:@"dd_gengduo2" bundle:@"CNLiveMyOrderModule.bundle/CNLiveMyOrderModule" targetClass:[self class]] forState:UIControlStateNormal];
    [_moreBtn addTarget:self action:@selector(rightNavItemAction:) forControlEvents:UIControlEventTouchUpInside];
    _moreBtn.hidden = YES;
    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithCustomView:_moreBtn];
    self.navigationItem.rightBarButtonItem = item;
}
#pragma mark - Masonry
- (void)p_addMasonry {
    [self.statusView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.top.mas_equalTo(self.scrollView);
        make.width.mas_equalTo(kScreenWidth);
        make.height.mas_equalTo(0);
    }];
    
    [self.addressView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(kScreenWidth);
    }];
    
    [self.progressView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(kScreenWidth);
    }];
    
    [self.failView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(kScreenWidth);
    }];
    
    if (_showRejectedView) {
        [self.failView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.top.mas_equalTo(self.statusView.mas_bottom).mas_offset(10);
            make.width.mas_equalTo(kScreenWidth);
        }];
    } else {
        self.failView.hidden = YES;
    }
    
    if (_refund) {
        
        self.addressView.hidden = YES;
        self.progressView.hidden = NO;
        
        if (_showRejectedView) {
            
            [self.progressView mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.left.mas_equalTo(0);
                make.top.mas_equalTo(self.failView.mas_bottom).mas_offset(10);
                make.width.mas_equalTo(kScreenWidth);
                make.height.mas_equalTo(170);
            }];
            
        } else {
            
            [self.progressView mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.left.mas_equalTo(0);
                make.top.mas_equalTo(self.statusView.mas_bottom).mas_offset(10);
                make.width.mas_equalTo(kScreenWidth);
                make.height.mas_equalTo(170);
            }];
            
        }
        
        [self.contactDarenView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.top.mas_equalTo(self.progressView.mas_bottom).mas_offset(10);
            make.width.mas_equalTo(kScreenWidth);
            make.height.mas_equalTo(55);
        }];
        
    } else {
        
        self.addressView.hidden = NO;
        self.progressView.hidden = YES;
        
        [self.addressView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.top.mas_equalTo(self.statusView.mas_bottom);
            make.width.mas_equalTo(kScreenWidth);
        }];
        
        [self.contactDarenView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.top.mas_equalTo(self.addressView.mas_bottom).mas_offset(10);
            make.width.mas_equalTo(kScreenWidth);
            make.height.mas_equalTo(55);
        }];
    }
    
    [self.goodsInfoView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(kScreenWidth);
    }];
    
    [self.iconView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(kScreenWidth);
    }];
    
    if (_refund) {
        
        self.iconView.hidden = YES;
        _goodsInfoView.hidden = NO;
        
        [self.goodsInfoView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.top.mas_equalTo(self.contactDarenView.mas_bottom).mas_offset(10);
            make.width.mas_equalTo(kScreenWidth);
            make.height.mas_equalTo(55);
        }];
        
        [self.line1 mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.width.mas_equalTo(KScreenWidth);
            make.bottom.mas_equalTo(self.goodsInfoView.mas_bottom);
            make.height.mas_equalTo(0.5);
        }];
        
        [self.kindView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.top.mas_equalTo(self.goodsInfoView.mas_bottom);
            make.width.mas_equalTo(kScreenWidth);
            //            make.height.mas_equalTo(95);
        }];
        
    } else {
        
        self.iconView.hidden = NO;
        _goodsInfoView.hidden = YES;
        
        [self.iconView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.top.mas_equalTo(self.contactDarenView.mas_bottom).mas_offset(10);
            make.width.mas_equalTo(kScreenWidth);
            make.height.mas_equalTo(70);
        }];
        
        [self.line1 mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(10);
            make.width.mas_equalTo(KScreenWidth-20);
            make.bottom.mas_equalTo(self.iconView.mas_bottom);
            make.height.mas_equalTo(0.5);
        }];
        
        [self.kindView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.top.mas_equalTo(self.iconView.mas_bottom);
            make.width.mas_equalTo(kScreenWidth);
            //            make.height.mas_equalTo(95);
        }];
    }
    
    [self.line2 mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(10);
        make.width.mas_equalTo(KScreenWidth-20);
        make.bottom.mas_equalTo(self.kindView.mas_bottom);
        make.height.mas_equalTo(0.5);
    }];
    
    [self.serviceView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.top.mas_equalTo(self.kindView.mas_bottom);
        make.width.mas_equalTo(kScreenWidth);
        make.height.mas_equalTo(Default_H);
    }];
    
    [self.line3 mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(10);
        make.width.mas_equalTo(KScreenWidth-20);
        make.bottom.mas_equalTo(self.serviceView.mas_bottom);
        make.height.mas_equalTo(0.5);
    }];
    
    [self.feeView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.top.mas_equalTo(self.serviceView.mas_bottom);
        make.width.mas_equalTo(kScreenWidth);
        make.height.mas_equalTo(Default_H);
    }];
    
    [self.line4 mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(10);
        make.width.mas_equalTo(KScreenWidth-20);
        make.bottom.mas_equalTo(self.feeView.mas_bottom);
        make.height.mas_equalTo(0.5);
    }];
    
    [self.freightView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.top.mas_equalTo(self.feeView.mas_bottom);
        make.width.mas_equalTo(kScreenWidth);
        make.height.mas_equalTo(Default_H);
    }];
    
    [self.line5 mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(10);
        make.width.mas_equalTo(KScreenWidth-20);
        make.bottom.mas_equalTo(self.freightView.mas_bottom);
        make.height.mas_equalTo(0.5);
    }];
    
    [self.deliveryView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.top.mas_equalTo(self.line5.mas_bottom);
        make.width.mas_equalTo(kScreenWidth);
        make.height.mas_equalTo(Default_H);
    }];
    
    [self.refunEnableView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.top.mas_equalTo(self.deliveryView.mas_bottom).mas_offset(10);
        make.width.mas_equalTo(kScreenWidth);
        make.height.mas_equalTo(Default_H);
    }];
    
    [self.totalView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.top.mas_equalTo(self.refunEnableView.mas_bottom).mas_offset(10);
        make.width.mas_equalTo(kScreenWidth);
    }];
    
    [self.timeView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.top.mas_equalTo(self.totalView.mas_bottom).mas_offset(10);
        make.width.mas_equalTo(kScreenWidth);
    }];
    
    //    if (_showFuncView) {
    //        [self.line7 mas_remakeConstraints:^(MASConstraintMaker *make) {
    //            make.left.mas_equalTo(10);
    //            make.width.mas_equalTo(KScreenWidth-20);
    //            make.bottom.mas_equalTo(self.totalView.mas_bottom);
    //            make.height.mas_equalTo(0.5);
    //        }];
    //
    //    }
    
    [self.noteView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(kScreenWidth);
    }];
    
    [self.voucherView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(kScreenWidth);
    }];
    
    if (_showReason) {
        
        self.noteView.hidden = NO;
        
        [self.noteView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.top.mas_equalTo(self.timeView.mas_bottom).mas_offset(10);
            make.width.mas_equalTo(kScreenWidth);
        }];
        
        if (_showVoucher) {
            [self.voucherView mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.left.mas_equalTo(0);
                make.top.mas_equalTo(self.noteView.mas_bottom).mas_offset(10);
                make.width.mas_equalTo(kScreenWidth);
            }];
        }
        
    }
    
    if (_showFuncView) {
        
        if (_showReason) {
            
            if (_showVoucher) {
                [self.funcView mas_remakeConstraints:^(MASConstraintMaker *make) {
                    make.left.mas_equalTo(0);
                    make.top.mas_equalTo(self.voucherView.mas_bottom).mas_offset(10);
                    make.width.mas_equalTo(kScreenWidth);
                    make.height.mas_equalTo(60);
                }];
            } else {
                [self.funcView mas_remakeConstraints:^(MASConstraintMaker *make) {
                    make.left.mas_equalTo(0);
                    make.top.mas_equalTo(self.noteView.mas_bottom).mas_offset(10);
                    make.width.mas_equalTo(kScreenWidth);
                    make.height.mas_equalTo(60);
                }];
            }
            
        } else {
            [self.funcView mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.left.mas_equalTo(0);
                make.top.mas_equalTo(self.timeView.mas_bottom).mas_offset(10);
                make.width.mas_equalTo(kScreenWidth);
                make.height.mas_equalTo(60);
            }];
        }
    }
}

#pragma mark - requestData
- (void)requestData:(NSString *)orderId {
    __weak typeof(self) weakSelf = self;
    [self.scrollView removeAllSubviews];
    [_cutdownTimer destroyTimer];
    [QMUITips showLoadingInView:self.view];
    [CNLiveOrderViewModel requestOrderDetaielWithOrderId:self.orderId success:^(CNLiveOrderList * _Nonnull list) {
        __strong typeof(weakSelf) strongSelf = weakSelf;
        if (!strongSelf) {
            return ;
        }
        strongSelf.moreBtn.hidden = NO;
        [QMUITips hideAllToastInView:strongSelf.view animated:YES];
        CNLiveOrderListOrderItem *orderItem = list.orderItem;
        CNLiveOrderRefundItem *refundItem = list.refundMsg;
//        strongSelf.qrParameterDic = @{OrderIdKey:orderItem.orderId};
        if (refundItem.imgPathArray.count > 0) {
            strongSelf.showVoucher = YES;
            strongSelf.voucherView.hidden = NO;
        }else
        {
            strongSelf.voucherView.hidden = YES;
            strongSelf.showVoucher = NO;
        }
        //用户端申请退款，确认退款，退款失败，退款成功状态下不显示funcView
        if (orderItem.status == 8 ||
            orderItem.status == 9 ||
            orderItem.status == 11 ||
            orderItem.status == 12) {
            strongSelf.showFuncView = NO;
        }
        if (!strongSelf.showFuncView) {
            strongSelf.funcView.hidden = YES;
        } else {
            strongSelf.funcView.hidden = NO;
        }
        
        //为退款状态
        if (orderItem.status >= 8 && orderItem.status <= 12) {
            strongSelf.refund = YES;
            strongSelf.showReason = YES;
        }else {
            strongSelf.refund = NO;
            strongSelf.showReason = NO;
        }
        if (orderItem.status == 10) {
            strongSelf.showRejectedView = YES;
        } else {
            strongSelf.showRejectedView = NO;
        }
        //没付款之前不显示生成二维码
        if (orderItem.status == 0 || orderItem.status == 1 ||
            orderItem.status == 2 || orderItem.status == 3 ||
            orderItem.status == 4) {
            strongSelf.moreBtn.hidden = YES;
        }
        [strongSelf addSubViews];
        strongSelf.list = list;
        strongSelf.statusView.list = list;
        strongSelf.iconView.list = list;
        strongSelf.kindView.list = list;
        strongSelf.serviceView.list = list;
        strongSelf.totalView.list = list;
        strongSelf.contactDarenView.list = list;
        //如果凭证image数量大于0，显示凭证view
        if (strongSelf.showVoucher) {
            strongSelf.voucherView.list = list;
        }
        if (strongSelf.showRejectedView) {
            strongSelf.failView.list = list;
        }
        if (strongSelf.showReason) {
            strongSelf.noteView.list = list;
        }
        if (strongSelf.refund) {
            strongSelf.progressView.list = list;
        } else {
            
            if ([NSString isEmpty:list.contactMsg.contactPhone] && [NSString isEmpty:list.defaultContactMsg.defaultContactPhone]) {
                strongSelf.addressView.allowEdit = YES;
            }
            else if (![NSString isEmpty:list.contactMsg.contactPhone])
            {
                strongSelf.addressView.list = list;
                
            }
            else if (![NSString isEmpty:list.defaultContactMsg.defaultContactPhone])
            {
                strongSelf.addressView.allowEdit = YES;
                strongSelf.addressView.list = list;
                
            }
            else {
                strongSelf.addressView.list = list;
            }
            

            [DSAddressRequest postMyFirstAddressWithUid:[IMAPlatform sharedInstance].host.userId storeId:nil result:^(DSAddressModel * _Nonnull addressModel, NSString * _Nonnull errorMessage) {
                [strongSelf.addressView updateFirstAddress:addressModel];
            }];
        }
        if (orderItem.status == 7) {
            strongSelf.voucherView.hidden = YES;
            [strongSelf.voucherView removeFromSuperview];
            strongSelf.noteView.hidden = YES;
            [strongSelf.noteView removeFromSuperview];
        }
        strongSelf.timeView.list = list;
        [strongSelf.feeView setTitle:@"服务费" subTitle:[NSString stringWithFormat:@"%.2f",(float)orderItem.fee]];
        [strongSelf.freightView setTitle:@"运费" subTitle:[NSString stringWithFormat:@"%.2f",(float)orderItem.freight]];
        [strongSelf.refunEnableView setTitle:@"是否可以退款" subTitle:orderItem.refundable == true ? @"是" : @"否"];
        [strongSelf.deliveryView setTitle:@"配送方式" subTitle:orderItem.distributionContent];
        [strongSelf.view layoutIfNeeded];
        if (!strongSelf.showFuncView) {
            if (strongSelf.showVoucher) {
                strongSelf.scrollView.contentSize = CGSizeMake(kScreenWidth, weakSelf.voucherView.bottom);
            } else {
                strongSelf.scrollView.contentSize = CGSizeMake(kScreenWidth, weakSelf.noteView.bottom);
            }
        } else {
            [strongSelf configFuncItems:list];
            strongSelf.scrollView.contentSize = CGSizeMake(kScreenWidth, self.funcView.bottom);
        }
        
    } failure:^(NSError * _Nonnull error) {
        if (error.code == -1009 || error.code == -1001) {
            [weakSelf showErrorRetryType:OrderRetryTypeNoNet noNet:YES];
        }else if (error.code == 405) {
            weakSelf.scrollView.backgroundColor = kWhiteColor;
            weakSelf.moreBtn.hidden = YES;
            [weakSelf showEmptyViewWithImage:[UIImage imageNamed:@"zhuangtai_kong"] text:@"此订单已删除" detailText:@"" buttonTitle:@"" buttonAction:nil];
        }else if (error.code == 402) {
            weakSelf.scrollView.backgroundColor = kWhiteColor;
                               [weakSelf showEmptyViewWithImage:[UIImage imageNamed:@"zhuangtai_kong"] text:@"个人订单" detailText:@"该订单不是您的个人订单" buttonTitle:@"点击退出" buttonAction:@selector(exitOrderDetail:)];
        }else {
            [weakSelf showErrorRetryType:OrderRetryTypeError noNet:NO];
        }
    }];
}
#pragma mark -展示错误页
- (void)showErrorRetryType:(OrderRetryType)type noNet:(BOOL)noNet {
    [CNLiveErrorOrNoNetView showErrorByType:type view:self.view hidenRetry:NO handle:^{
//        [self requestData:self.orderId];
    }];
}

#pragma mark -targetAction
- (void)exitOrderDetail:(UIButton *)btn {
    [self.navigationController popToRootViewControllerAnimated:NO];
}
#pragma mark - Timer
- (void)initTimer:(NSInteger)duration {
    __weak typeof(self) weakSelf = self;
    [self.statusView updateCutdown:duration];
    _cutdownTimer = [[CNLiveCutDown alloc] initWithDuration:duration interval:60 unitEvent:^(NSInteger seconds) {
        
        [weakSelf.statusView updateCutdown:seconds];
        
    } zeroEvent:^{
        
        //剩余0s, 确认收货，并刷新页面
        [CNLiveOrderEventHandle confirmRecv:weakSelf.list itemId:weakSelf.itemId superView:weakSelf.view complete:^(BOOL ret) {
            if (ret) {
                [weakSelf requestData:weakSelf.orderId];
            }
        }];
        
    }];
    
}
- (void)rightNavItemAction:(UIButton *)sender {
     [self.popFunItemView showPopupViewInPosition:sender];
}
/**
 *  （（0-待确认，1-允许修改,2-取消订单，3-待支付，4-取消确认, 5-待发货，6-待收货,7-已收货,8-申请退款,9-确认退款,10-拒绝退款,11-退款失败,12-退款成功）
 */
- (void)configFuncItems:(CNLiveOrderList *)list {
    
    CNLiveOrderListOrderItem *orderItem = list.orderItem;
    
    if (orderItem.status == 0) {
        if ([NSString isEmpty:list.contactMsg.contactPhone]) {
            [self funcItemType:6];
        } else {
            [self funcItemType:4];
        }
    }
    
    if (orderItem.status == 1) {    //待修改
        //  [self funcItemType:7];
    }
    
    if (orderItem.status == 2) {    //订单已取消
        _funcView.hidden = YES;
        return;
    }
    
    if (orderItem.status == 3) {    //待支付
        [self funcItemType:1];
    }
    
    if (orderItem.status == 4) {    //取消确认
        [self funcItemType:5];
    }
    
    if (orderItem.status == 5) {    //待发货
        [self funcItemType:8];
    }
    
    if ( orderItem.status == 6) {    //待收货
        
        //待收货状态显示收货倒计时
        [self initTimer:orderItem.countdown];
        
        [self funcItemType:2];
    }
    
    if (orderItem.status == 7) {    //已收货，若已评价显示交易成功，未评价显示待评价
        if (orderItem.commentable == true) {
            [self funcItemType:3];
        } else {
            [self funcItemType:0];
        }
        
    }
    
    if (orderItem.status == 8 || orderItem.status == 9 || orderItem.status == 11) {   //确认退款和申请退款为退款中状态
        [self funcItemType:4];
    }
    
    if (orderItem.status == 10) {   //拒绝退款，可再次申请
        [self funcItemType:2];
    }
    
    if (orderItem.status == 12) {   //退款成功
        [self funcItemType:4];
    }
}
//根据订单状态显示功能安按钮
- (void)funcItemType:(NSInteger)type {
    
    switch (type) {
        case 0: {   //交易成功
            
            CNLiveMineOrderButtonItem *btnItem1 = [CNLiveMineOrderButtonItem title:@"删除订单" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeDelete];
            _funcView.funcItems = @[btnItem1];
            
        }
            break;
            
        case 1: {   //代付款
            
            CNLiveMineOrderButtonItem *btnItem2 = [CNLiveMineOrderButtonItem title:@"取消订单" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeCancel];
            
            CNLiveMineOrderButtonItem *btnItem3 = [CNLiveMineOrderButtonItem title:@"付款" type:CNLiveMineOrderButtonTypeRed tag:CNLiveMineOrderButtonItemTypePay];
            
            _funcView.funcItems = @[btnItem3, btnItem2];
            
        }
            break;
            
        case 2: {   //待收货
            
            if (self.list.orderItem.refundable == true) {
                CNLiveMineOrderButtonItem *btnItem1 = [CNLiveMineOrderButtonItem title:@"申请退款" type:CNLiveMineOrderButtonTypeRed tag:CNLiveMineOrderButtonItemTypeRefund];
                
                CNLiveMineOrderButtonItem *btnItem2 = [CNLiveMineOrderButtonItem title:@"我要催单" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeReminder];
                
                CNLiveMineOrderButtonItem *btnItem3 = [CNLiveMineOrderButtonItem title:@"确认收货" type:CNLiveMineOrderButtonTypeRed tag:CNLiveMineOrderButtonItemTypeConfirmReceipt];
                
                _funcView.funcItems = @[btnItem3, btnItem1, btnItem2];
                
            } else {
                
                CNLiveMineOrderButtonItem *btnItem2 = [CNLiveMineOrderButtonItem title:@"我要催单" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeReminder];
                
                CNLiveMineOrderButtonItem *btnItem3 = [CNLiveMineOrderButtonItem title:@"确认收货" type:CNLiveMineOrderButtonTypeRed tag:CNLiveMineOrderButtonItemTypeConfirmReceipt];
                
                _funcView.funcItems = @[btnItem3, btnItem2];
            }
            
            
        }
            break;
            
        case 3: {   //待评价
            
            CNLiveMineOrderButtonItem *btnItem2 = [CNLiveMineOrderButtonItem title:@"评价" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeEvaluate];
            CNLiveMineOrderButtonItem *btnItem1 = [CNLiveMineOrderButtonItem title:@"删除订单" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeDelete];
            _funcView.funcItems = @[btnItem2, btnItem1];
            
        }
            break;
            
        case 4: {   //取消订单
            CNLiveMineOrderButtonItem *btnItem2 = [CNLiveMineOrderButtonItem title:@"取消订单" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeCancel];
            _funcView.funcItems = @[btnItem2];
        }
            break;
            
        case 5: {   //交易关闭
            
            CNLiveMineOrderButtonItem *btnItem1 = [CNLiveMineOrderButtonItem title:@"删除订单" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeDelete];
            
            _funcView.funcItems = @[btnItem1];
            
        }
            break;
            
        case 6: {   //提交订单
            
            CNLiveMineOrderButtonItem *btnItem1 = [CNLiveMineOrderButtonItem title:@"取消订单" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeCancel];
            
            CNLiveMineOrderButtonItem *btnItem2 = [CNLiveMineOrderButtonItem title:@"信息有误" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeError];
            
            CNLiveMineOrderButtonItem *btnItem3 = [CNLiveMineOrderButtonItem title:@"提交订单" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeConfirm];
            
            _funcView.funcItems = @[btnItem1, btnItem2, btnItem3];
            
        }
            break;
            
        case 7: {   //待修改显示取消和确认
            
            CNLiveMineOrderButtonItem *btnItem1 = [CNLiveMineOrderButtonItem title:@"取消订单" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeCancel];
            
            CNLiveMineOrderButtonItem *btnItem2 = [CNLiveMineOrderButtonItem title:@"提交订单" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeConfirm];
            
            _funcView.funcItems = @[btnItem1, btnItem2];
            
        }
            break;
            
        case 8: {   //待发货
            
            CNLiveMineOrderButtonItem *btnItem = [CNLiveMineOrderButtonItem title:@"我要催单" type:CNLiveMineOrderButtonTypeGray tag:CNLiveMineOrderButtonItemTypeReminder];
            CNLiveMineOrderButtonItem *btnItem1 = [CNLiveMineOrderButtonItem title:@"申请退款" type:CNLiveMineOrderButtonTypeRed tag:CNLiveMineOrderButtonItemTypeRefund];
            
            _funcView.funcItems = @[btnItem1, btnItem];
            
        }
            break;
            
        default:
            break;
    }
    
}
- (void)bottomFuncEvent {
    weakself
    self.funcView.funcBlock = ^(CNLiveMineOrderButtonItemType tag) {
        
        switch (tag) {
            case CNLiveMineOrderButtonItemTypeCancel: {     //取消订单
                [CNLiveOrderEventHandle cancelOrder:weakSelf.list superView:weakSelf.view complete:^(BOOL ret) {
                    if (ret) {
                        [weakSelf.navigationController popViewControllerAnimated:YES];
                    }
                }];
            }
                break;
                
            case CNLiveMineOrderButtonItemTypeError: {     //订单有误
                [CNLiveOrderEventHandle orderError:weakSelf.list superView:weakSelf.view complete:^(BOOL ret) {
                    if (ret) {
                        [weakSelf.navigationController popViewControllerAnimated:YES];

                    }
                }];
            }
                break;
                
            case CNLiveMineOrderButtonItemTypeConfirm: {     //提交订单
                
                if (!weakSelf.addressView.addressModel) {
                    [QMUITips showError:@"亲，您还未添加收货人信息" inView:weakSelf.view hideAfterDelay:1.5];
                    return ;
                }
                
                [CNLiveOrderEventHandle submitOrder:weakSelf.list address:weakSelf.addressView. addressModel superView:weakSelf.view complete:^(BOOL ret) {
                    if (ret) {
                        if (ret) {
                            [weakSelf.navigationController popViewControllerAnimated:YES];

                        }
                    }
                }];
                
            }
                break;
                
            case CNLiveMineOrderButtonItemTypeEvaluate: {   //评价订单
                CNLiveEvaluateController *vc = [[CNLiveEvaluateController alloc]init];
                [CNLiveOrderEventHandle evaluateOrder:weakSelf.list jumpBlock:^(CNLiveOrderList * _Nonnull orderList) {
                    vc.list = orderList;
                    [weakSelf.navigationController pushViewController:vc animated:YES];
                }];
                
            }
                break;
                
            case CNLiveMineOrderButtonItemTypeDelete: {     //删除订单
                [CNLiveOrderEventHandle deleteOrder:weakSelf.list itemId:weakSelf.itemId superView:weakSelf.view complete:^(BOOL ret) {
                    if (ret) {
                        [weakSelf.navigationController popViewControllerAnimated:YES];
                    }
                }];
                
            }
                break;
                
            case CNLiveMineOrderButtonItemTypeContactDaRen: {   //联系达人
                [CNLiveOrderEventHandle contactUser:weakSelf.list pop:weakSelf.fromChat jumpBlock:^(BOOL isPop) {
#pragma mark - TOTO联系达人
                }];
            }
                break;
                
            case CNLiveMineOrderButtonItemTypePay: {    //去付款
//                [CNOrderEventHandle pay:weakSelf.list payBlock:nil];
                [CNLiveOrderEventHandle pay:weakSelf.list payBlock:^(int code) {
#pragma mark - 去付款
                }];
            }
                break;
                
            case CNLiveMineOrderButtonItemTypeReminder: { //催单
                [CNLiveOrderEventHandle reminderOrder:weakSelf.list  superView:weakSelf.view complete:^(NSString *msg) {
                    [[HUDHelper sharedInstance] tipMessage:msg];
                }];
                
            }
                break;
                
            case CNLiveMineOrderButtonItemTypeRefund: {     //申请退款
                CNLiveApplyRefundController *applyVc = [[CNLiveApplyRefundController alloc]init]
                ;
                [CNLiveOrderEventHandle applyForRefund:weakSelf.list jumpBlock:^(CNLiveOrderList * _Nonnull orderList) {
                    applyVc.list = orderList;
                    [weakSelf.navigationController pushViewController:applyVc animated:YES];
                }];
                
            }
                break;
                
            case CNLiveMineOrderButtonItemTypeRefundDetail: {   //退款详情
                [CNLiveOrderEventHandle refundDetail:weakSelf.list jumpBlock:^(NSString * _Nonnull orderId) {
                    
                }];
                
            }
                break;
                
            case CNLiveMineOrderButtonItemTypeConfirmReceipt: { //确认收货
                [CNLiveOrderEventHandle confirmRecv:weakSelf.list itemId:weakSelf.itemId superView:weakSelf.view complete:^(BOOL ret) {
                    if (ret) {
                        [weakSelf requestData:weakSelf.orderId];
                    }
                }];
                
            }
                break;
                
            case CNLiveMineOrderButtonItemTypeConfirmLogistics: { //查看物流
                
            }
                break;
                
            default:
                break;
        }
        
    };
}
#pragma mark - CNAddPopFuncViewDelegate
- (void)popFuncView:(CNLiveAddPopFuncView *)popView indexPath:(NSInteger)row {
    NSString *orderId = self.list.orderItem.orderId;
    if (CNLiveStringIsEmpty(orderId)) {
        [QMUITips showError:@"提示" detailText:@"参数不全,生成二维码失败" inView:self.view hideAfterDelay:1.5];
        return;
    }
    id <CNLiveQrCodeServiceProtocol> service = [[BeeHive shareInstance]createService:@protocol(CNLiveQrCodeServiceProtocol)];
    [service pushToGenerateQrCodeController:orderId];
}
#pragma mark - CNAddressViewDelegate
- (void)selectedAddressComplete {
    [self.scrollView layoutSubviews];
    self.scrollView.contentSize = CGSizeMake(KScreenWidth, self.funcView.bottom);
}

#pragma mark -通知
- (void)evaluateSuccess {
    [self requestData:self.orderId];
}
- (void)applyRefundSuccess {
    [self requestData:self.orderId];
}
- (void)deleteDefaultAddress {
    _addressView.addressModel = nil;
    _addressView.allowEdit = YES;
}
#pragma mark -
#pragma mark - Getter
- (UIScrollView *)scrollView
{
    if (!_scrollView) {
        _scrollView = [[UIScrollView alloc] initWithFrame:CGRectMake(0, kNavigationBarHeight, kScreenWidth, KScreenHeight-kNavigationBarHeight)];
        _scrollView.contentSize = CGSizeMake(kScreenWidth, 1000);
        _scrollView.backgroundColor = kWeChatBgColor;
    }
    return _scrollView;
}

- (CNLiveOrderDetailStatusView *)statusView
{
    if (!_statusView) {
        _statusView = [[CNLiveOrderDetailStatusView alloc] init];
    }
    return _statusView;
}
- (CNLiveAddPopFuncView *)popFunItemView
{
    if (!_popFunItemView) {
        _popFunItemView = [[CNLiveAddPopFuncView alloc] initWithFrame:[UIScreen mainScreen].bounds withIconArray:@[@"dd_createOrderQR"] withTitleArray:@[@"生成二维码"]];
        _popFunItemView.delegate = self;
    }
    return _popFunItemView;
}
- (CNLiveRefundFailView *)failView
{
    if (!_failView) {
        _failView = [[CNLiveRefundFailView alloc] init];
    }
    return _failView;
}

- (CNLiveAddressView *)addressView
{
    if (!_addressView) {
        _addressView = [[CNLiveAddressView alloc] init];
        _addressView.delegate = self;
    }
    return _addressView;
}

- (CNLiveContactDarenView *)contactDarenView
{
    if (!_contactDarenView) {
        _contactDarenView = [[CNLiveContactDarenView alloc] init];
    }
    return _contactDarenView;
}

- (CNLiveIconView *)iconView
{
    if (!_iconView) {
        _iconView = [[CNLiveIconView alloc] init];
        _iconView.smallIcon = NO;
    }
    return _iconView;
}

- (CNLiveOrderDetailContentView *)kindView
{
    if (!_kindView) {
        _kindView = [[CNLiveOrderDetailContentView alloc] init];
    }
    return _kindView;
}

- (CNLiveServiceTypeView *)serviceView
{
    if (!_serviceView) {
        _serviceView = [[CNLiveServiceTypeView alloc] init];
    }
    return _serviceView;
}

- (CNLiveOrderNormalView *)freightView
{
    if (!_freightView) {
        _freightView = [[CNLiveOrderNormalView alloc] init];
    }
    return _freightView;
}

- (CNLiveOrderNormalView *)feeView
{
    if (!_feeView) {
        _feeView = [[CNLiveOrderNormalView alloc] init];
    }
    return _feeView;
}

- (CNLiveOrderNormalView *)goodsInfoView
{
    if (!_goodsInfoView) {
        _goodsInfoView = [[CNLiveOrderNormalView alloc] init];
        [_goodsInfoView setTitle:@"商品信息" subTitle:@""];
    }
    return _goodsInfoView;
}

- (CNLiveActuallyPaidView *)totalView
{
    if (!_totalView) {
        _totalView = [[CNLiveActuallyPaidView alloc] init];
    }
    return _totalView;
}

- (CNLiveOrderNormalView *)refunEnableView
{
    if (!_refunEnableView) {
        _refunEnableView = [[CNLiveOrderNormalView alloc] init];
    }
    return _refunEnableView;
}

- (CNLiveOrderNormalView *)deliveryView
{
    if (!_deliveryView) {
        _deliveryView = [[CNLiveOrderNormalView alloc] init];
    }
    return _deliveryView;
}

- (CNLiveFuncView *)funcView
{
    if (!_funcView) {
        _funcView = [[CNLiveFuncView alloc] init];
    }
    return _funcView;
}

- (CNLiveRefundProcessView *)progressView
{
    if (!_progressView) {
        _progressView = [[CNLiveRefundProcessView alloc] init];
    }
    return _progressView;
}

- (CNLiveRefundReasonAndNoteView *)noteView
{
    if (!_noteView) {
        _noteView = [[CNLiveRefundReasonAndNoteView alloc] init];
    }
    return _noteView;
}

- (CNLiveRefundVoucherView *)voucherView
{
    if (!_voucherView) {
        _voucherView = [[CNLiveRefundVoucherView alloc] init];
        _voucherView.delegate = self;
    }
    return _voucherView;
}

- (CNLiveOrderTimeView *)timeView
{
    if (!_timeView) {
        _timeView = [[CNLiveOrderTimeView alloc] init];
    }
    return _timeView;
}

- (UIView *)line1
{
    if (!_line1) {
        _line1 = [[UIView alloc] init];
        _line1.backgroundColor = KCommonLineColor;
    }
    return _line1;
}

- (UIView *)line2
{
    if (!_line2) {
        _line2 = [[UIView alloc] init];
        _line2.backgroundColor = KCommonLineColor;
        _line2.hidden = YES;
        
    }
    return _line2;
}

- (UIView *)line3
{
    if (!_line3) {
        _line3 = [[UIView alloc] init];
        _line3.backgroundColor = KCommonLineColor;
    }
    return _line3;
}

- (UIView *)line4
{
    if (!_line4) {
        _line4 = [[UIView alloc] init];
        _line4.backgroundColor = KCommonLineColor;
    }
    return _line4;
}

- (UIView *)line5
{
    if (!_line5) {
        _line5 = [[UIView alloc] init];
        _line5.backgroundColor = KCommonLineColor;
    }
    return _line5;
}

- (UIView *)line6
{
    if (!_line6) {
        _line6 = [[UIView alloc] init];
        _line6.backgroundColor = KCommonLineColor;
    }
    return _line6;
}

- (UIView *)line7
{
    if (!_line7) {
        _line7 = [[UIView alloc] init];
        _line7.backgroundColor = KCommonLineColor;
    }
    return _line7;
}
- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
}


@end
