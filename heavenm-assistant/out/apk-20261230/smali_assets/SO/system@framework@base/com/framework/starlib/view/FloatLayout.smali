.class public abstract Lcom/framework/starlib/view/FloatLayout;
.super Landroid/widget/FrameLayout;
.source "FloatLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/framework/starlib/view/FloatLayout$MinimizeTask;,
        Lcom/framework/starlib/view/FloatLayout$RecoverBackPos;
    }
.end annotation


# instance fields
.field public CreatedHPBar:Z

.field public FloatIconType:I

.field public HPBarDeductHPText:Landroid/widget/TextView;

.field public HPBarDeducttext:Ljava/lang/String;

.field public HPBarName:Ljava/lang/String;

.field public HPBarNameText:Landroid/widget/TextView;

.field public HPBarPrecent:I

.field public HPBarSwitch:Z

.field public HPBarView:Lcom/framework/starlib/CustomProgressBar;

.field public HPBartext:Ljava/lang/String;

.field public HideHPBarLayOut:Landroid/view/WindowManager$LayoutParams;

.field private IOLib:Lcom/framework/starlib/util/IOSaveReadUtil;

.field private InputEventNum:Ljava/lang/String;

.field public IsHPBarVisible:Z

.field private IsShowingPauseButton:Z

.field private LastScreenx:I

.field public LastText:Ljava/lang/String;

.field public MainIconOnClickHandler:Landroid/view/View$OnClickListener;

.field public MainIconOnTouchHandler:Landroid/view/View$OnTouchListener;

.field private MainIconState:I

.field private MainIconStateId:I

.field private MyFloatingView:Landroid/view/View;

.field public NoShowLinearLayout:Landroid/widget/LinearLayout$LayoutParams;

.field public Page_hpBar:Landroid/view/View;

.field public PauseOnClickHandler:Landroid/view/View$OnClickListener;

.field private PauseView:Landroid/widget/ImageView;

.field private RecordTouchDownX:I

.field private RecordTouchDownY:I

.field private RedDotView:Landroid/widget/ImageView;

.field public RunButton:Landroid/widget/Button;

.field public RunButtonOnClickHandler:Landroid/view/View$OnClickListener;

.field public RunButtonType:I

.field public ScreenGBData:Lcom/framework/starlib/view/GBData;

.field private ScreenSizeX:I

.field private ScreenSizeY:I

.field private SettingButton:Landroid/widget/Button;

.field public SettingButtonOnClickHandler:Landroid/view/View$OnClickListener;

.field private SettingView:Landroid/view/View;

.field public ShowHPBarLayOut:Landroid/view/WindowManager$LayoutParams;

.field public ShowLinearLayout:Landroid/widget/LinearLayout$LayoutParams;

.field public SildeTab:Lcom/flyco/tablayout/SlidingTabLayout;

.field public UsingTouchDownType:Ljava/lang/String;

.field public UsingTouchUpType:Ljava/lang/String;

.field private XMax:I

.field private YDifferent:I

.field private YMax:I

.field private endTime:J

.field public handler:Landroid/os/Handler;

.field private isclick:Z

.field private mContext:Landroid/content/Context;

.field public mFloatMainIcon:Landroid/widget/ImageView;

.field public mFloatView:Landroid/widget/ImageView;

.field public mParentService:Lcom/framework/starlib/service/FloatMonkService;

.field private mSettingParams:Landroid/view/WindowManager$LayoutParams;

.field public mSettingWindow:Landroid/view/ViewGroup;

.field public mTouchStartX:F

.field public mTouchStartX2:F

.field public mTouchStartY:F

.field public mTouchStartY2:F

.field public mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private mWindowManager:Landroid/view/WindowManager;

.field private mWmParams:Landroid/view/WindowManager$LayoutParams;

.field private mmMoveStartX:F

.field public newtoastEx:Lcom/framework/starlib/view/NewToastEx;

.field public newtoastExOld:Lcom/framework/starlib/view/NewToastEx_old;

.field public reader:Landroid/media/ImageReader;

.field private showMessageVar1:Ljava/lang/String;

.field private showMessageVar2:I

.field private showMessageVar3:I

.field private startTime:J

.field public wmParams:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/framework/starlib/service/FloatMonkService;)V
    .locals 4

    .line 190
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const-string v0, ""

    .line 68
    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->showMessageVar1:Ljava/lang/String;

    const/4 v1, 0x0

    .line 69
    iput v1, p0, Lcom/framework/starlib/view/FloatLayout;->showMessageVar2:I

    .line 70
    iput v1, p0, Lcom/framework/starlib/view/FloatLayout;->showMessageVar3:I

    .line 87
    new-instance v2, Lcom/framework/starlib/util/IOSaveReadUtil;

    invoke-direct {v2}, Lcom/framework/starlib/util/IOSaveReadUtil;-><init>()V

    iput-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->IOLib:Lcom/framework/starlib/util/IOSaveReadUtil;

    .line 89
    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    const/16 v2, 0x500

    .line 90
    iput v2, p0, Lcom/framework/starlib/view/FloatLayout;->XMax:I

    const/16 v3, 0x2d0

    .line 91
    iput v3, p0, Lcom/framework/starlib/view/FloatLayout;->YMax:I

    .line 93
    iput v1, p0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownX:I

    .line 94
    iput v1, p0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownY:I

    .line 96
    iput v2, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeX:I

    .line 97
    iput v3, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeY:I

    const/4 v2, 0x0

    .line 100
    iput v2, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartX:F

    .line 101
    iput v2, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartY:F

    .line 102
    iput v2, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartX2:F

    .line 103
    iput v2, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartY2:F

    .line 105
    iput v2, p0, Lcom/framework/starlib/view/FloatLayout;->mmMoveStartX:F

    .line 106
    iput v1, p0, Lcom/framework/starlib/view/FloatLayout;->LastScreenx:I

    .line 107
    iput v1, p0, Lcom/framework/starlib/view/FloatLayout;->YDifferent:I

    .line 113
    iput v1, p0, Lcom/framework/starlib/view/FloatLayout;->FloatIconType:I

    iput v1, p0, Lcom/framework/starlib/view/FloatLayout;->RunButtonType:I

    .line 114
    iput v1, p0, Lcom/framework/starlib/view/FloatLayout;->MainIconState:I

    .line 115
    iput v1, p0, Lcom/framework/starlib/view/FloatLayout;->MainIconStateId:I

    .line 116
    iput-boolean v1, p0, Lcom/framework/starlib/view/FloatLayout;->IsShowingPauseButton:Z

    .line 128
    iput-boolean v1, p0, Lcom/framework/starlib/view/FloatLayout;->CreatedHPBar:Z

    iput-boolean v1, p0, Lcom/framework/starlib/view/FloatLayout;->IsHPBarVisible:Z

    .line 130
    iput-boolean v1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarSwitch:Z

    .line 131
    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->HPBartext:Ljava/lang/String;

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarDeducttext:Ljava/lang/String;

    .line 132
    iput v1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarPrecent:I

    .line 133
    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarName:Ljava/lang/String;

    .line 134
    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->LastText:Ljava/lang/String;

    .line 136
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->NoShowLinearLayout:Landroid/widget/LinearLayout$LayoutParams;

    .line 137
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->ShowLinearLayout:Landroid/widget/LinearLayout$LayoutParams;

    const-string v0, " 0001 0330 00000001"

    .line 139
    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->UsingTouchDownType:Ljava/lang/String;

    const-string v0, " 0001 0330 00000000"

    .line 140
    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->UsingTouchUpType:Ljava/lang/String;

    .line 145
    new-instance v0, Lcom/framework/starlib/view/FloatLayout$1;

    invoke-direct {v0, p0}, Lcom/framework/starlib/view/FloatLayout$1;-><init>(Lcom/framework/starlib/view/FloatLayout;)V

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->handler:Landroid/os/Handler;

    .line 482
    new-instance v0, Lcom/framework/starlib/view/FloatLayout$2;

    invoke-direct {v0, p0}, Lcom/framework/starlib/view/FloatLayout$2;-><init>(Lcom/framework/starlib/view/FloatLayout;)V

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->MainIconOnTouchHandler:Landroid/view/View$OnTouchListener;

    .line 491
    new-instance v0, Lcom/framework/starlib/view/FloatLayout$3;

    invoke-direct {v0, p0}, Lcom/framework/starlib/view/FloatLayout$3;-><init>(Lcom/framework/starlib/view/FloatLayout;)V

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->RunButtonOnClickHandler:Landroid/view/View$OnClickListener;

    .line 528
    new-instance v0, Lcom/framework/starlib/view/FloatLayout$4;

    invoke-direct {v0, p0}, Lcom/framework/starlib/view/FloatLayout$4;-><init>(Lcom/framework/starlib/view/FloatLayout;)V

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->SettingButtonOnClickHandler:Landroid/view/View$OnClickListener;

    .line 545
    new-instance v0, Lcom/framework/starlib/view/FloatLayout$5;

    invoke-direct {v0, p0}, Lcom/framework/starlib/view/FloatLayout$5;-><init>(Lcom/framework/starlib/view/FloatLayout;)V

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->PauseOnClickHandler:Landroid/view/View$OnClickListener;

    .line 610
    new-instance v0, Lcom/framework/starlib/view/FloatLayout$6;

    invoke-direct {v0, p0}, Lcom/framework/starlib/view/FloatLayout$6;-><init>(Lcom/framework/starlib/view/FloatLayout;)V

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->MainIconOnClickHandler:Landroid/view/View$OnClickListener;

    .line 191
    iput-object p2, p0, Lcom/framework/starlib/view/FloatLayout;->mParentService:Lcom/framework/starlib/service/FloatMonkService;

    .line 192
    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    .line 194
    invoke-static {}, Lcom/framework/starlib/FloatActionController;->getInstance()Lcom/framework/starlib/FloatActionController;

    move-result-object p1

    iget-object p1, p1, Lcom/framework/starlib/FloatActionController;->reader:Landroid/media/ImageReader;

    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->reader:Landroid/media/ImageReader;

    .line 195
    invoke-static {}, Lcom/framework/starlib/FloatActionController;->getInstance()Lcom/framework/starlib/FloatActionController;

    move-result-object p1

    iget-object p1, p1, Lcom/framework/starlib/FloatActionController;->ScreenGBData:Lcom/framework/starlib/view/GBData;

    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenGBData:Lcom/framework/starlib/view/GBData;

    .line 200
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->GetInputEventNumStr()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    .line 202
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->CreateFloatingView()V

    return-void
