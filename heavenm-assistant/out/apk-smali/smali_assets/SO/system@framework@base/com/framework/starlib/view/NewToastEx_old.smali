.class public Lcom/framework/starlib/view/NewToastEx_old;
.super Ljava/lang/Object;
.source "NewToastEx_old.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;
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

.field private mToastTimer:Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;

.field private mWindowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->TimerNowIndex:I

    const-wide/16 v1, 0x0

    .line 33
    iput-wide v1, p0, Lcom/framework/starlib/view/NewToastEx_old;->StopShowTime:J

    .line 36
    iput-boolean v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->isViewAdded:Z

    const-string v0, "window"

    .line 39
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mWindowManager:Landroid/view/WindowManager;

    const-string v0, "[+]NewToastEx"

    .line 42
    invoke-static {v0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "layout_inflater"

    .line 43
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 44
    sget v1, Lcom/framework/starlib/R$layout;->statusbarviewsystem:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->Page_StatusBar:Landroid/view/View;

    .line 47
    sget v1, Lcom/framework/starlib/R$id;->statusBarsystem:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 48
    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/16 v2, 0xb4

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v1, 0x4

    .line 49
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextAlignment(I)V

    const-string v2, ""

    .line 50
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    iput-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToast:Landroid/widget/TextView;

    .line 53
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mTimer:Ljava/util/Timer;

    .line 54
    invoke-direct {p0, p1}, Lcom/framework/starlib/view/NewToastEx_old;->setupLayoutParams(Landroid/content/Context;)V

    .line 55
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x22

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->Page_StatusBar:Landroid/view/View;

    iget-object v2, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 59
    iput-boolean p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->isViewAdded:Z

    .line 60
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToast:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private setupLayoutParams(Landroid/content/Context;)V
    .locals 4

    .line 65
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    .line 66
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 67
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 68
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 69
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x1030004

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 70
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x7f6

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_0

    .line 71
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 72
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v2, :cond_1

    .line 73
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 74
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_2

    .line 75
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 77
    :cond_2
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d5

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 80
    :goto_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x98

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 81
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "Toast"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 82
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

    .line 83
    :cond_3
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    :goto_1
    iput v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mGravity:I

    .line 84
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "toast_y_offset"

    const-string v2, "dimen"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_4

    const/16 v0, 0x258

    .line 90
    :cond_4
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->mOffsetY:I

    return-void
.end method


# virtual methods
.method public TickCount()J
    .locals 2

    .line 199
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public declared-synchronized hide()V
    .locals 2

    monitor-enter p0

    .line 98
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    .line 100
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToast:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 101
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 102
    new-instance v1, Lcom/framework/starlib/view/-$$Lambda$NewToastEx_old$gU0l7s81tZBJqWO7j-t3qsMs4l4;

    invoke-direct {v1, p0}, Lcom/framework/starlib/view/-$$Lambda$NewToastEx_old$gU0l7s81tZBJqWO7j-t3qsMs4l4;-><init>(Lcom/framework/starlib/view/NewToastEx_old;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 115
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToast:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 116
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 117
    new-instance v1, Lcom/framework/starlib/view/-$$Lambda$NewToastEx_old$KkzGaPrPpJCvc4Sh_3YRBGnDBek;

    invoke-direct {v1, p0}, Lcom/framework/starlib/view/-$$Lambda$NewToastEx_old$KkzGaPrPpJCvc4Sh_3YRBGnDBek;-><init>(Lcom/framework/starlib/view/NewToastEx_old;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 127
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

.method public synthetic lambda$hide$0$NewToastEx_old()V
    .locals 3

    .line 104
    :try_start_0
    iget-boolean v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->isViewAdded:Z

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx_old;->Page_StatusBar:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 106
    iput-boolean v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->isViewAdded:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[+]hide Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[+]NewToastEx_old"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public synthetic lambda$hide$1$NewToastEx_old()V
    .locals 2

    .line 119
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToast:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 120
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToast:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToast:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public declared-synchronized show(Ljava/lang/CharSequence;I)V
    .locals 6

    monitor-enter p0

    .line 207
    :try_start_0
    iget v3, p0, Lcom/framework/starlib/view/NewToastEx_old;->mGravity:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/framework/starlib/view/NewToastEx_old;->show(Ljava/lang/CharSequence;IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 208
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

    .line 203
    :try_start_0
    invoke-virtual/range {v0 .. v5}, Lcom/framework/starlib/view/NewToastEx_old;->show(Ljava/lang/CharSequence;IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 204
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

    .line 130
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 131
    iget v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mGravity:I

    const/4 v1, 0x0

    if-ne p3, v0, :cond_0

    .line 132
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 133
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p4, p0, Lcom/framework/starlib/view/NewToastEx_old;->mOffsetY:I

    iput p4, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_0

    .line 135
    :cond_0
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p4, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 136
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p5, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 139
    :goto_0
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToastTimer:Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p4, 0x22

    const/4 p5, 0x1

    if-eqz p3, :cond_3

    .line 141
    :try_start_1
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToast:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, p4, :cond_2

    .line 143
    iget-boolean p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->isViewAdded:Z

    if-nez p1, :cond_1

    .line 144
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->Page_StatusBar:Landroid/view/View;

    iget-object p4, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    iput-boolean p5, p0, Lcom/framework/starlib/view/NewToastEx_old;->isViewAdded:Z

    goto :goto_1

    .line 147
    :cond_1
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->Page_StatusBar:Landroid/view/View;

    iget-object p4, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p4}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 150
    :cond_2
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->Page_StatusBar:Landroid/view/View;

    iget-object p4, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p4}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    :goto_1
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToast:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3

    :catch_0
    nop

    goto :goto_3

    .line 158
    :cond_3
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToast:Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    const/16 v0, 0xb4

    invoke-virtual {p3, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 159
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToast:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, p4, :cond_5

    .line 161
    iget-boolean p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->isViewAdded:Z

    if-nez p1, :cond_4

    .line 162
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->Page_StatusBar:Landroid/view/View;

    iget-object p4, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    iput-boolean p5, p0, Lcom/framework/starlib/view/NewToastEx_old;->isViewAdded:Z

    goto :goto_2

    .line 165
    :cond_4
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->Page_StatusBar:Landroid/view/View;

    iget-object p4, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p4}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 168
    :cond_5
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->Page_StatusBar:Landroid/view/View;

    iget-object p4, p0, Lcom/framework/starlib/view/NewToastEx_old;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p4}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    :goto_2
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToast:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_3
    const/16 p1, 0x7d0

    if-gez p2, :cond_6

    const p2, 0x7fffffff

    .line 180
    :try_start_2
    invoke-virtual {p0}, Lcom/framework/starlib/view/NewToastEx_old;->TickCount()J

    move-result-wide p3

    const-wide/32 v2, 0x7fffffff

    add-long/2addr p3, v2

    iput-wide p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->StopShowTime:J

    goto :goto_4

    :cond_6
    if-ltz p2, :cond_7

    if-gt p2, p1, :cond_7

    .line 183
    invoke-virtual {p0}, Lcom/framework/starlib/view/NewToastEx_old;->TickCount()J

    move-result-wide p2

    int-to-long v2, p1

    add-long/2addr p2, v2

    iput-wide p2, p0, Lcom/framework/starlib/view/NewToastEx_old;->StopShowTime:J

    const/16 p2, 0x7d0

    goto :goto_4

    .line 185
    :cond_7
    invoke-virtual {p0}, Lcom/framework/starlib/view/NewToastEx_old;->TickCount()J

    move-result-wide p3

    int-to-long v2, p2

    add-long/2addr p3, v2

    iput-wide p3, p0, Lcom/framework/starlib/view/NewToastEx_old;->StopShowTime:J

    .line 188
    :goto_4
    iget p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->TimerNowIndex:I

    add-int/2addr p1, p5

    iput p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->TimerNowIndex:I

    const/16 p3, 0x2710

    if-le p1, p3, :cond_8

    .line 190
    iput v1, p0, Lcom/framework/starlib/view/NewToastEx_old;->TimerNowIndex:I

    .line 193
    :cond_8
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToastTimer:Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;

    if-nez p1, :cond_9

    .line 194
    new-instance v1, Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;

    const/4 p1, 0x0

    invoke-direct {v1, p0, p0, p1}, Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;-><init>(Lcom/framework/starlib/view/NewToastEx_old;Lcom/framework/starlib/view/NewToastEx_old;Lcom/framework/starlib/view/NewToastEx_old$1;)V

    iput-object v1, p0, Lcom/framework/starlib/view/NewToastEx_old;->mToastTimer:Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;

    .line 195
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old;->mTimer:Ljava/util/Timer;

    int-to-long v2, p2

    const-wide/16 v4, 0x7d0

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 197
    :cond_9
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
