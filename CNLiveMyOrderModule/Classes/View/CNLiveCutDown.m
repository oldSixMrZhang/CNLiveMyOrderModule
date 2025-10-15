//
//  CNLiveCutDown.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/20.
//

#import "CNLiveCutDown.h"
typedef void(^UnitEvent)(NSInteger seconds);
typedef void(^ZeroEvent)(void);

@interface CNLiveCutDown () {
  NSTimer *_timer;
  NSInteger _duration;
  NSInteger _interval;
}
@property (nonatomic, copy) UnitEvent unitEvent;
@property (nonatomic, copy) ZeroEvent zeroEvent;
@end

@implementation CNLiveCutDown
- (instancetype)initWithDuration:(NSInteger)duration interval:(NSInteger)interval unitEvent:(void (^)(NSInteger))unit zeroEvent:(void (^)(void))zero
{
    self = [super init];
    if (self) {
        
        self.unitEvent = unit;
        self.zeroEvent = zero;
        _duration = duration;
        _interval = interval;
        
        _timer = [NSTimer scheduledTimerWithTimeInterval:1. target:self selector:@selector(cutdown) userInfo:nil repeats:YES];
        
    }
    return self;
}

- (void)cutdown {
    
    _duration--;
    
    if (_duration == 0) {
        
        if (self.zeroEvent) {
            self.zeroEvent();
        }
        
        if (_timer && [_timer isValid]) {
            [_timer invalidate];
            _timer = nil;
        }
        
        return;
    }
    
    NSInteger remainder = _duration % _interval;
    if (remainder == 0) {
        if (self.unitEvent) {
            self.unitEvent(_duration);
        }
    }
        
}

- (void)destroyTimer {
    
    if (_timer && [_timer isValid]) {
        [_timer invalidate];
        _timer = nil;
    }
    
}

@end
