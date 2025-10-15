//
//  CNLiveAdminAddressModel.m
//  CNLiveMyOrder
//
//  Created by 殷巧娟 on 2019/6/14.
//

#import "CNLiveAdminAddressModel.h"
#import "CNLiveBaseKit.h"
@interface CNLiveAdminAddressModel ()
@property (nonatomic, assign) CGFloat height;
@end

@implementation CNLiveAdminAddressModel
- (CGFloat)rowHeight {
    
    if (_height) {
        return _height;
    } else {
        return [self calculateHeight];
    }
    
    return 0;
}
    
- (CGFloat)calculateHeight {
    
    if (self.fromChat) {
        CGSize size = CGSizeZero;
        if (self.localDefault) {
            size = [[NSString stringWithFormat:@"收货地址: %@", _address] textSizeIn:CGSizeMake(KScreenWidth-100, HUGE_VAL) font:[UIFont systemFontOfSize:13.0f]];
        } else {
            size = [[NSString stringWithFormat:@"收货地址: %@", _address] textSizeIn:CGSizeMake(KScreenWidth-70, HUGE_VAL) font:[UIFont systemFontOfSize:13.0f]];
        }
        
        _height = size.height+42+16;
        return size.height+42+16;    //42:地址上边距 16:地址下边距
        
    } else {
        /*
         上白 20
         收货人 size1
         收货人下地址上 16
         地址 size
         地址下白线上 19
         线 0.5
         线下button上 18
         button 29
         button下 18
         
         */
        CGSize size = [[NSString stringWithFormat:@"收货地址: %@", _address] textSizeIn:CGSizeMake(KScreenWidth-40, HUGE_VAL) font:UIFontCNMake(15)];
        CGSize size1 = [@"收货人" textSizeIn:CGSizeMake(KScreenWidth-40, HUGE_VAL) font:UIFontCNMake(15)];//收货人的字体高度
        
        _height = 20+size1.height+16+size.height+19+0.5+18+29*RATIO+22;
        return _height;    //20:收货人高度 40:底部button高度
        
    }
    
}

@end