.end method

.method private Delay(I)V
    .locals 8

    .line 959
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->Time()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 961
    :goto_0
    :try_start_0
    div-int/lit8 v3, p1, 0xa

    if-ge v2, v3, :cond_1

    .line 962
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->Time()J

    move-result-wide v3

    sub-long/2addr v3, v0

    int-to-long v5, p1

    cmp-long v7, v3, v5

    if-lez v7, :cond_0

    goto :goto_1

    :cond_0
    const-wide/16 v3, 0xa

    .line 965
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    :cond_1
    :goto_1
    return-void
.end method

.method private FoldupIcon(I)V
    .locals 2

    .line 821
    sget v0, Lcom/framework/starlib/R$id;->SettingButton:I

    invoke-virtual {p0, v0}, Lcom/framework/starlib/view/FloatLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 822
    invoke-virtual {v0}, Landroid/widget/Button;->getWidth()I

    move-result v0

    .line 823
    sget v1, Lcom/framework/starlib/R$id;->Runbutton:I

    invoke-virtual {p0, v1}, Lcom/framework/starlib/view/FloatLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 826
    iput-object p0, p0, Lcom/framework/starlib/view/FloatLayout;->MyFloatingView:Landroid/view/View;

    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 828
    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 831
    iget v1, p0, Lcom/framework/starlib/view/FloatLayout;->mmMoveStartX:F

    int-to-float v0, v0

    sub-float/2addr v1, v0

    iput v1, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartX:F

    .line 835
    sget v0, Lcom/framework/starlib/R$id;->FunctionPanelLayout:I

    invoke-virtual {p0, v0}, Lcom/framework/starlib/view/FloatLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    .line 836
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v0, 0x0

    .line 839
    iput v0, p0, Lcom/framework/starlib/view/FloatLayout;->MainIconState:I

    .line 844
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mWmParams:Landroid/view/WindowManager$LayoutParams;

    int-to-float p1, p1

    iget v1, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartX:F

    sub-float/2addr p1, v1

    float-to-int p1, p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    return-void
.end method

.method private GetHPBarHideLayOut()Landroid/view/WindowManager$LayoutParams;
    .locals 3

    .line 1090
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->HideHPBarLayOut:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    .line 1091
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->HideHPBarLayOut:Landroid/view/WindowManager$LayoutParams;

    .line 1093
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->HideHPBarLayOut:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x1

    .line 1096
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 1097
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/16 v1, 0xb8

    .line 1098
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 v1, -0x3

    .line 1100
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 1101
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    const/16 v1, 0x7f6

    .line 1102
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    :cond_1
    const/16 v1, 0x7d2

    .line 1104
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    :goto_0
    const/16 v1, 0x33

    .line 1106
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 v1, 0x12c

    .line 1107
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    const/4 v1, 0x0

    .line 1108
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    const-string v1, "HPBar"

    .line 1111
    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private GetHPBarLayOut()Landroid/view/WindowManager$LayoutParams;
    .locals 3

    .line 1063
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->ShowHPBarLayOut:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    .line 1064
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->ShowHPBarLayOut:Landroid/view/WindowManager$LayoutParams;

    .line 1066
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->ShowHPBarLayOut:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    .line 1068
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 1069
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/16 v1, 0xb8

    .line 1070
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 v1, -0x3

    .line 1072
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 1073
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    const/16 v1, 0x7f6

    .line 1074
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    :cond_1
    const/16 v1, 0x7d2

    .line 1076
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    :goto_0
    const/16 v1, 0x33

    .line 1078
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 v1, 0x12c

    .line 1079
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    const/4 v1, 0x0

    .line 1080
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    const-string v1, "HPBar"

    .line 1083
    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method static synthetic access$000(Lcom/framework/starlib/view/FloatLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/framework/starlib/view/FloatLayout;->PauseView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/framework/starlib/view/FloatLayout;ZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct/range {p0 .. p5}, Lcom/framework/starlib/view/FloatLayout;->showHPBar(ZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/framework/starlib/view/FloatLayout;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/framework/starlib/view/FloatLayout;->mWmParams:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/framework/starlib/view/FloatLayout;)Landroid/view/WindowManager;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$200(Lcom/framework/starlib/view/FloatLayout;)Landroid/widget/ImageView;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/framework/starlib/view/FloatLayout;->RedDotView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/framework/starlib/view/FloatLayout;)I
    .locals 0

    .line 63
    iget p0, p0, Lcom/framework/starlib/view/FloatLayout;->MainIconStateId:I

    return p0
.end method

.method static synthetic access$302(Lcom/framework/starlib/view/FloatLayout;I)I
    .locals 0

    .line 63
    iput p1, p0, Lcom/framework/starlib/view/FloatLayout;->MainIconStateId:I

    return p1
.end method

.method static synthetic access$400(Lcom/framework/starlib/view/FloatLayout;)I
    .locals 0

    .line 63
    iget p0, p0, Lcom/framework/starlib/view/FloatLayout;->LastScreenx:I

    return p0
.end method

