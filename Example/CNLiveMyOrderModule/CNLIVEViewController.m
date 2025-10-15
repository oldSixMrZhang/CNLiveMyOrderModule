//
//  CNLIVEViewController.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 11/14/2019.
//  Copyright (c) 2019 殷巧娟. All rights reserved.
//

#import "CNLIVEViewController.h"
#import "CNLiveMyOrderController.h"
#import "CNLiveOrderServiceProtocol.h"
#import "CNLiveRefundController.h"
@interface CNLIVEViewController ()
@end

@implementation CNLIVEViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    NSArray *array = @[@"订单",@"待付款",@"待收货",@"待评价",@"售后退款"];
    for (int i = 0; i <5; i++) {
        UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
        button.frame = CGRectMake((10+70)*i, 100, 70, 40);
        button.tag = 100 + i;
        button.titleLabel.font = [UIFont systemFontOfSize:15.0f];
        [button setTitle:array[i] forState:UIControlStateNormal];
        button.backgroundColor = [UIColor cyanColor];
        [button addTarget:self action:@selector(buttonClicked:) forControlEvents:UIControlEventTouchUpInside];
        [self.view addSubview:button];
    }
    NSArray *bottomArray = @[@"收获地址",@"我的礼盒"];
    for (int i = 0; i < 2; i++) {
        UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
        button.frame = CGRectMake((20+90) *i, 180, 90, 40);
        button.tag = 200 + i;
        button.titleLabel.font = [UIFont systemFontOfSize:15.0f];
        [button setTitle:bottomArray[i] forState:UIControlStateNormal];
        button.backgroundColor = [UIColor greenColor];
        [button addTarget:self action:@selector(buttonClicked:) forControlEvents:UIControlEventTouchUpInside];
        [self.view addSubview:button];
    }
}
- (void)buttonClicked:(UIButton *)button {
    if (button.tag >=200) {
        if (button.tag - 200 == 0) {
                   id<CNLiveOrderServiceProtocol>service = [[BeeHive shareInstance]createService:@protocol(CNLiveOrderServiceProtocol)];
                    [service pushToAddressViewController];
        }else if (button.tag - 200 == 1){
                    id<CNLiveOrderServiceProtocol>service = [[BeeHive shareInstance]createService:@protocol(CNLiveOrderServiceProtocol)];
                    [service pushToGiftBoxViewController];
        }
        
    }else {
    
    if ((button.tag - 100) == 4) {

        id<CNLiveOrderServiceProtocol> service = [[BeeHive shareInstance]createService:@protocol(CNLiveOrderServiceProtocol)];
        [service pushToRefundViewController:0];
        
    }else {
        id<CNLiveOrderServiceProtocol> service = [[BeeHive shareInstance]createService:@protocol(CNLiveOrderServiceProtocol)];
        [service pushToOrderViewController:button.tag - 100];
    }
    }
    
//    UIImage *iamage = [self getImageWithImageName:@"aaa" bundle:@"'MyOrderModule.bundle/MyOrderModule" targetClass:[self class]];
}
- (UIImage *)getImageWithImageName:(NSString *)imageName bundle:(NSString *)bundleName targetClass:(Class)targetClass{
    NSInteger scale = [[UIScreen mainScreen]scale];
    NSBundle *bundle = [NSBundle bundleForClass:targetClass];
    NSURL *url = [bundle URLForResource:bundleName withExtension:@"bundle"];
    NSBundle *targetBundle = [NSBundle bundleWithURL:url];
    NSString *imgName = [NSString stringWithFormat:@"%@@%zdx.png",imageName,scale];
    UIImage *image = [UIImage imageNamed:imgName inBundle:targetBundle compatibleWithTraitCollection:nil];
    return (image)? (image):(([UIImage imageNamed:imgName inBundle:[NSBundle mainBundle] compatibleWithTraitCollection:nil])?([UIImage imageNamed:imgName inBundle:[NSBundle mainBundle] compatibleWithTraitCollection:nil]):([UIImage new]));
}
- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

@end
