#import <UIKit/UIKit.h>

#define API_BASE_URL    @"https://debbyapi.peterx.site"
#define VERIFY_ENDPOINT @"/api/verify-key"
#define PROJECT_ID      @"prj_644bf52d7162845bf433a24123ed5f6a317b"
#define BUY_KEY_URL     @"https://debbyapi.peterx.site"
#define SUPPORT_URL     @"https://debbyapi.peterx.site"
#define LOGO_BASE64     @""

@interface DebbyKeyVC : UIViewController
@property (nonatomic, strong) UITextField *keyField;
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) UIButton *verifyBtn;
@property (nonatomic, strong) UIActivityIndicatorView *spinner;
@end

@implementation DebbyKeyVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.03 green:0.04 blue:0.08 alpha:0.97];

    CGFloat w = self.view.bounds.size.width;
    CGFloat cardW = MIN(w - 36, 400);
    CGFloat cardH = 520;

    UIView *card = [[UIView alloc] initWithFrame:CGRectMake((w - cardW) / 2.0, 95, cardW, cardH)];
    card.backgroundColor = [UIColor colorWithRed:0.07 green:0.10 blue:0.17 alpha:0.96];
    card.layer.cornerRadius = 22;
    card.layer.borderWidth = 1.5;
    card.layer.borderColor = [UIColor colorWithRed:0.20 green:0.65 blue:1.0 alpha:0.85].CGColor;
    [self.view addSubview:card];

    UIImageView *logoView = [[UIImageView alloc] initWithFrame:CGRectMake((cardW - 140) / 2.0, 18, 140, 140)];
    logoView.contentMode = UIViewContentModeScaleAspectFit;
    logoView.layer.cornerRadius = 18;
    logoView.clipsToBounds = YES;
    if (LOGO_BASE64.length > 0) {
        NSData *imgData = [[NSData alloc] initWithBase64EncodedString:LOGO_BASE64 options:NSDataBase64DecodingIgnoreUnknownCharacters];
        logoView.image = [UIImage imageWithData:imgData];
    }
    [card addSubview:logoView];

    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(16, 168, cardW - 32, 28)];
    title.text = @"LICENSE VERIFICATION";
    title.textAlignment = NSTextAlignmentCenter;
    title.textColor = [UIColor colorWithRed:0.45 green:0.82 blue:1.0 alpha:1.0];
    title.font = [UIFont boldSystemFontOfSize:19];
    [card addSubview:title];

    UILabel *sub = [[UILabel alloc] initWithFrame:CGRectMake(16, 196, cardW - 32, 20)];
    sub.text = @"DebbyClient • debbyapi.peterx.site";
    sub.textAlignment = NSTextAlignmentCenter;
    sub.textColor = [UIColor colorWithWhite:0.68 alpha:1.0];
    sub.font = [UIFont systemFontOfSize:12];
    [card addSubview:sub];

    UIView *fieldBox = [[UIView alloc] initWithFrame:CGRectMake(20, 232, cardW - 40, 50)];
    fieldBox.backgroundColor = [UIColor colorWithRed:0.04 green:0.06 blue:0.11 alpha:1.0];
    fieldBox.layer.cornerRadius = 12;
    fieldBox.layer.borderWidth = 1.0;
    fieldBox.layer.borderColor = [UIColor colorWithRed:0.20 green:0.65 blue:1.0 alpha:0.65].CGColor;
    [card addSubview:fieldBox];

    self.keyField = [[UITextField alloc] initWithFrame:CGRectMake(12, 0, fieldBox.bounds.size.width - 82, 50)];
    self.keyField.placeholder = @"XXXX-XXXX-XXXX-XXXX";
    self.keyField.textColor = UIColor.whiteColor;
    self.keyField.font = [UIFont monospacedSystemFontOfSize:14 weight:UIFontWeightMedium];
    self.keyField.autocorrectionType = UITextAutocorrectionTypeNo;
    self.keyField.autocapitalizationType = UITextAutocapitalizationTypeAllCharacters;
    [fieldBox addSubview:self.keyField];

    UIButton *pasteBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    pasteBtn.frame = CGRectMake(fieldBox.bounds.size.width - 68, 8, 58, 34);
    [pasteBtn setTitle:@"Paste" forState:UIControlStateNormal];
    [pasteBtn setTitleColor:[UIColor colorWithRed:0.45 green:0.82 blue:1.0 alpha:1.0] forState:UIControlStateNormal];
    pasteBtn.titleLabel.font = [UIFont boldSystemFontOfSize:13];
    [pasteBtn addTarget:self action:@selector(pasteTapped) forControlEvents:UIControlEventTouchUpInside];
    [fieldBox addSubview:pasteBtn];

    self.verifyBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    self.verifyBtn.frame = CGRectMake(20, 298, cardW - 40, 50);
    self.verifyBtn.backgroundColor = [UIColor colorWithRed:0.12 green:0.56 blue:1.0 alpha:1.0];
    self.verifyBtn.layer.cornerRadius = 12;
    [self.verifyBtn setTitle:@"VERIFY LICENSE" forState:UIControlStateNormal];
    [self.verifyBtn setTitleColor:UIColor.whiteColor for
