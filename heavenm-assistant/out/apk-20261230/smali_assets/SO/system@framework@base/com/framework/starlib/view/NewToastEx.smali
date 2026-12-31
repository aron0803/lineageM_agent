.class public Lcom/framework/starlib/view/NewToastEx;
.super Ljava/lang/Object;
.source "NewToastEx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/framework/starlib/view/NewToastEx$ToastTimer;
    }
.end annotation


# instance fields
.field private Page_StatusBar:Landroid/view/View;

.field public StopShowTime:J

.field public TimerNowIndex:I

.field private isViewAdded:Z

.field private mGravity:I

.field private mLayoutParams:Landroid/view/WindowManager$LayoutParams;

.field private mOffsetY:I

.field private mTimer:Ljava/util/Timer;

.field private mToast:Landroid/widget/TextView;

.field private mToastTimer:Lcom/framework/starlib/view/NewToastEx$ToastTimer;

.field private mWindowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mToastTimer:Lcom/framework/starlib/view/NewToastEx$ToastTimer;

    const-wide/16 v1, 0x0

    .line 33
    iput-wide v1, p0, Lcom/framework/starlib/view/NewToastEx;->StopShowTime:J

    const/4 v1, 0x0

    .line 34
    iput v1, p0, Lcom/framework/starlib/view/NewToastEx;->TimerNowIndex:I

    .line 37
    iput-boolean v1, p0, Lcom/framework/starlib/view/NewToastEx;->isViewAdded:Z

    const-string v1, "window"

    .line 40
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iput-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->mWindowManager:Landroid/view/WindowManager;

    const-string v1, "[+]NewToastEx"

    .line 43
    invoke-static {v1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "layout_inflater"

    .line 44
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/LayoutInflater;

    .line 45
    sget v2, Lcom/framework/starlib/R$layout;->statusbarview:I

    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->Page_StatusBar:Landroid/view/View;

    .line 48
    sget v1, Lcom/framework/starlib/R$id;->statusBar:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 49
    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/16 v2, 0x3c

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v1, 0x2

    .line 50
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextAlignment(I)V

    const-string v1, ""

    .line 51
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    iput-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    .line 60
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mTimer:Ljava/util/Timer;

    .line 61
    invoke-direct {p0, p1}, Lcom/framework/starlib/view/NewToastEx;->setupLayoutParams(Landroid/content/Context;)V

    .line 62
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x22

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 65
    :cond_0
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->Page_StatusBar:Landroid/view/View;

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 66
    iput-boolean p1, p0, Lcom/framework/starlib/view/NewToastEx;->isViewAdded:Z

    .line 67
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private setupLayoutParams(Landroid/content/Context;)V
    .locals 4

    .line 74
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    .line 75
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 76
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 77
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 78
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x1030004

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 79
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x7f6

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_0

    .line 80
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 81
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v2, :cond_1

    .line 82
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 83
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_2

    .line 84
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 86
    :cond_2
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d5

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 89
    :goto_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x98

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 90
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "Toast"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 91
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "config_toastDefaultGravity"

    const-string v2, "Integer"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    const/16 v0, 0x51

    goto :goto_1

    .line 92
    :cond_3
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    :goto_1
    iput v0, p0, Lcom/framework/starlib/view/NewToastEx;->mGravity:I

    .line 93
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "toast_y_offset"

    const-string v2, "dimen"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_4

    const/16 v0, 0x258

    .line 99
    :cond_4
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/framework/starlib/view/NewToastEx;->mOffsetY:I

    return-void
.end method


# virtual methods
.method public StopTimer()V
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 109
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 110
    new-instance v1, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$bXAJdo8Cjm5XaKyugtZLmv3gnQ8;

    invoke-direct {v1, p0}, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$bXAJdo8Cjm5XaKyugtZLmv3gnQ8;-><init>(Lcom/framework/starlib/view/NewToastEx;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 124
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mToastTimer:Lcom/framework/starlib/view/NewToastEx$ToastTimer;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 125
    invoke-virtual {v0}, Lcom/framework/starlib/view/NewToastEx$ToastTimer;->cancel()Z

    .line 126
    iput-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->mToastTimer:Lcom/framework/starlib/view/NewToastEx$ToastTimer;

    .line 128
    :cond_1
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mTimer:Ljava/util/Timer;

    if-eqz v0, :cond_2

    .line 129
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 130
    iput-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->mTimer:Ljava/util/Timer;

    :cond_2
    return-void
.end method

.method public TickCount()J
    .locals 2

    .line 335
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public declared-synchronized hide()V
    .locals 2

    monitor-enter p0

    .line 136
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    .line 138
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 139
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 140
    new-instance v1, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$ifuICD8EXI2YcVhMT0FJhj7UODE;

    invoke-direct {v1, p0}, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$ifuICD8EXI2YcVhMT0FJhj7UODE;-><init>(Lcom/framework/starlib/view/NewToastEx;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 152
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 154
    :try_start_1
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 155
    new-instance v1, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$e1xHDfdmzfMxstHsQGCSN-0rxWw;

    invoke-direct {v1, p0}, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$e1xHDfdmzfMxstHsQGCSN-0rxWw;-><init>(Lcom/framework/starlib/view/NewToastEx;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 165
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

.method public synthetic lambda$StopTimer$0$NewToastEx()V
    .locals 3

    .line 112
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 113
    iget-boolean v0, p0, Lcom/framework/starlib/view/NewToastEx;->isViewAdded:Z

    if-eqz v0, :cond_0

    .line 114
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->Page_StatusBar:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 115
    iput-boolean v0, p0, Lcom/framework/starlib/view/NewToastEx;->isViewAdded:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[+]StopTimer Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[+]NewToastEx"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public synthetic lambda$hide$1$NewToastEx()V
    .locals 3

    .line 142
    :try_start_0
    iget-boolean v0, p0, Lcom/framework/starlib/view/NewToastEx;->isViewAdded:Z

    if-eqz v0, :cond_0

    .line 143
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->Page_StatusBar:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 144
    iput-boolean v0, p0, Lcom/framework/starlib/view/NewToastEx;->isViewAdded:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 147
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[+]hide Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[+]NewToastEx"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public synthetic lambda$hide$2$NewToastEx()V
    .locals 2

    .line 157
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 158
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public synthetic lambda$show$3$NewToastEx(Ljava/lang/CharSequence;)V
    .locals 4

    .line 230
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 231
    invoke-virtual {p0}, Lcom/framework/starlib/view/NewToastEx;->TickCount()J

    move-result-wide v0

    const-wide/16 v2, 0x1f4

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/framework/starlib/view/NewToastEx;->StopShowTime:J

    cmp-long p1, v0, v2

    if-ltz p1, :cond_2

    .line 232
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x22

    if-lt p1, v0, :cond_1

    .line 233
    iget-boolean p1, p0, Lcom/framework/starlib/view/NewToastEx;->isViewAdded:Z

    if-nez p1, :cond_0

    .line 234
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->Page_StatusBar:Landroid/view/View;

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 235
    iput-boolean p1, p0, Lcom/framework/starlib/view/NewToastEx;->isViewAdded:Z

    goto :goto_0

    .line 237
    :cond_0
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->Page_StatusBar:Landroid/view/View;

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 240
    :cond_1
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->Page_StatusBar:Landroid/view/View;

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    :goto_0
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return-void
.end method

.method public synthetic lambda$show$4$NewToastEx(Ljava/lang/CharSequence;)V
    .locals 3

    .line 272
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 273
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_1

    .line 274
    iget-boolean v0, p0, Lcom/framework/starlib/view/NewToastEx;->isViewAdded:Z

    if-nez v0, :cond_0

    .line 275
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->Page_StatusBar:Landroid/view/View;

    iget-object v2, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    .line 276
    iput-boolean v0, p0, Lcom/framework/starlib/view/NewToastEx;->isViewAdded:Z

    goto :goto_0

    .line 278
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->Page_StatusBar:Landroid/view/View;

    iget-object v2, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 281
    :cond_1
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->Page_StatusBar:Landroid/view/View;

    iget-object v2, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 283
    :goto_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 284
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 286
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[+]Exception Catched:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "[+]mToast"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public declared-synchronized show(Ljava/lang/CharSequence;I)V
    .locals 6

    monitor-enter p0

    .line 331
    :try_start_0
    iget v3, p0, Lcom/framework/starlib/view/NewToastEx;->mGravity:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/framework/starlib/view/NewToastEx;->show(Ljava/lang/CharSequence;IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 332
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

    .line 327
    :try_start_0
    invoke-virtual/range {v0 .. v5}, Lcom/framework/starlib/view/NewToastEx;->show(Ljava/lang/CharSequence;IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 328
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

    const/4 v0, 0x0

    .line 168
    :try_start_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 170
    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v2, 0x1

    if-eq v1, p3, :cond_0

    .line 171
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 174
    :cond_0
    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p3, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 175
    iget v1, p0, Lcom/framework/starlib/view/NewToastEx;->mGravity:I

    if-ne p3, v1, :cond_3

    .line 177
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p3, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    if-nez p3, :cond_1

    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p3, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    iget p4, p0, Lcom/framework/starlib/view/NewToastEx;->mOffsetY:I

    if-eq p3, p4, :cond_2

    .line 178
    :cond_1
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 181
    :cond_2
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v0, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 182
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p4, p0, Lcom/framework/starlib/view/NewToastEx;->mOffsetY:I

    iput p4, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_0

    .line 184
    :cond_3
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p3, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    if-ne p3, p4, :cond_4

    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p3, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    if-eq p3, p5, :cond_5

    .line 185
    :cond_4
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 187
    :cond_5
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p4, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 188
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p5, p3, Landroid/view/WindowManager$LayoutParams;->y:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    :goto_0
    :try_start_1
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx;->mToast:Landroid/widget/TextView;

    if-eqz p3, :cond_7

    .line 203
    invoke-virtual {p0}, Lcom/framework/starlib/view/NewToastEx;->TickCount()J

    move-result-wide p3

    iget-wide v3, p0, Lcom/framework/starlib/view/NewToastEx;->StopShowTime:J

    cmp-long p5, p3, v3

    if-gez p5, :cond_6

    .line 207
    new-instance p3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p4

    invoke-direct {p3, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 208
    new-instance p4, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$QU9rymAra6UWz-mWF9z5MdSPKKI;

    invoke-direct {p4, p0, p1}, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$QU9rymAra6UWz-mWF9z5MdSPKKI;-><init>(Lcom/framework/starlib/view/NewToastEx;Ljava/lang/CharSequence;)V

    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    :catch_0
    nop

    goto :goto_1

    .line 253
    :cond_6
    new-instance p3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p4

    invoke-direct {p3, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 254
    new-instance p4, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$bYBxdeqlD6ttGDNHsEkkPCG4Rpc;

    invoke-direct {p4, p0, p1}, Lcom/framework/starlib/view/-$$Lambda$NewToastEx$bYBxdeqlD6ttGDNHsEkkPCG4Rpc;-><init>(Lcom/framework/starlib/view/NewToastEx;Ljava/lang/CharSequence;)V

    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_7
    :goto_1
    if-gez p2, :cond_8

    .line 304
    :try_start_2
    invoke-virtual {p0}, Lcom/framework/starlib/view/NewToastEx;->TickCount()J

    move-result-wide p1

    const-wide/32 p3, 0x7fffffff

    add-long/2addr p1, p3

    iput-wide p1, p0, Lcom/framework/starlib/view/NewToastEx;->StopShowTime:J

    goto :goto_2

    :cond_8
    if-ltz p2, :cond_9

    const/16 p1, 0x7d0

    if-gt p2, p1, :cond_9

    .line 307
    invoke-virtual {p0}, Lcom/framework/starlib/view/NewToastEx;->TickCount()J

    move-result-wide p2

    int-to-long p4, p1

    add-long/2addr p2, p4

    iput-wide p2, p0, Lcom/framework/starlib/view/NewToastEx;->StopShowTime:J

    goto :goto_2

    .line 309
    :cond_9
    invoke-virtual {p0}, Lcom/framework/starlib/view/NewToastEx;->TickCount()J

    move-result-wide p3

    int-to-long p1, p2

    add-long/2addr p3, p1

    iput-wide p3, p0, Lcom/framework/starlib/view/NewToastEx;->StopShowTime:J

    .line 312
    :goto_2
    iget p1, p0, Lcom/framework/starlib/view/NewToastEx;->TimerNowIndex:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/framework/starlib/view/NewToastEx;->TimerNowIndex:I

    const/16 p2, 0x2710

    if-le p1, p2, :cond_a

    .line 314
    iput v0, p0, Lcom/framework/starlib/view/NewToastEx;->TimerNowIndex:I

    .line 318
    :cond_a
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx;->mToastTimer:Lcom/framework/starlib/view/NewToastEx$ToastTimer;

    if-nez p1, :cond_b

    .line 319
    new-instance v1, Lcom/framework/starlib/view/NewToastEx$ToastTimer;

    const/4 p1, 0x0

    invoke-direct {v1, p0, p0, p1}, Lcom/framework/starlib/view/NewToastEx$ToastTimer;-><init>(Lcom/framework/starlib/view/NewToastEx;Lcom/framework/starlib/view/NewToastEx;Lcom/framework/starlib/view/NewToastEx$1;)V

    iput-object v1, p0, Lcom/framework/starlib/view/NewToastEx;->mToastTimer:Lcom/framework/starlib/view/NewToastEx$ToastTimer;

    .line 320
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx;->mTimer:Ljava/util/Timer;

    const-wide/16 v2, 0xc8

    const-wide/16 v4, 0xc8

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 324
    :cond_b
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
