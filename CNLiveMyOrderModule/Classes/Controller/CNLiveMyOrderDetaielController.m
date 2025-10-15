//
//  CNLiveMyOrderDetaielController.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/12/18.
//

#import "CNLiveMyOrderDetaielController.h"
#import "CNLiveRefundBasicCell.h"
#import "CNLiveOrderList.h"
#import "CNLiveBaseKit.h"
#import "UIColor+CNLiveExtension.h"
#import "Masonry.h"
@interface CNLiveMyOrderDetaielController ()<UITableViewDelegate,UITableViewDataSource>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) CNLiveOrderList *orderList;
@end

@implementation CNLiveMyOrderDetaielController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.view addSubview:self.tableView];
    self.title = @"订单详情";
    [_tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(self.view);
        make.top.mas_equalTo(kNavigationBarHeight);
        make.height.mas_equalTo(KScreenHeight - kNavigationBarHeight);
    }];
}
#pragma mark -tableViewDelegate
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 7;
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) {
        return 4;
    }else if (section == 1) {
        return 3;
    }else if (section == 2){
        return 1;
    }else if (section == 3){
        return 7;
    }else if (section == 4) {
        return 1;
    }else if (section == 5) {
        return 1;
    }else if (section == 6){
        return 4;
    }
    return 0.01;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    NSArray *tradIngArr = @[@"交易状态:",@"订单编号:",@"收获时间:",@"实付金额:"];
    NSArray *infoFormationArr = @[@"收货人:",@"联系电话:",@"收获地址:"];
    NSArray *basicArr = @[@"",@"商品信息",@"",@"服务内容",@"服务费",@"运费",@"配送方式"];
    NSArray *timeArray = @[@"创建时间:",@"确认时间:",@"支付时间:",@"发货时间:"];
    static NSString *tradingIdentifier = @"CNliveOrdeTradingCell";
//    static NSString *infoIdentifier = @"CNliveOrdeInformationCell";
    static NSString *connectIdentifier = @"CNLiveOrderContactCell";
    static NSString *personIdentifier = @"CNLiveOrderPersonCell";
    static NSString *basicIdentifier = @"CNLiveRefundBasicCell";
    static NSString *basicPriceIdentifier = @"CNLiveRefundBasicPriceCell";
    static NSString *refundIdentifier = @"CNLiveCanOrNoRefundCell";
    static NSString *goodsPriceIdentifier = @"CNLiveRefundGoodsPriceCell";
    static NSString *timeIdentifier = @"CNLiveOrderTimeCell";
    if (indexPath.section == 0 || indexPath.section == 1) {
        CNliveOrdeInformationCell *tradingCell = [tableView dequeueReusableCellWithIdentifier:tradingIdentifier];
        if (!tradingCell) {
            tradingCell = [[CNliveOrdeInformationCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:tradingIdentifier indexPath:indexPath];
        }
        if (indexPath.section == 0) {
            tradingCell.title = tradIngArr[indexPath.row];
        }else if (indexPath.section == 1){
            tradingCell.title = infoFormationArr[indexPath.row];
        }
        tradingCell.orderList = self.orderList;
        return tradingCell;
    }else if (indexPath.section == 2){
        CNLiveOrderContactCell *connectCell = [tableView dequeueReusableCellWithIdentifier:connectIdentifier];
        if (!connectCell) {
            connectCell = [[CNLiveOrderContactCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:connectIdentifier];
        }
        connectCell.orderList = self.orderList;
        return connectCell;
    }else if (indexPath.section == 3){
        if (indexPath.row == 0) {
            CNLiveOrderPersonCell *personCell = [tableView dequeueReusableCellWithIdentifier:personIdentifier];
            if (!personCell) {
                personCell = [[CNLiveOrderPersonCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:personIdentifier];
            }
            personCell.orderList = self.orderList;
            return personCell;
        }else {
            if (indexPath.row == 2) {
                CNLiveRefundBasicPriceCell *basicPriceCell = [tableView dequeueReusableCellWithIdentifier:basicPriceIdentifier];
                if (!basicPriceCell) {
                    basicPriceCell = [[CNLiveRefundBasicPriceCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:basicPriceIdentifier];
                }
                basicPriceCell.list = self.orderList;
                return basicPriceCell;
            }else {
                CNLiveRefundBasicCell *basicCell = [tableView dequeueReusableCellWithIdentifier:basicIdentifier];
                if (!basicCell) {
                    basicCell = [[CNLiveRefundBasicCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:basicIdentifier indexPath:indexPath];
                }
                basicCell.text = basicArr[indexPath.row];
                basicCell.list = self.orderList;
                return basicCell;
            }
        }
    }else if (indexPath.section == 4){
        CNLiveCanOrNoRefundCell *refundCell = [tableView dequeueReusableCellWithIdentifier:refundIdentifier];
        if (!refundCell) {
            refundCell = [[CNLiveCanOrNoRefundCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:refundIdentifier];
        }
        refundCell.list = self.orderList;
        return refundCell;
    }else if (indexPath.section == 5) {
        CNLiveRefundGoodsPriceCell *goodsPriceCell = [tableView dequeueReusableCellWithIdentifier:goodsPriceIdentifier];
        if (!goodsPriceCell) {
            goodsPriceCell = [[CNLiveRefundGoodsPriceCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:goodsPriceIdentifier];
        }
        goodsPriceCell.list = self.orderList;
        return goodsPriceCell;
    }else if (indexPath.section == 6){
        CNLiveOrderTimeCell *timeCell = [tableView dequeueReusableCellWithIdentifier:timeIdentifier];
        if (!timeCell) {
            timeCell = [[CNLiveOrderTimeCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:timeIdentifier];
        }
        timeCell.title = timeArray[indexPath.row];
        timeCell.orderList = self.orderList;
        return timeCell;
    }
    return nil;
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 0) {
        return 40;
    }else if (indexPath.section == 1) {
        return 40;
    }else if (indexPath.section == 2) {
        return 60;
    }else if (indexPath.section == 3) {
        if (indexPath.row == 0) {
            return 80;
        }else if (indexPath.row == 2){
            return 85;
        }else {
            return 45;
        }
    }else if (indexPath.section == 4){
        return 50;
    }else if (indexPath.section == 5){
        return 125;
    }else if (indexPath.section == 6){
        return 25;
    }
    return 0.01;
}
- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0,KScreenWidth , 10)];
    view.backgroundColor = CNLiveColorWithHexString(@"F5F5F8");
    return view;
}
- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    if (section ==0 || section == 1) {
        return 0.01;
    }else {
        return 10;
    }
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
}
#pragma mark - Lazy
- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc]initWithFrame:CGRectMake(0, kNavigationBarHeight, KScreenWidth, KScreenHeight - kNavigationBarHeight) style:UITableViewStylePlain];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.estimatedRowHeight = 50;
        _tableView.backgroundColor = CNLiveColorWithHexString(@"F5F5F8");
    }
    return _tableView;
}
@end
