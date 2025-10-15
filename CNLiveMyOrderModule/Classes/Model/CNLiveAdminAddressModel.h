//
//  CNLiveAdminAddressModel.h
//  CNLiveMyOrder
//
//  Created by 殷巧娟 on 2019/6/14.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface CNLiveAdminAddressModel : NSObject
@property (nonatomic, strong) NSString *contactName;            //收货人
@property (nonatomic, strong) NSString *contactPhone;           //电话
@property (nonatomic, strong) NSString *address;                //地址
@property (nonatomic, strong) NSString *contactId;              //Id
@property (nonatomic, strong) NSString *defaultContact;         //默认地址
@property (nonatomic, assign) BOOL localDefault;                //本地默认地址
@property (nonatomic, assign) BOOL fromChat;
- (CGFloat)rowHeight;
@end

NS_ASSUME_NONNULL_END