.method static synthetic access$500(Lcom/framework/starlib/view/FloatLayout;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/framework/starlib/view/FloatLayout;->FoldupIcon(I)V

    return-void
.end method

.method static synthetic access$600(Lcom/framework/starlib/view/FloatLayout;Z)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/framework/starlib/view/FloatLayout;->setSettingWindowFocusable(Z)V

    return-void
.end method

.method static synthetic access$800(Lcom/framework/starlib/view/FloatLayout;)Landroid/view/View;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/framework/starlib/view/FloatLayout;->MyFloatingView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$900(Lcom/framework/starlib/view/FloatLayout;)I
    .locals 0

    .line 63
    iget p0, p0, Lcom/framework/starlib/view/FloatLayout;->YDifferent:I

    return p0
.end method

.method static synthetic access$902(Lcom/framework/starlib/view/FloatLayout;I)I
    .locals 0

    .line 63
    iput p1, p0, Lcom/framework/starlib/view/FloatLayout;->YDifferent:I

    return p1
.end method

.method private loadSetting(Landroid/view/ViewGroup;)V
    .locals 4

    .line 267
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 270
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 271
    instance-of v3, v2, Lcom/framework/starlib/BotControl;

    if-eqz v3, :cond_0

    .line 272
    check-cast v2, Lcom/framework/starlib/BotControl;

    invoke-interface {v2}, Lcom/framework/starlib/BotControl;->load()V

    goto :goto_1

    .line 273
    :cond_0
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    .line 274
    check-cast v2, Landroid/view/ViewGroup;

    invoke-direct {p0, v2}, Lcom/framework/starlib/view/FloatLayout;->loadSetting(Landroid/view/ViewGroup;)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private saveSetting(Landroid/view/ViewGroup;)V
    .locals 4

    .line 252
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 255
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 256
    instance-of v3, v2, Lcom/framework/starlib/BotControl;

    if-eqz v3, :cond_0

    .line 257
    check-cast v2, Lcom/framework/starlib/BotControl;

    invoke-interface {v2}, Lcom/framework/starlib/BotControl;->save()V

    goto :goto_1

    .line 258
    :cond_0
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    .line 259
    check-cast v2, Landroid/view/ViewGroup;

    invoke-direct {p0, v2}, Lcom/framework/starlib/view/FloatLayout;->saveSetting(Landroid/view/ViewGroup;)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private setSettingWindowFocusable(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 520
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    const/high16 v0, 0x1000000

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_0

    .line 522
    :cond_0
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    const v0, 0x1000008

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 525
    :goto_0
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingWindow:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private showHPBar(ZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 6

    const-string v0, ""

    .line 1117
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    const-string v2, "[+]Exception Catched:"

    const/4 v3, 0x4

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne p1, v4, :cond_2

    .line 1121
    iget-boolean p1, p0, Lcom/framework/starlib/view/FloatLayout;->CreatedHPBar:Z

    if-nez p1, :cond_0

    .line 1124
    :try_start_0
    invoke-direct {p0}, Lcom/framework/starlib/view/FloatLayout;->GetHPBarLayOut()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 1126
    iget-object p2, p0, Lcom/framework/starlib/view/FloatLayout;->Page_hpBar:Landroid/view/View;

    sget p4, Lcom/framework/starlib/R$id;->HPBar:I

    invoke-virtual {p2, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/framework/starlib/CustomProgressBar;

    .line 1127
    iget-object p4, p0, Lcom/framework/starlib/view/FloatLayout;->Page_hpBar:Landroid/view/View;

    sget v0, Lcom/framework/starlib/R$id;->HPBarName:I

    invoke-virtual {p4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/TextView;

    .line 1129
    invoke-virtual {p2, v3}, Lcom/framework/starlib/CustomProgressBar;->setTextAlignment(I)V

    .line 1131
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->Page_hpBar:Landroid/view/View;

    sget v3, Lcom/framework/starlib/R$id;->HPBarDeductHP:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarDeductHPText:Landroid/widget/TextView;

    .line 1136
    iput-object p2, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarView:Lcom/framework/starlib/CustomProgressBar;

    .line 1137
    iput-object p4, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarNameText:Landroid/widget/TextView;

    .line 1138
    invoke-virtual {p4, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1139
    iget-object p2, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarNameText:Landroid/widget/TextView;

    const/16 p4, -0x100

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1141
    iget-object p2, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarView:Lcom/framework/starlib/CustomProgressBar;

    const-string p4, "80/100"

    invoke-virtual {p2, p4}, Lcom/framework/starlib/CustomProgressBar;->setText(Ljava/lang/String;)V

    .line 1143
    iget-object p2, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarDeductHPText:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1145
    iget-object p2, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarView:Lcom/framework/starlib/CustomProgressBar;

    const/16 p3, 0x32

    invoke-virtual {p2, p3}, Lcom/framework/starlib/CustomProgressBar;->setProgress(I)V

    .line 1146
    iget-object p2, p0, Lcom/framework/starlib/view/FloatLayout;->Page_hpBar:Landroid/view/View;

    invoke-interface {v1, p2, p1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1148
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "[+]showHPBar"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1151
    :goto_0
    iput-boolean v4, p0, Lcom/framework/starlib/view/FloatLayout;->IsHPBarVisible:Z

    .line 1152
    iput-boolean v4, p0, Lcom/framework/starlib/view/FloatLayout;->CreatedHPBar:Z

    goto/16 :goto_2

    .line 1155
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/framework/starlib/view/FloatLayout;->GetHPBarLayOut()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 1157
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->Page_hpBar:Landroid/view/View;

    invoke-interface {v1, v0, p1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1158
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarNameText:Landroid/widget/TextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1159
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarView:Lcom/framework/starlib/CustomProgressBar;

    invoke-virtual {p1, v5}, Lcom/framework/starlib/CustomProgressBar;->setVisibility(I)V

    .line 1160
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarDeductHPText:Landroid/widget/TextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1161
    iput-boolean v4, p0, Lcom/framework/starlib/view/FloatLayout;->IsHPBarVisible:Z

    .line 1162
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarNameText:Landroid/widget/TextView;

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1166
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarDeductHPText:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1170
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarView:Lcom/framework/starlib/CustomProgressBar;

    invoke-virtual {p1, p2}, Lcom/framework/starlib/CustomProgressBar;->setText(Ljava/lang/String;)V

    .line 1172
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->LastText:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 1173
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->LastText:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1174
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarView:Lcom/framework/starlib/CustomProgressBar;

    invoke-virtual {p1, v5}, Lcom/framework/starlib/CustomProgressBar;->setProgress(I)V

    .line 1177
    :cond_1
    iput-object p2, p0, Lcom/framework/starlib/view/FloatLayout;->LastText:Ljava/lang/String;

    .line 1179
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarView:Lcom/framework/starlib/CustomProgressBar;

    invoke-virtual {p1, p4}, Lcom/framework/starlib/CustomProgressBar;->setProgress(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 1181
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "[+]showHPBar2"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 1188
    :cond_2
    iget-boolean p1, p0, Lcom/framework/starlib/view/FloatLayout;->CreatedHPBar:Z

    if-ne p1, v4, :cond_4

    .line 1200
    :try_start_2
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarNameText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1201
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarDeductHPText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1202
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarView:Lcom/framework/starlib/CustomProgressBar;

    invoke-virtual {p1, v0}, Lcom/framework/starlib/CustomProgressBar;->setText(Ljava/lang/String;)V

    .line 1203
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->LastText:Ljava/lang/String;

    if-eqz p1, :cond_3

    .line 1204
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->LastText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 1205
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarView:Lcom/framework/starlib/CustomProgressBar;

    invoke-virtual {p1, v5}, Lcom/framework/starlib/CustomProgressBar;->setProgress(I)V

    .line 1208
    :cond_3
    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->LastText:Ljava/lang/String;

    .line 1211
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarView:Lcom/framework/starlib/CustomProgressBar;

    invoke-virtual {p1, v3}, Lcom/framework/starlib/CustomProgressBar;->setVisibility(I)V

    .line 1212
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarNameText:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1213
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarDeductHPText:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    move-exception p1

    .line 1216
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "[+]showHPBar3"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1219
    :goto_1
    iput-boolean v5, p0, Lcom/framework/starlib/view/FloatLayout;->IsHPBarVisible:Z

    :cond_4
    :goto_2
    return-void
.end method

.method private writeMsg(Ljava/io/OutputStream;Ljava/lang/String;)V
    .locals 1

    .line 471
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 474
    :cond_0
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 475
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 477
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public Abs(D)D
    .locals 0

    .line 1409
    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide p1

    return-wide p1
.end method

.method public CLNG(Ljava/lang/String;)I
    .locals 0

    .line 1345
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public CSTR(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 984
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_0

    .line 985
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 986
    :cond_0
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 987
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 988
    :cond_1
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_2

    .line 989
    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 990
    :cond_2
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_3

    .line 991
    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 992
    :cond_3
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_4

    .line 993
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 994
    :cond_4
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 995
    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_5
    const-string p1, ""

    return-object p1
.end method

.method public CStr(I)Ljava/lang/String;
    .locals 0

    .line 980
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public ChangedOrientation()V
    .locals 4

    .line 704
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 706
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 708
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 710
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 712
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x0

    const-string v2, "onConfigurationChanged"

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    const-string v0, "onConfigurationChanged:[+]\u6a6b "

    .line 714
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 716
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mWmParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 717
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mWmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 719
    :cond_0
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    const-string v0, "onConfigurationChanged:[+]\u76f4 "

    .line 721
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 723
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mWmParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 724
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mWmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public ChmodEx(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 638
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "chmod "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    return-void
.end method

.method public CreateFloatingView()V
    .locals 12

    const-string v0, "FloatLayout"

    const-string v1, "[D] CreateFloatingView START"

    .line 299
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iput-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    .line 301
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[D] WindowManager displayId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 303
    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 304
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[D] Display real size="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " density="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    const-string v2, "display"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    .line 306
    invoke-virtual {v1}, Landroid/hardware/display/DisplayManager;->getDisplays()[Landroid/view/Display;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v1, v4

    .line 307
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[D] Available display id="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/view/Display;->getDisplayId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " name="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/view/Display;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " state="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/view/Display;->getState()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " flags="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/view/Display;->getFlags()I

    move-result v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 309
    :cond_0
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 310
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[D] Current display flags="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/view/Display;->getFlags()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " isPrivate="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/view/Display;->getFlags()I

    move-result v1

    const/4 v4, 0x4

    and-int/2addr v1, v4

    const/4 v5, 0x1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "CreateFloatingView1"

    .line 312
    invoke-virtual {p0, v1}, Lcom/framework/starlib/view/FloatLayout;->TracePrint(Ljava/lang/String;)V

    .line 314
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v1}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    .line 315
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x2

    const/16 v6, 0x7f6

    const/16 v7, 0x7d2

    const/16 v8, 0x1a

    if-lt v1, v8, :cond_2

    .line 316
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    iput v6, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_3

    .line 317
    :cond_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v8, :cond_3

    .line 318
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_3

    .line 319
    :cond_3
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x18

    if-lt v1, v9, :cond_4

    .line 320
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    iput v7, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_3

    .line 322
    :cond_4
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 323
    iget-object v9, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v9

    const-string v10, "android.permission.SYSTEM_ALERT_WINDOW"

    .line 324
    invoke-virtual {v9, v10, v1}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_5

    const/4 v1, 0x1

    goto :goto_2

    :cond_5
    const/4 v1, 0x0

    :goto_2
    if-eqz v1, :cond_6

    .line 326
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    iput v7, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_3

    .line 328
    :cond_6
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v9, 0x7d5

    iput v9, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 332
    :goto_3
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    iput v5, v1, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 333
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v9, 0x8

    iput v9, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 336
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    iput v5, v1, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 338
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    iput v9, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 340
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v10, 0x35

    iput v10, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 342
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 344
    iget-object v10, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v10}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v10

    invoke-virtual {v10, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 345
    iget v10, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 346
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 348
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 349
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v10, 0x19a

    iput v10, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 352
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v10, -0x2

    iput v10, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 353
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    iput v10, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 354
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {p0, v1}, Lcom/framework/starlib/view/FloatLayout;->setParams(Landroid/view/WindowManager$LayoutParams;)V

    .line 356
    :try_start_0
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    iget-object v10, p0, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v1, p0, v10}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "[D] addView MAIN SUCCESS"

    .line 357
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 367
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v10, Lcom/framework/starlib/R$layout;->float_littlemonk_layout:I

    invoke-virtual {v1, v10, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 369
    sget v1, Lcom/framework/starlib/R$id;->float_id:I

    invoke-virtual {p0, v1}, Lcom/framework/starlib/view/FloatLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mFloatView:Landroid/widget/ImageView;

    .line 370
    sget v1, Lcom/framework/starlib/R$id;->float_id:I

    invoke-virtual {p0, v1}, Lcom/framework/starlib/view/FloatLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->PauseView:Landroid/widget/ImageView;

    .line 371
    sget v1, Lcom/framework/starlib/R$id;->RedDotFloat:I

    invoke-virtual {p0, v1}, Lcom/framework/starlib/view/FloatLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->RedDotView:Landroid/widget/ImageView;

    .line 373
    iput v3, p0, Lcom/framework/starlib/view/FloatLayout;->FloatIconType:I

    .line 374
    iput v3, p0, Lcom/framework/starlib/view/FloatLayout;->RunButtonType:I

    .line 377
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mFloatView:Landroid/widget/ImageView;

    iget-object v10, p0, Lcom/framework/starlib/view/FloatLayout;->PauseOnClickHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v10}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 378
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->PauseView:Landroid/widget/ImageView;

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 379
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->RedDotView:Landroid/widget/ImageView;

    invoke-virtual {v1, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 382
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mFloatView:Landroid/widget/ImageView;

    sget v9, Lcom/framework/starlib/R$mipmap;->btn_pause:I

    invoke-virtual {v1, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 383
    iput v3, p0, Lcom/framework/starlib/view/FloatLayout;->FloatIconType:I

    .line 385
    iput-boolean v3, p0, Lcom/framework/starlib/view/FloatLayout;->IsShowingPauseButton:Z

    .line 387
    sget v1, Lcom/framework/starlib/R$id;->SettingButton:I

    invoke-virtual {p0, v1}, Lcom/framework/starlib/view/FloatLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->SettingButton:Landroid/widget/Button;

    .line 388
    iget-object v9, p0, Lcom/framework/starlib/view/FloatLayout;->SettingButtonOnClickHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 389
    sget v1, Lcom/framework/starlib/R$id;->Runbutton:I

    invoke-virtual {p0, v1}, Lcom/framework/starlib/view/FloatLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->RunButton:Landroid/widget/Button;

    .line 390
    iget-object v9, p0, Lcom/framework/starlib/view/FloatLayout;->RunButtonOnClickHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 392
    sget v1, Lcom/framework/starlib/R$id;->MainIcon:I

    invoke-virtual {p0, v1}, Lcom/framework/starlib/view/FloatLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 393
    iput-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mFloatMainIcon:Landroid/widget/ImageView;

    .line 395
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 396
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->fgetSettingLayoutResId()I

    move-result v9

    const/4 v10, 0x0

    move-object v11, v10

    check-cast v11, Landroid/view/ViewGroup;

    invoke-virtual {v1, v9, v11}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/view/ViewGroup;

    iput-object v9, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingWindow:Landroid/view/ViewGroup;

    .line 397
    invoke-virtual {v9, v4}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 399
    new-instance v4, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v4}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v4, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    .line 400
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v8, :cond_7

    .line 401
    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    iput v6, v2, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_4

    .line 402
    :cond_7
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v8, :cond_8

    .line 403
    iget-object v4, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    iput v2, v4, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_4

    .line 405
    :cond_8
    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    iput v7, v2, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 407
    :goto_4
    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    iput v5, v2, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 408
    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    const v4, 0x1000008

    iput v4, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 410
    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x33

    iput v4, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 411
    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 412
    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 413
    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v3, -0x1

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 414
    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 416
    :try_start_1
    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingWindow:Landroid/view/ViewGroup;

    iget-object v4, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v2, v3, v4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "[D] addView SETTING SUCCESS"

    .line 417
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_5

    :catch_0
    move-exception v2

    .line 419
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[!] addView mSettingWindow failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5
    const-string v2, "[D] CreateFloatingView COMPLETE"

    .line 421
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mParentService:Lcom/framework/starlib/service/FloatMonkService;

    new-instance v2, Lcom/framework/starlib/util/ViewPagerAdapter;

    invoke-direct {v2}, Lcom/framework/starlib/util/ViewPagerAdapter;-><init>()V

    iput-object v2, v0, Lcom/framework/starlib/service/FloatMonkService;->mViewPagerAdapter:Lcom/framework/starlib/util/ViewPagerAdapter;

    .line 427
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingWindow:Landroid/view/ViewGroup;

    sget v2, Lcom/framework/starlib/R$id;->tabcontent:I

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 429
    invoke-virtual {p0, v1}, Lcom/framework/starlib/view/FloatLayout;->FloatViewcreateSettingView(Landroid/view/LayoutInflater;)V

    .line 430
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mParentService:Lcom/framework/starlib/service/FloatMonkService;

    iget-object v1, v1, Lcom/framework/starlib/service/FloatMonkService;->mViewPagerAdapter:Lcom/framework/starlib/util/ViewPagerAdapter;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 431
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    const/16 v1, 0xf

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setOffscreenPageLimit(I)V

    .line 433
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingWindow:Landroid/view/ViewGroup;

    sget v1, Lcom/framework/starlib/R$id;->tabs:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/flyco/tablayout/SlidingTabLayout;

    .line 434
    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->SildeTab:Lcom/flyco/tablayout/SlidingTabLayout;

    if-eqz v0, :cond_9

    .line 436
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, v1}, Lcom/flyco/tablayout/SlidingTabLayout;->setViewPager(Landroidx/viewpager/widget/ViewPager;)V

    .line 439
    :cond_9
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingWindow:Landroid/view/ViewGroup;

    sget v1, Lcom/framework/starlib/R$id;->button1:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/framework/starlib/view/-$$Lambda$FloatLayout$rts5TFeTuIYkpb1qkPNfBjPG95c;

    invoke-direct {v1, p0}, Lcom/framework/starlib/view/-$$Lambda$FloatLayout$rts5TFeTuIYkpb1qkPNfBjPG95c;-><init>(Lcom/framework/starlib/view/FloatLayout;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 442
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingWindow:Landroid/view/ViewGroup;

    sget v1, Lcom/framework/starlib/R$id;->button2:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/framework/starlib/view/-$$Lambda$FloatLayout$eDjlu0lEy7aPI63h1-ZS5IsA-Ro;

    invoke-direct {v1, p0}, Lcom/framework/starlib/view/-$$Lambda$FloatLayout$eDjlu0lEy7aPI63h1-ZS5IsA-Ro;-><init>(Lcom/framework/starlib/view/FloatLayout;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 447
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/framework/starlib/R$layout;->hpbarview:I

    invoke-virtual {v0, v1, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->Page_hpBar:Landroid/view/View;

    const/4 v7, 0x0

    const/16 v10, 0x32

    const-string v8, "100/200"

    const-string v9, ""

    const-string v11, "\u6575\u4eba: "

    move-object v6, p0

    .line 456
    invoke-direct/range {v6 .. v11}, Lcom/framework/starlib/view/FloatLayout;->showHPBar(ZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 462
    invoke-static {}, Lcom/framework/starlib/FloatActionController;->getInstance()Lcom/framework/starlib/FloatActionController;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/framework/starlib/FloatActionController;->setObtainNumber(I)V

    const-string v0, "CreateFloatingView2"

    .line 463
    invoke-virtual {p0, v0}, Lcom/framework/starlib/view/FloatLayout;->TracePrint(Ljava/lang/String;)V

    return-void

    :catch_1
    move-exception v1

    .line 359
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[!] addView failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public Execute(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 686
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 687
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 688
    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected abstract FOnScriptRun()V
.end method

.method protected abstract FOnScriptStop()V
.end method

.method protected abstract FOnSettingCancel()V
.end method

.method protected abstract FOnSettingSave()V
.end method

.method protected abstract FloatViewcreateSettingView(Landroid/view/LayoutInflater;)V
.end method

.method protected abstract FonScriptEnd()V
.end method

.method public GetInputEventNumStr()Ljava/lang/String;
    .locals 18

    move-object/from16 v0, p0

    const-string v1, "wm size"

    .line 1235
    invoke-virtual {v0, v1}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1237
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, " "

    const/4 v4, 0x0

    const-string v5, ""

    const/4 v6, 0x1

    if-lez v2, :cond_1

    .line 1239
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v7, "x"

    .line 1240
    invoke-virtual {v2, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    const/4 v9, -0x1

    if-le v8, v9, :cond_0

    const-string v8, "Physical size:"

    .line 1241
    invoke-virtual {v2, v8, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 1242
    invoke-virtual {v2, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 1243
    invoke-virtual {v2, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    if-ltz v8, :cond_0

    .line 1244
    invoke-virtual {v0, v2, v7}, Lcom/framework/starlib/view/FloatLayout;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 1246
    aget-object v7, v2, v4

    invoke-virtual {v0, v7}, Lcom/framework/starlib/view/FloatLayout;->CLNG(Ljava/lang/String;)I

    move-result v7

    iput v7, v0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeX:I

    .line 1247
    aget-object v2, v2, v6

    invoke-virtual {v0, v2}, Lcom/framework/starlib/view/FloatLayout;->CLNG(Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeY:I

    goto :goto_0

    :cond_1
    const-string v1, "getevent -p"

    .line 1260
    invoke-virtual {v0, v1}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1266
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_10

    .line 1268
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v7, v5

    move-object v9, v7

    const/4 v2, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_10

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    const-string v13, "/dev/input/event"

    .line 1269
    invoke-virtual {v12, v13}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v14

    if-ltz v14, :cond_2

    .line 1270
    invoke-virtual {v12, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v14

    .line 1271
    array-length v15, v14

    if-le v15, v6, :cond_2

    .line 1272
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, v14, v6

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v2, 0x0

    :cond_2
    const-string v13, "input"

    .line 1278
    invoke-virtual {v12, v13}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v13

    if-gez v13, :cond_3

    const-string v13, "Input"

    invoke-virtual {v12, v13}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v13

    if-ltz v13, :cond_4

    :cond_3
    const/4 v2, 0x1

    :cond_4
    const-string v13, ","

    const-string v14, "max"

    if-ne v2, v6, :cond_7

    const-string v15, "0030"

    .line 1286
    invoke-virtual {v12, v15}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v15

    if-ltz v15, :cond_7

    invoke-virtual {v12, v14}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v15

    if-ltz v15, :cond_7

    .line 1287
    invoke-virtual {v0, v12, v13}, Lcom/framework/starlib/view/FloatLayout;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    .line 1288
    array-length v4, v15

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v4, :cond_6

    move-object/from16 v16, v1

    aget-object v1, v15, v6

    .line 1289
    invoke-virtual {v1, v14}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v17

    if-ltz v17, :cond_5

    .line 1290
    invoke-virtual {v1, v14, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/framework/starlib/view/FloatLayout;->CLNG(Ljava/lang/String;)I

    move-result v1

    move v8, v1

    :cond_5
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, v16

    goto :goto_2

    :cond_6
    move-object/from16 v16, v1

    if-eqz v8, :cond_8

    const-string v1, " 3 48 1"

    .line 1294
    iput-object v1, v0, Lcom/framework/starlib/view/FloatLayout;->UsingTouchDownType:Ljava/lang/String;

    const-string v1, " 3 48 0"

    .line 1295
    iput-object v1, v0, Lcom/framework/starlib/view/FloatLayout;->UsingTouchUpType:Ljava/lang/String;

    goto :goto_3

    :cond_7
    move-object/from16 v16, v1

    :cond_8
    :goto_3
    const-string v1, "[+]"

    const-string v4, "[+]successMsg="

    const/4 v6, 0x1

    if-ne v2, v6, :cond_b

    const-string v6, "0035"

    .line 1302
    invoke-virtual {v12, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_b

    invoke-virtual {v12, v14}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_b

    .line 1304
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1307
    invoke-virtual {v0, v12, v13}, Lcom/framework/starlib/view/FloatLayout;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 1308
    array-length v9, v6

    const/4 v10, 0x0

    :goto_4
    if-ge v10, v9, :cond_a

    aget-object v15, v6, v10

    .line 1309
    invoke-virtual {v15, v14}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v17

    if-ltz v17, :cond_9

    .line 1310
    invoke-virtual {v15, v14, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0, v15}, Lcom/framework/starlib/view/FloatLayout;->CLNG(Ljava/lang/String;)I

    move-result v15

    iput v15, v0, Lcom/framework/starlib/view/FloatLayout;->XMax:I

    :cond_9
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    :cond_a
    move-object v9, v7

    const/4 v6, 0x1

    const/4 v10, 0x1

    goto :goto_5

    :cond_b
    const/4 v6, 0x1

    :goto_5
    if-ne v2, v6, :cond_e

    const-string v15, "0036"

    .line 1317
    invoke-virtual {v12, v15}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v15

    if-ltz v15, :cond_e

    invoke-virtual {v12, v14}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v15

    if-ltz v15, :cond_e

    .line 1319
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1321
    invoke-virtual {v0, v12, v13}, Lcom/framework/starlib/view/FloatLayout;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1322
    array-length v4, v1

    const/4 v9, 0x0

    :goto_6
    if-ge v9, v4, :cond_d

    aget-object v11, v1, v9

    .line 1323
    invoke-virtual {v11, v14}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v12

    if-ltz v12, :cond_c

    .line 1324
    invoke-virtual {v11, v14, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/framework/starlib/view/FloatLayout;->CLNG(Ljava/lang/String;)I

    move-result v11

    iput v11, v0, Lcom/framework/starlib/view/FloatLayout;->YMax:I

    :cond_c
    add-int/lit8 v9, v9, 0x1

    goto :goto_6

    :cond_d
    move-object v9, v7

    const/4 v11, 0x1

    :cond_e
    if-eqz v10, :cond_f

    if-eqz v11, :cond_f

    return-object v9

    :cond_f
    move-object/from16 v1, v16

    const/4 v4, 0x0

    goto/16 :goto_1

    :cond_10
    return-object v5
.end method

.method public GetIsHPBarVisible()Z
    .locals 1

    .line 1544
    iget-boolean v0, p0, Lcom/framework/starlib/view/FloatLayout;->IsHPBarVisible:Z

    return v0
.end method

.method public GetIsShowingPauseButton()Z
    .locals 1

    .line 1539
    iget-boolean v0, p0, Lcom/framework/starlib/view/FloatLayout;->IsShowingPauseButton:Z

    return v0
.end method

.method public NewgetProcessID(Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    .line 656
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ps | grep \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "$\'"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v1}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    .line 657
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 658
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v1, "\\s+"

    .line 659
    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 660
    array-length v1, p1

    const/4 v3, 0x7

    if-le v1, v3, :cond_0

    .line 661
    aget-object p1, p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_0
    return v2
.end method

.method public NewshowMessage(Ljava/lang/String;)V
    .locals 1

    .line 1599
    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->showMessageVar1:Ljava/lang/String;

    .line 1601
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    const/16 v0, 0xb

    .line 1602
    iput v0, p1, Landroid/os/Message;->what:I

    const-string v0, ""

    .line 1603
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1604
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public NewshowMessage(Ljava/lang/String;II)V
    .locals 0

    .line 1575
    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->showMessageVar1:Ljava/lang/String;

    .line 1576
    iput p2, p0, Lcom/framework/starlib/view/FloatLayout;->showMessageVar2:I

    .line 1577
    iput p3, p0, Lcom/framework/starlib/view/FloatLayout;->showMessageVar3:I

    .line 1579
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    const/16 p2, 0xa

    .line 1580
    iput p2, p1, Landroid/os/Message;->what:I

    const-string p2, ""

    .line 1581
    iput-object p2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1582
    iget-object p2, p0, Lcom/framework/starlib/view/FloatLayout;->handler:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public NewshowMessageMain()V
    .locals 5

    .line 1610
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->newtoastEx:Lcom/framework/starlib/view/NewToastEx;

    if-nez v0, :cond_0

    .line 1611
    new-instance v0, Lcom/framework/starlib/view/NewToastEx;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/framework/starlib/view/NewToastEx;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->newtoastEx:Lcom/framework/starlib/view/NewToastEx;

    .line 1615
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->newtoastEx:Lcom/framework/starlib/view/NewToastEx;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->showMessageVar1:Ljava/lang/String;

    const/16 v2, 0x7d0

    iget v3, p0, Lcom/framework/starlib/view/FloatLayout;->showMessageVar2:I

    iget v4, p0, Lcom/framework/starlib/view/FloatLayout;->showMessageVar3:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/framework/starlib/view/NewToastEx;->show(Ljava/lang/CharSequence;III)V

    return-void
.end method

.method public NewshowMessageMain2()V
    .locals 3

    .line 1618
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->newtoastEx:Lcom/framework/starlib/view/NewToastEx;

    if-nez v0, :cond_0

    .line 1619
    new-instance v0, Lcom/framework/starlib/view/NewToastEx;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/framework/starlib/view/NewToastEx;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->newtoastEx:Lcom/framework/starlib/view/NewToastEx;

    .line 1623
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->newtoastEx:Lcom/framework/starlib/view/NewToastEx;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->showMessageVar1:Ljava/lang/String;

    const/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2}, Lcom/framework/starlib/view/NewToastEx;->show(Ljava/lang/CharSequence;I)V

    return-void
.end method

.method public NewshowSystemMessage(Ljava/lang/String;)V
    .locals 1

    .line 1557
    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->showMessageVar1:Ljava/lang/String;

    .line 1558
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1559
    new-instance v0, Lcom/framework/starlib/view/-$$Lambda$FloatLayout$QxM1EMtNfttavCwipEq6IcKaMjs;

    invoke-direct {v0, p0}, Lcom/framework/starlib/view/-$$Lambda$FloatLayout$QxM1EMtNfttavCwipEq6IcKaMjs;-><init>(Lcom/framework/starlib/view/FloatLayout;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public Oldtap(II)V
    .locals 2

    .line 1510
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "input tap "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    return-void
.end method

.method public SendRefreshHPBar(ZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 561
    iput-boolean p1, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarSwitch:Z

    .line 562
    iput-object p2, p0, Lcom/framework/starlib/view/FloatLayout;->HPBartext:Ljava/lang/String;

    .line 563
    iput-object p3, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarDeducttext:Ljava/lang/String;

    .line 564
    iput p4, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarPrecent:I

    .line 565
    iput-object p5, p0, Lcom/framework/starlib/view/FloatLayout;->HPBarName:Ljava/lang/String;

    .line 567
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    const/16 p2, 0x9

    .line 568
    iput p2, p1, Landroid/os/Message;->what:I

    const-string p2, ""

    .line 569
    iput-object p2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 570
    iget-object p2, p0, Lcom/framework/starlib/view/FloatLayout;->handler:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public SendSetPauseImageStart()V
    .locals 2

    .line 577
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x7

    .line 578
    iput v1, v0, Landroid/os/Message;->what:I

    const-string v1, ""

    .line 579
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 580
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public SendSetPauseImageStop()V
    .locals 2

    .line 584
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/16 v1, 0x8

    .line 585
    iput v1, v0, Landroid/os/Message;->what:I

    const-string v1, ""

    .line 586
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 587
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public SetIsShowingPauseButton(Z)V
    .locals 0

    .line 1551
    iput-boolean p1, p0, Lcom/framework/starlib/view/FloatLayout;->IsShowingPauseButton:Z

    return-void
.end method

.method public SetPauseImageStart()V
    .locals 2

    .line 593
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mFloatView:Landroid/widget/ImageView;

    sget v1, Lcom/framework/starlib/R$mipmap;->btn_resume:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x1

    .line 594
    iput v0, p0, Lcom/framework/starlib/view/FloatLayout;->FloatIconType:I

    const-string v0, "\u66ab\u505c"

    .line 595
    invoke-virtual {p0, v0}, Lcom/framework/starlib/view/FloatLayout;->NewshowSystemMessage(Ljava/lang/String;)V

    return-void
.end method

.method public SetPauseImageStop()V
    .locals 2

    .line 600
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mFloatView:Landroid/widget/ImageView;

    sget v1, Lcom/framework/starlib/R$mipmap;->btn_pause:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x0

    .line 601
    iput v0, p0, Lcom/framework/starlib/view/FloatLayout;->FloatIconType:I

    const-string v0, "\u958b\u59cb"

    .line 602
    invoke-virtual {p0, v0}, Lcom/framework/starlib/view/FloatLayout;->NewshowSystemMessage(Ljava/lang/String;)V

    return-void
.end method

.method public Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 1353
    invoke-static {p1, p2}, Lorg/apache/commons/lang3/StringUtils;->splitByWholeSeparatorPreserveAllTokens(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public Time()J
    .locals 4

    .line 975
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public TouchDown(II)V
    .locals 12

    .line 1382
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "sendevent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " 3 47 0\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1383
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " 3 57 100\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1384
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " 3 53 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-double v3, p1

    iget v0, p0, Lcom/framework/starlib/view/FloatLayout;->XMax:I

    int-to-double v5, v0

    iget v0, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeX:I

    int-to-double v7, v0

    div-double/2addr v5, v7

    mul-double v5, v5, v3

    double-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/framework/starlib/view/FloatLayout;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1385
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " 3 54 "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-double v6, p2

    iget v2, p0, Lcom/framework/starlib/view/FloatLayout;->YMax:I

    int-to-double v8, v2

    iget v2, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeY:I

    int-to-double v10, v2

    div-double/2addr v8, v10

    mul-double v8, v8, v6

    double-to-int v2, v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/framework/starlib/view/FloatLayout;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1386
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->UsingTouchDownType:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1388
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " 0 0 0\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1394
    invoke-virtual {p0, v0}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 1396
    iput p1, p0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownX:I

    .line 1397
    iput p2, p0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownY:I

    .line 1400
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "X = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/framework/starlib/view/FloatLayout;->XMax:I

    int-to-double v0, p2

    iget p2, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeX:I

    int-to-double v8, p2

    div-double/2addr v0, v8

    mul-double v3, v3, v0

    double-to-int p2, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/framework/starlib/view/FloatLayout;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ",Y = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/framework/starlib/view/FloatLayout;->YMax:I

    int-to-double v0, p2

    iget p2, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeY:I

    int-to-double v2, p2

    div-double/2addr v0, v2

    mul-double v6, v6, v0

    double-to-int p2, v6

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/framework/starlib/view/FloatLayout;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout;->TracePrint(Ljava/lang/String;)V

    return-void
.end method

.method public TouchUp()V
    .locals 3

    .line 1479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "sendevent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " 3 47 0\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1480
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " 3 57 -1\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1481
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->UsingTouchUpType:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1482
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " 0000 0000 0\n "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1486
    invoke-virtual {p0, v0}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    return-void
.end method

.method public TracePrint(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public TracePrintLarge(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public addView(Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 1526
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mParentService:Lcom/framework/starlib/service/FloatMonkService;

    iget-object v0, v0, Lcom/framework/starlib/service/FloatMonkService;->mViewPagerAdapter:Lcom/framework/starlib/util/ViewPagerAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/util/ViewPagerAdapter;->addView(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method protected cancelSetting()V
    .locals 2

    .line 241
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->FOnSettingCancel()V

    .line 242
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingWindow:Landroid/view/ViewGroup;

    invoke-direct {p0, v0}, Lcom/framework/starlib/view/FloatLayout;->loadSetting(Landroid/view/ViewGroup;)V

    const/4 v0, 0x0

    .line 244
    invoke-direct {p0, v0}, Lcom/framework/starlib/view/FloatLayout;->setSettingWindowFocusable(Z)V

    .line 245
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingWindow:Landroid/view/ViewGroup;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method

.method public captureScreen()Landroid/graphics/Bitmap;
    .locals 1

    .line 1363
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenGBData:Lcom/framework/starlib/view/GBData;

    invoke-virtual {v0}, Lcom/framework/starlib/view/GBData;->captureScreen()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public cmpColorEx(Ljava/lang/String;F)Z
    .locals 1

    .line 1369
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenGBData:Lcom/framework/starlib/view/GBData;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/GBData;->cmpColorEx(Ljava/lang/String;F)Z

    move-result p1

    return p1
.end method

.method protected abstract fgetSettingLayoutResId()I
.end method

.method public getColorNum(IIIILjava/lang/String;F)I
    .locals 7

    .line 1373
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenGBData:Lcom/framework/starlib/view/GBData;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/framework/starlib/view/GBData;->getColorNum(IIIILjava/lang/String;F)I

    move-result p1

    return p1
.end method

.method public getFront2()Ljava/lang/String;
    .locals 5

    const-string v0, "dumpsys activity top | grep \'ACTIVITY\'"

    .line 670
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object v0

    invoke-virtual {v0}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object v0

    invoke-virtual {v0}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object v0

    const-string v1, ""

    const/4 v2, 0x0

    .line 672
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    const-string v3, "ACTIVITY ([^/]+)"

    .line 673
    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 674
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 675
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v1, 0x1

    .line 676
    invoke-virtual {v3, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public getPixelColor(II)Ljava/lang/String;
    .locals 1

    .line 1358
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenGBData:Lcom/framework/starlib/view/GBData;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/GBData;->getColor(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSettingWindow()Landroid/view/ViewGroup;
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingWindow:Landroid/view/ViewGroup;

    return-object v0
.end method

.method protected getViewAdapter()Lcom/framework/starlib/util/ViewPagerAdapter;
    .locals 1

    .line 1530
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mParentService:Lcom/framework/starlib/service/FloatMonkService;

    iget-object v0, v0, Lcom/framework/starlib/service/FloatMonkService;->mViewPagerAdapter:Lcom/framework/starlib/util/ViewPagerAdapter;

    return-object v0
.end method

.method protected getViewPager()Landroidx/viewpager/widget/ViewPager;
    .locals 1

    .line 1534
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-object v0
.end method

.method public inputText(Ljava/lang/String;)V
    .locals 2

    .line 1490
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "input text \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    return-void
.end method

.method public isPaused()Z
    .locals 2

    .line 1003
    iget v0, p0, Lcom/framework/starlib/view/FloatLayout;->FloatIconType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public keepCapture()V
    .locals 2

    .line 1498
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenGBData:Lcom/framework/starlib/view/GBData;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/framework/starlib/view/GBData;->IsKeepScreen:Z

    .line 1499
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->captureScreen()Landroid/graphics/Bitmap;

    .line 1500
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenGBData:Lcom/framework/starlib/view/GBData;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/framework/starlib/view/GBData;->IsKeepScreen:Z

    return-void
.end method

.method public keyPress(I)V
    .locals 2

    .line 1494
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "input keyevent \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    return-void
.end method

.method public killApp(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 652
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "am force-stop "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    return-void
.end method

.method public synthetic lambda$CreateFloatingView$0$FloatLayout(Landroid/view/View;)V
    .locals 0

    .line 440
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->saveSetting()V

    return-void
.end method

.method public synthetic lambda$CreateFloatingView$1$FloatLayout(Landroid/view/View;)V
    .locals 0

    .line 443
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->cancelSetting()V

    return-void
.end method

.method public synthetic lambda$NewshowSystemMessage$2$FloatLayout()V
    .locals 3

    .line 1560
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->newtoastExOld:Lcom/framework/starlib/view/NewToastEx_old;

    if-nez v0, :cond_0

    .line 1561
    new-instance v0, Lcom/framework/starlib/view/NewToastEx_old;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/framework/starlib/view/NewToastEx_old;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->newtoastExOld:Lcom/framework/starlib/view/NewToastEx_old;

    .line 1564
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->newtoastExOld:Lcom/framework/starlib/view/NewToastEx_old;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->showMessageVar1:Ljava/lang/String;

    const/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2}, Lcom/framework/starlib/view/NewToastEx_old;->show(Ljava/lang/CharSequence;I)V

    return-void
.end method

.method public largeLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1028
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "[+]"

    const/16 v2, 0x1f4

    if-le v0, v2, :cond_0

    .line 1029
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1030
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/framework/starlib/view/FloatLayout;->largeLog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1032
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 698
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 700
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->ChangedOrientation()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 731
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    .line 732
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    .line 734
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_5

    const-wide/16 v4, 0x0

    if-eq v0, v3, :cond_2

    if-eq v0, v1, :cond_0

    goto/16 :goto_0

    .line 748
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    .line 749
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    .line 751
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v6, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartX:F

    sub-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v6, 0x41200000    # 10.0f

    cmpl-float v0, v0, v6

    if-gtz v0, :cond_1

    .line 752
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v7, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartY:F

    sub-float/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v6

    if-lez v0, :cond_6

    .line 754
    :cond_1
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 756
    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 757
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 758
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 762
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mWmParams:Landroid/view/WindowManager$LayoutParams;

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 765
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mWmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v1, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartY:F

    sub-float/2addr p1, v1

    float-to-int p1, p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 768
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mWmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p0, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 769
    iput-wide v4, p0, Lcom/framework/starlib/view/FloatLayout;->startTime:J

    return v2

    .line 774
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iput-wide v6, p0, Lcom/framework/starlib/view/FloatLayout;->endTime:J

    .line 776
    iget-wide v8, p0, Lcom/framework/starlib/view/FloatLayout;->startTime:J

    sub-long/2addr v6, v8

    long-to-double v6, v6

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    cmpl-double v0, v6, v8

    if-gtz v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v6, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartX:F

    sub-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v6, 0x40a00000    # 5.0f

    cmpg-float v0, v0, v6

    if-gez v0, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v7, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartY:F

    sub-float/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v6

    if-gez v0, :cond_4

    :cond_3
    iget-wide v6, p0, Lcom/framework/starlib/view/FloatLayout;->startTime:J

    cmp-long v0, v6, v4

    if-eqz v0, :cond_4

    .line 777
    iput-boolean v3, p0, Lcom/framework/starlib/view/FloatLayout;->isclick:Z

    .line 778
    iput-wide v4, p0, Lcom/framework/starlib/view/FloatLayout;->startTime:J

    goto :goto_0

    .line 780
    :cond_4
    iput-boolean v2, p0, Lcom/framework/starlib/view/FloatLayout;->isclick:Z

    .line 781
    iput-wide v4, p0, Lcom/framework/starlib/view/FloatLayout;->startTime:J

    goto :goto_0

    .line 737
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/framework/starlib/view/FloatLayout;->startTime:J

    .line 738
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartX:F

    .line 739
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartY:F

    .line 740
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartX2:F

    .line 741
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/framework/starlib/view/FloatLayout;->mTouchStartY2:F

    .line 786
    :cond_6
    :goto_0
    iget-boolean v0, p0, Lcom/framework/starlib/view/FloatLayout;->isclick:Z

    if-eqz v0, :cond_8

    .line 788
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    .line 789
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    .line 791
    iget v0, p0, Lcom/framework/starlib/view/FloatLayout;->MainIconState:I

    if-nez v0, :cond_7

    .line 796
    sget v0, Lcom/framework/starlib/R$id;->FunctionPanelLayout:I

    invoke-virtual {p0, v0}, Lcom/framework/starlib/view/FloatLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 797
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 799
    iput v3, p0, Lcom/framework/starlib/view/FloatLayout;->MainIconState:I

    .line 800
    iget v0, p0, Lcom/framework/starlib/view/FloatLayout;->MainIconStateId:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/framework/starlib/view/FloatLayout;->MainIconStateId:I

    .line 802
    new-instance v0, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;

    const/4 v4, 0x0

    invoke-direct {v0, p0, v4}, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;-><init>(Lcom/framework/starlib/view/FloatLayout;Lcom/framework/starlib/view/FloatLayout$1;)V

    .line 803
    iput p1, p0, Lcom/framework/starlib/view/FloatLayout;->LastScreenx:I

    new-array v1, v1, [Ljava/lang/Integer;

    .line 804
    iget v4, p0, Lcom/framework/starlib/view/FloatLayout;->MainIconStateId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v3

    invoke-virtual {v0, v1}, Lcom/framework/starlib/view/FloatLayout$MinimizeTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_1

    :cond_7
    const/4 v0, -0x1

    .line 809
    iput v0, p0, Lcom/framework/starlib/view/FloatLayout;->MainIconStateId:I

    .line 810
    invoke-direct {p0, p1}, Lcom/framework/starlib/view/FloatLayout;->FoldupIcon(I)V

    .line 814
    :goto_1
    iput-boolean v2, p0, Lcom/framework/starlib/view/FloatLayout;->isclick:Z

    :cond_8
    return v3
.end method

.method public releaseCapture()V
    .locals 2

    .line 1504
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->ScreenGBData:Lcom/framework/starlib/view/GBData;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/framework/starlib/view/GBData;->IsKeepScreen:Z

    return-void
.end method

.method public runApp(Ljava/lang/String;)V
    .locals 2

    .line 644
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 646
    invoke-virtual {p1}, Ljava/lang/NullPointerException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method protected saveSetting()V
    .locals 2

    .line 231
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingWindow:Landroid/view/ViewGroup;

    invoke-direct {p0, v0}, Lcom/framework/starlib/view/FloatLayout;->saveSetting(Landroid/view/ViewGroup;)V

    .line 233
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->FOnSettingSave()V

    const/4 v0, 0x0

    .line 234
    invoke-direct {p0, v0}, Lcom/framework/starlib/view/FloatLayout;->setSettingWindowFocusable(Z)V

    .line 235
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mSettingWindow:Landroid/view/ViewGroup;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method

.method public setParams(Landroid/view/WindowManager$LayoutParams;)V
    .locals 0

    .line 1037
    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout;->mWmParams:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method

.method public setPauseVisibility(Z)V
    .locals 2

    const-string v0, ""

    if-eqz p1, :cond_0

    .line 943
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x5

    .line 944
    iput v1, p1, Landroid/os/Message;->what:I

    .line 945
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 946
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 948
    :cond_0
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x6

    .line 949
    iput v1, p1, Landroid/os/Message;->what:I

    .line 950
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 951
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :goto_0
    return-void
.end method

.method public setRedDotVisibility(Z)V
    .locals 2

    const-string v0, ""

    if-eqz p1, :cond_0

    .line 285
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    const/16 v1, 0xc

    .line 286
    iput v1, p1, Landroid/os/Message;->what:I

    .line 287
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 288
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 290
    :cond_0
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    const/16 v1, 0xd

    .line 291
    iput v1, p1, Landroid/os/Message;->what:I

    .line 292
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 293
    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :goto_0
    return-void
.end method

.method public showErrorDialog(ILjava/lang/String;)V
    .locals 1

    const-string p1, "service"

    const-string v0, "show dialog function"

    .line 617
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/framework/starlib/view/FloatLayout;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u5929\u5802M\u7279\u5de5\u5c0f\u5e6b\u624b(\u932f\u8aa4)"

    .line 619
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 620
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 621
    new-instance p2, Lcom/framework/starlib/view/FloatLayout$7;

    invoke-direct {p2, p0}, Lcom/framework/starlib/view/FloatLayout$7;-><init>(Lcom/framework/starlib/view/FloatLayout;)V

    const-string v0, "\u78ba\u8a8d"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 626
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 627
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p2, v0, :cond_0

    .line 628
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v0, 0x7f6

    invoke-virtual {p2, v0}, Landroid/view/Window;->setType(I)V

    goto :goto_0

    .line 630
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v0, 0x7d3

    invoke-virtual {p2, v0}, Landroid/view/Window;->setType(I)V

    .line 632
    :goto_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public swipe(IIIII)V
    .locals 2

    .line 1521
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "input swipe "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p4}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p5}, Lcom/framework/starlib/view/FloatLayout;->CStr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    return-void
.end method

.method public tap(II)V
    .locals 0

    .line 1515
    invoke-virtual {p0, p1, p2}, Lcom/framework/starlib/view/FloatLayout;->TouchDown(II)V

    .line 1516
    invoke-virtual {p0}, Lcom/framework/starlib/view/FloatLayout;->TouchUp()V

    return-void
.end method

.method public touchMove(II)V
    .locals 26

    move-object/from16 v0, p0

    move/from16 v1, p1

    int-to-double v1, v1

    .line 1414
    iget v3, v0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownX:I

    int-to-double v3, v3

    sub-double v3, v1, v3

    const-wide/high16 v5, 0x4024000000000000L    # 10.0

    div-double/2addr v3, v5

    move/from16 v7, p2

    int-to-double v7, v7

    .line 1415
    iget v9, v0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownY:I

    int-to-double v9, v9

    sub-double v9, v7, v9

    div-double/2addr v9, v5

    .line 1419
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "sendevent "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " 3 47 0\n"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1420
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " 3 53 "

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownX:I

    int-to-double v14, v14

    move-wide/from16 p1, v7

    iget v7, v0, Lcom/framework/starlib/view/FloatLayout;->XMax:I

    int-to-double v7, v7

    move-wide/from16 v16, v1

    iget v1, v0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeX:I

    int-to-double v1, v1

    div-double/2addr v7, v1

    mul-double v14, v14, v7

    double-to-int v1, v14

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/framework/starlib/view/FloatLayout;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1421
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " 3 54 "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownY:I

    int-to-double v13, v8

    iget v8, v0, Lcom/framework/starlib/view/FloatLayout;->YMax:I

    move-object/from16 v18, v5

    move-object v15, v6

    int-to-double v5, v8

    iget v8, v0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeY:I

    move-wide/from16 v19, v9

    int-to-double v8, v8

    div-double/2addr v5, v8

    mul-double v13, v13, v5

    double-to-int v5, v13

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/framework/starlib/view/FloatLayout;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1422
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " 0 0 0\n"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1424
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ExecuteStr1="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/framework/starlib/view/FloatLayout;->TracePrint(Ljava/lang/String;)V

    .line 1425
    invoke-virtual {v0, v6}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 1427
    invoke-virtual {v0, v3, v4}, Lcom/framework/starlib/view/FloatLayout;->Abs(D)D

    move-result-wide v6

    const/4 v8, 0x0

    const-wide/high16 v9, 0x4034000000000000L    # 20.0

    cmpl-double v13, v6, v9

    if-gtz v13, :cond_2

    move-wide/from16 v6, v19

    invoke-virtual {v0, v6, v7}, Lcom/framework/starlib/view/FloatLayout;->Abs(D)D

    move-result-wide v13

    cmpl-double v19, v13, v9

    if-lez v19, :cond_0

    goto/16 :goto_1

    :cond_0
    :goto_0
    const/16 v9, 0xa

    if-ge v8, v9, :cond_1

    .line 1442
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object v13, v15

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1443
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v14, v18

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownX:I

    int-to-double v14, v9

    move-object/from16 v19, v12

    move-object/from16 v20, v13

    int-to-double v12, v8

    mul-double v21, v3, v12

    add-double v14, v14, v21

    iget v9, v0, Lcom/framework/starlib/view/FloatLayout;->XMax:I

    move-wide/from16 v21, v3

    int-to-double v3, v9

    iget v9, v0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeX:I

    move/from16 v23, v8

    int-to-double v8, v9

    div-double/2addr v3, v8

    mul-double v14, v14, v3

    double-to-int v3, v14

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/framework/starlib/view/FloatLayout;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1444
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownY:I

    int-to-double v8, v3

    mul-double v12, v12, v6

    add-double/2addr v8, v12

    iget v3, v0, Lcom/framework/starlib/view/FloatLayout;->YMax:I

    int-to-double v12, v3

    iget v3, v0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeY:I

    int-to-double v14, v3

    div-double/2addr v12, v14

    mul-double v8, v8, v12

    double-to-int v3, v8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/framework/starlib/view/FloatLayout;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1445
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1446
    invoke-virtual {v0, v3}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 1447
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ExecuteStr3="

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/framework/starlib/view/FloatLayout;->TracePrint(Ljava/lang/String;)V

    add-int/lit8 v8, v23, 0x1

    move-object/from16 v12, v19

    move-object/from16 v15, v20

    move-wide/from16 v3, v21

    goto/16 :goto_0

    :cond_1
    move-object v3, v5

    move-object/from16 v19, v12

    move-object/from16 v20, v15

    goto/16 :goto_3

    :cond_2
    :goto_1
    move-object/from16 v19, v12

    move-object/from16 v20, v15

    .line 1428
    iget v3, v0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownX:I

    int-to-double v3, v3

    sub-double v3, v16, v3

    div-double/2addr v3, v9

    .line 1429
    iget v6, v0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownY:I

    int-to-double v6, v6

    sub-double v6, p1, v6

    div-double/2addr v6, v9

    :goto_2
    const/16 v9, 0x14

    if-ge v8, v9, :cond_3

    .line 1432
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v10, v20

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v12, v19

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1433
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, v18

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownX:I

    int-to-double v14, v14

    int-to-double v9, v8

    mul-double v21, v3, v9

    add-double v14, v14, v21

    move-wide/from16 v21, v3

    iget v3, v0, Lcom/framework/starlib/view/FloatLayout;->XMax:I

    int-to-double v3, v3

    iget v12, v0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeX:I

    move-object/from16 v23, v5

    move-wide/from16 v24, v6

    int-to-double v5, v12

    div-double/2addr v3, v5

    mul-double v14, v14, v3

    double-to-int v3, v14

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/framework/starlib/view/FloatLayout;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1434
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/framework/starlib/view/FloatLayout;->RecordTouchDownY:I

    int-to-double v5, v3

    mul-double v9, v9, v24

    add-double/2addr v5, v9

    iget v3, v0, Lcom/framework/starlib/view/FloatLayout;->YMax:I

    int-to-double v9, v3

    iget v3, v0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeY:I

    int-to-double v12, v3

    div-double/2addr v9, v12

    mul-double v5, v5, v9

    double-to-int v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/framework/starlib/view/FloatLayout;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1435
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v23

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1436
    invoke-virtual {v0, v4}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 1437
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ExecuteStr2="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/framework/starlib/view/FloatLayout;->TracePrint(Ljava/lang/String;)V

    add-int/lit8 v8, v8, 0x1

    move-object v5, v3

    move-wide/from16 v3, v21

    move-wide/from16 v6, v24

    goto/16 :goto_2

    :cond_3
    move-object v3, v5

    .line 1455
    :goto_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, v20

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v19

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1456
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, v18

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/framework/starlib/view/FloatLayout;->XMax:I

    int-to-double v6, v4

    iget v4, v0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeX:I

    int-to-double v8, v4

    div-double/2addr v6, v8

    mul-double v6, v6, v16

    double-to-int v4, v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/framework/starlib/view/FloatLayout;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1457
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/framework/starlib/view/FloatLayout;->YMax:I

    int-to-double v6, v2

    iget v2, v0, Lcom/framework/starlib/view/FloatLayout;->ScreenSizeY:I

    int-to-double v8, v2

    div-double/2addr v6, v8

    mul-double v7, p1, v6

    double-to-int v2, v7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/framework/starlib/view/FloatLayout;->CSTR(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1458
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/framework/starlib/view/FloatLayout;->InputEventNum:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1459
    invoke-virtual {v0, v1}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    return-void
.end method
