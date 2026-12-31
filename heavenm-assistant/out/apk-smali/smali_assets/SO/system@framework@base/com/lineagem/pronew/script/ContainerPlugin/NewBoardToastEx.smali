.class public Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;
.super Ljava/lang/Object;
.source "NewBoardToastEx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;
    }
.end annotation


# instance fields
.field private Page_BoardStatusBar:Landroid/view/View;

.field public StopShowTime:J

.field private TimerNowIndex:I

.field private isViewAdded:Z

.field private mGravity:I

.field private mLayoutParams:Landroid/view/WindowManager$LayoutParams;

.field private mOffsetY:I

.field private mTimer:Ljava/util/Timer;

.field private mToast:Landroid/widget/TextView;

.field private mToastTimer:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;

.field private mWindowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->TimerNowIndex:I

    const-wide/16 v1, 0x0

    .line 35
    iput-wide v1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->StopShowTime:J

    .line 36
    iput-boolean v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->isViewAdded:Z

    const-string v0, "OyQ5DA4D"

    .line 39
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mWindowManager:Landroid/view/WindowManager;

    const-string v0, "F2YKJgQDFgcENhE3BAgdE3dI"

    .line 42
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "ICwuBxQACwELIhkCHwwc"

    .line 43
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const v1, 0x7f0a0057

    const/4 v2, 0x0

    .line 44
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->Page_BoardStatusBar:Landroid/view/View;

    const v1, 0x7f0800b6

    .line 47
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 48
    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/16 v2, 0x64

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v1, 0x2

    .line 49
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextAlignment(I)V

    const-string v1, ""

    .line 50
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    iput-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToast:Landroid/widget/TextView;

    .line 53
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mTimer:Ljava/util/Timer;

    .line 54
    invoke-direct {p0, p1}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->setupLayoutParams(Landroid/content/Context;)V

    .line 55
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x22

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->Page_BoardStatusBar:Landroid/view/View;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 59
    iput-boolean p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->isViewAdded:Z

    .line 60
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToast:Landroid/widget/TextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method static synthetic access$100(Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;)I
    .locals 0

    .line 25
    iget p0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->TimerNowIndex:I

    return p0
.end method

.method private setupLayoutParams(Landroid/content/Context;)V
    .locals 5

    .line 65
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    .line 66
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 67
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 68
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 69
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 70
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 71
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7f6

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 72
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_1

    .line 73
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 75
    :cond_1
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d5

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 78
    :goto_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x98

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 79
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "GCI2GxU="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 80
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "LyI5DggTCxwKJQYXLwwIBkdcRnY+LCEBFQ0="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "BSMjDQYRJg=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "LSMzGg4dMA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_2

    const/16 v0, 0x51

    goto :goto_1

    .line 81
    :cond_2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    :goto_1
    iput v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mGravity:I

    .line 82
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "OCI2GxUrLTcKIhMQDh0="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "KCQ6DQ8="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    const/16 v0, 0x258

    .line 88
    :cond_3
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mOffsetY:I

    return-void
.end method


