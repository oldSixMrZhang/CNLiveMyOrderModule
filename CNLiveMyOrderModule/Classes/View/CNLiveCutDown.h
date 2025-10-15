//
//  CNLiveCutDown.h
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/20.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface CNLiveCutDown : NSObject
- (instancetype)initWithDuration:(NSInteger)duration interval:(NSInteger)interval unitEvent:(void(^)(NSInteger seconds))unit zeroEvent:(void(^)(void))zero;

- (void)destroyTimer;
@end

NS_ASSUME_NONNULL_END
