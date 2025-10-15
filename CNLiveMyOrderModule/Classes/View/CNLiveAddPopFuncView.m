//
//  CNLiveAddPopFuncView.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/20.
//

#import "CNLiveAddPopFuncView.h"
#import "CNLivePopupCell.h"
#import "CNLiveBaseKit.h"
#import "CNLiveCommonCategory.h"
#import "QMUIKit.h"
static CGFloat devicePadding = 20.0f;
static CGFloat popupViewWidth = 120.0f;
static CGFloat popupViewpadding = 8.0f;
static CGFloat Trianglewidth = 5;
static CGFloat rowHeight = 45.0f;

@interface CNLiveAddPopFuncView ()<UITableViewDelegate,UITableViewDataSource,UIGestureRecognizerDelegate>
{
    NSMutableArray *_listArr;
}
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UIImageView *Triangle;
@property (nonatomic, strong) UIView *bgView;
@end

@implementation CNLiveAddPopFuncView

- (void)dealloc {
    NSLog(@"CNAddPopFuncView 走了dealloc了吗");
}
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self addItems];
        [self addSubview:self.bgView];
        [self.bgView addSubview:self.Triangle];
        [self.bgView addSubview:self.tableView];
       
    }
    return self;
}

- (void)addItems {
    
    CNLiveAddPopFuncItem *groupChat = [CNLiveAddPopFuncItem popItemWithIcon:@"homepage_groupchat" title:@"发起群聊"];
    CNLiveAddPopFuncItem *addNewFriend = [CNLiveAddPopFuncItem popItemWithIcon:@"homepage_addfriends" title:@"添加好友"];
    CNLiveAddPopFuncItem *scan = [CNLiveAddPopFuncItem popItemWithIcon:@"homepage_RichScan_35x35" title:@"扫一扫"];
    CNLiveAddPopFuncItem *arScan = [CNLiveAddPopFuncItem popItemWithIcon:@"homepage_arScreen" title:@"AR见识"];
    CNLiveAddPopFuncItem *hzScan = [CNLiveAddPopFuncItem popItemWithIcon:@"homepage_farming" title:@"农业智能"];
    
    _listArr = [NSMutableArray arrayWithObjects:groupChat, addNewFriend,scan,arScan,hzScan, nil];
}

- (instancetype)initWithFrame:(CGRect)frame withIconArray:(NSArray *)arrayIcons withTitleArray:(NSArray *)arrayTitles
{
    self = [super initWithFrame:frame];
    if (self) {
        [self addItems:arrayIcons andTiles:arrayTitles];
        [self addSubview:self.bgView];
        [self.bgView addSubview:self.Triangle];
        [self.bgView addSubview:self.tableView];
    }
    return self;
}
- (void)addItems:(NSArray *)arrayIcons andTiles:(NSArray *)arrayTiles
{
    _listArr = [[NSMutableArray alloc] init];
    for (int i = 0; i < arrayIcons.count; i ++) {
        CNLiveAddPopFuncItem *itme = [CNLiveAddPopFuncItem popItemWithIcon:arrayIcons[i] title:arrayTiles[i]];
        [_listArr addObject:itme];
    }
}
- (UIImage *)drawTriangle {
    
    UIGraphicsBeginImageContextWithOptions( CGSizeMake(2 * Trianglewidth, 2 * Trianglewidth), NO, 0);
    
    CGContextRef context = UIGraphicsGetCurrentContext();
    
    //绘制三角形
    CGContextMoveToPoint(context, Trianglewidth, 3);
    CGContextAddLineToPoint(context, 2 * Trianglewidth, 2 * Trianglewidth);
    CGContextAddLineToPoint(context, 0, 2 * Trianglewidth);
    //关闭路径，闭环，（连接起点和最后一个点）
    CGContextSetLineWidth(context, 2);
    CGContextClosePath(context);
    [RGB(73, 72, 75) setFill];
    
    CGContextFillPath(context);
    
    //获取生成的图片
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    return image;
}

- (void)showPopupViewInPosition:(UIButton *)button {
    
    UIWindow *window = [UIApplication sharedApplication].keyWindow;
    CGRect rect = [button convertRect:button.bounds toView:window];
    
    //按钮右偏
    CGFloat offsetX = 0;
    if (button.frame.size.width/2 + rect.origin.x  > [UIScreen mainScreen].bounds.size.width/2) {
        offsetX = -10;
    }else if (button.frame.size.width/2 + rect.origin.x  < [UIScreen mainScreen].bounds.size.width/2)
    {
        offsetX = 10;
    }else{
        offsetX = 0;
    }
    
    self.Triangle.frame = CGRectMake(rect.origin.x + (button.frame.size.width/2) + offsetX + 2, rect.origin.y + button.frame.size.height, (Trianglewidth + 2) * 2, (Trianglewidth + 2) * 2);
    
    self.tableView.frame = CGRectMake([UIScreen mainScreen].bounds.size.width-popupViewWidth+offsetX, CGRectGetMaxY(self.Triangle.frame), popupViewWidth, rowHeight * _listArr.count);

    [window addSubview:self];
}

- (void)clickBgViewToHide {
    [self removeFromSuperview];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    
    if ([NSStringFromClass([touch.view class]) isEqualToString:@"UITableViewCellContentView"]) {
        return NO;
    }
    return YES;
    
}


#pragma mark -
#pragma mark - tableView
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return _listArr.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    CNLivePopupCell *cell = [CNLivePopupCell cellWithTableView:tableView];
    cell.item = _listArr[indexPath.row];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self.tableView qmui_clearsSelection];
    [self clickBgViewToHide];
    if (self.delegate && [self.delegate respondsToSelector:@selector(popFuncView:indexPath:) ]) {
        [self.delegate popFuncView:self indexPath:indexPath.row];
    }
}

#pragma mark -
#pragma mark - getter
- (UITableView *)tableView
{
    if (!_tableView) {
        _tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 0, popupViewWidth, self.frame.size.height) style:UITableViewStylePlain];
        _tableView.separatorStyle = UITableViewCellSelectionStyleNone;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 0, 1)];
        _tableView.layer.cornerRadius = 5;
        _tableView.layer.masksToBounds = YES;
        _tableView.scrollEnabled = NO;
        _tableView.dataSource = self;
        _tableView.delegate = self;
        _tableView.rowHeight = rowHeight;
        _tableView.backgroundColor = RGB(48, 48, 48);
        _tableView.clipsToBounds = YES;
        _tableView.layer.cornerRadius = 4;
    }
    return _tableView;
}

- (UIImageView *)Triangle
{
    if (!_Triangle) {
        _Triangle = [[UIImageView alloc] initWithFrame:CGRectZero];
        _Triangle.image = [self drawTriangle];
    }
    return _Triangle;
}

- (UIView *)bgView
{
    if (!_bgView) {
        _bgView = [[UIView alloc] initWithFrame:[UIScreen mainScreen].bounds];
        _bgView.backgroundColor = [UIColor clearColor];
        
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(clickBgViewToHide)];
        tap.delegate = self;
        [_bgView addGestureRecognizer:tap];
    }
    return _bgView;
}
@end
@implementation CNLiveAddPopFuncItem

+ (instancetype)popItemWithIcon:(NSString *)icon title:(NSString *)title {
    CNLiveAddPopFuncItem *item = [[CNLiveAddPopFuncItem alloc] init];
    item.icon = icon ? icon : @"icon_tabbar_lab_selected";
    item.title = [NSString isEmpty:title] ? @"title" : title;
    return item;
}


@end
