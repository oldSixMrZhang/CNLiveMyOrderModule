//
//  CNLivePopupCell.m
//  CNLiveMyOrderModule
//
//  Created by 殷巧娟 on 2019/11/20.
//

#import "CNLivePopupCell.h"
#import "CNLiveBaseKit.h"
#import "Masonry.h"
#import "CNLiveAddPopFuncView.h"
@interface CNLivePopupCell ()
@property (nonatomic, strong) UILabel *titleLab;
@property (nonatomic, strong) UIImageView *iconImg;
@end
@implementation CNLivePopupCell

+ (instancetype)cellWithTableView:(UITableView *)tableView {
    
    static NSString *indentify = @"CNLivePopupCell";
    
    CNLivePopupCell *cell = [tableView dequeueReusableCellWithIdentifier:indentify];
    if (!cell) {
        cell = [[CNLivePopupCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:indentify];
        cell.contentView.userInteractionEnabled = YES;
        
    }
    return cell;
    
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = RGB(73, 72, 75);
        [self.contentView addSubview:self.iconImg];
        [self.contentView addSubview:self.titleLab];
        [self p_addMasonry];
    }
    return self;
}

- (void)setItem:(CNLiveAddPopFuncItem *)item {
    _titleLab.text = item.title;
    _iconImg.image = [UIImage imageNamed:item.icon];
}

- (void)drawRect:(CGRect)rect {
    
    CGContextRef context = UIGraphicsGetCurrentContext();
    
    CGContextSetFillColorWithColor(context, [UIColor clearColor].CGColor);
    
    CGContextFillRect(context, rect);
    //下分割线
    CGContextSetStrokeColorWithColor(context, RGB(195, 195, 195).CGColor);
    CGContextStrokeRect(context, CGRectMake(14, rect.size.height, rect.size.width - 28, 1));
    
}


#pragma mark -
#pragma mark - Masonry
- (void)p_addMasonry {
    
    [self.iconImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.contentView).mas_offset(13);
        make.top.mas_equalTo(self.contentView).mas_offset((45-16)/2);
    }];
    
    [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.iconImg.mas_right).mas_offset(11);
        make.centerY.mas_equalTo(self.iconImg.centerY);
    }];
    
}

#pragma mark -
#pragma mark - getter
- (UIImageView *)iconImg
{
    if (!_iconImg) {
        _iconImg = [[UIImageView alloc] init];//WithFrame:CGRectMake(18, (43-16)/2, 16, 16)];
    }
    return _iconImg;
}

- (UILabel *)titleLab
{
    if (!_titleLab) {
        _titleLab = [[UILabel alloc] init];//WithFrame:CGRectMake(_iconImg.right+20, 0, self.bounds.size.width-80, self.bounds.size.height)];
        _titleLab.font = [UIFont systemFontOfSize:15];
        _titleLab.textColor = [UIColor whiteColor];
    }
    return _titleLab;
}


@end