# virtual methods
.method public TickCount()J
    .locals 2

    .line 205
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public declared-synchronized hide()V
    .locals 2

    monitor-enter p0

    .line 96
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    .line 98
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToast:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 99
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 100
    new-instance v1, Lcom/lineagem/pronew/script/ContainerPlugin/-$$Lambda$NewBoardToastEx$7DXZ5vwlqzkczaEHTSFTOgBZn0Y;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/script/ContainerPlugin/-$$Lambda$NewBoardToastEx$7DXZ5vwlqzkczaEHTSFTOgBZn0Y;-><init>(Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 113
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToast:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 114
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 115
    new-instance v1, Lcom/lineagem/pronew/script/ContainerPlugin/-$$Lambda$NewBoardToastEx$OTVamDPcGudapvs7yJ_WCiUWYXU;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/script/ContainerPlugin/-$$Lambda$NewBoardToastEx$OTVamDPcGudapvs7yJ_WCiUWYXU;-><init>(Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 123
    :catch_0
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public synthetic lambda$hide$0$NewBoardToastEx()V
    .locals 4

    .line 102
    :try_start_0
    iget-boolean v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->isViewAdded:Z

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->Page_BoardStatusBar:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 104
    iput-boolean v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->isViewAdded:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "F2YKBSMbNRoBEBoCGB0="

    .line 107
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "F2YKAAgQMUggPBYGGx0HCFwK"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public synthetic lambda$hide$1$NewBoardToastEx()V
    .locals 2

    .line 117
    :try_start_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToast:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public declared-synchronized show(Ljava/lang/CharSequence;I)V
    .locals 6

    monitor-enter p0

    .line 213
    :try_start_0
    iget v3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mGravity:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->show(Ljava/lang/CharSequence;IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 214
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized show(Ljava/lang/CharSequence;III)V
    .locals 6

    monitor-enter p0

    const/16 v3, 0x33

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v4, p3

    move v5, p4

    .line 209
    :try_start_0
    invoke-virtual/range {v0 .. v5}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->show(Ljava/lang/CharSequence;IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 210
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized show(Ljava/lang/CharSequence;IIII)V
    .locals 6

    monitor-enter p0

    .line 126
    :try_start_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 127
    iget v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mGravity:I

    const/4 v1, 0x0

    if-ne p3, v0, :cond_0

    .line 128
    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 129
    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p4, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mOffsetY:I

    iput p4, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_0

    .line 131
    :cond_0
    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p4, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 132
    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p5, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 135
    :goto_0
    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToast:Landroid/widget/TextView;

    const/4 p4, 0x1

    if-eqz p3, :cond_6

    .line 136
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->TickCount()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->StopShowTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p3, 0x22

    cmp-long p5, v2, v4

    if-gez p5, :cond_3

    .line 138
    :try_start_1
    iget-object p5, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 140
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, p3, :cond_2

    .line 141
    iget-boolean p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->isViewAdded:Z

    if-nez p1, :cond_1

    .line 142
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->Page_BoardStatusBar:Landroid/view/View;

    iget-object p5, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p5}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    iput-boolean p4, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->isViewAdded:Z

    goto :goto_1

    .line 145
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->Page_BoardStatusBar:Landroid/view/View;

    iget-object p5, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p5}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 148
    :cond_2
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->Page_BoardStatusBar:Landroid/view/View;

    iget-object p5, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p5}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    :goto_1
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_3

    :catch_0
    move-exception p1

    :try_start_2
    const-string p3, "F2YKBUE6MR9FBhoCGQ1OM11RQUV/"

    .line 152
    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "F2YKLRkXMRgRLRoNSyoPE1FYV1V2"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    .line 157
    :cond_3
    :try_start_3
    iget-object p5, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p5}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p5

    const/16 v0, 0x64

    invoke-virtual {p5, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 158
    iget-object p5, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, p3, :cond_5

    .line 161
    iget-boolean p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->isViewAdded:Z

    if-nez p1, :cond_4

    .line 162
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->Page_BoardStatusBar:Landroid/view/View;

    iget-object p5, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p5}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    iput-boolean p4, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->isViewAdded:Z

    goto :goto_2

    .line 165
    :cond_4
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->Page_BoardStatusBar:Landroid/view/View;

    iget-object p5, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p5}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 168
    :cond_5
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->Page_BoardStatusBar:Landroid/view/View;

    iget-object p5, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p5}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    :goto_2
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :catch_1
    move-exception p1

    :try_start_4
    const-string p3, "F2YKBUE6MR9FBhoCGQ1OM11RQUV+"

    .line 172
    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "F2YKLRkXMRgRLRoNSyoPE1FYV1V2"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_3
    if-gez p2, :cond_7

    .line 182
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->TickCount()J

    move-result-wide p1

    const-wide/32 v2, 0x7fffffff

    add-long/2addr p1, v2

    iput-wide p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->StopShowTime:J

    goto :goto_4

    :cond_7
    if-ltz p2, :cond_8

    const/16 p1, 0x7d0

    if-gt p2, p1, :cond_8

    .line 185
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->TickCount()J

    move-result-wide p2

    int-to-long v2, p1

    add-long/2addr p2, v2

    iput-wide p2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->StopShowTime:J

    goto :goto_4

    .line 187
    :cond_8
    invoke-virtual {p0}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->TickCount()J

    move-result-wide v2

    int-to-long p1, p2

    add-long/2addr v2, p1

    iput-wide v2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->StopShowTime:J

    .line 191
    :goto_4
    iget p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->TimerNowIndex:I

    add-int/2addr p1, p4

    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->TimerNowIndex:I

    const/16 p2, 0x2710

    if-le p1, p2, :cond_9

    .line 193
    iput v1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->TimerNowIndex:I

    .line 198
    :cond_9
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToastTimer:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;

    if-nez p1, :cond_a

    .line 199
    new-instance v1, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;

    const/4 p1, 0x0

    invoke-direct {v1, p0, p0, p1}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;-><init>(Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$1;)V

    iput-object v1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mToastTimer:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;

    .line 200
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->mTimer:Ljava/util/Timer;

    const-wide/16 v2, 0x12c

    const-wide/16 v4, 0x12c

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 202
    :cond_a
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
