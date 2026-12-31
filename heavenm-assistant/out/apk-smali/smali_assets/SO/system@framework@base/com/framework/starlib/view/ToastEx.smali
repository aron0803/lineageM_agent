.class public Lcom/framework/starlib/view/ToastEx;
.super Ljava/lang/Object;
.source "ToastEx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/framework/starlib/view/ToastEx$ToastTimer;
    }
.end annotation


# instance fields
.field private mGravity:I

.field private mLayoutParams:Landroid/view/WindowManager$LayoutParams;

.field private mOffsetY:I

.field private mTimer:Ljava/util/Timer;

.field private mToast:Landroid/widget/Toast;

.field private mToastTimer:Lcom/framework/starlib/view/ToastEx$ToastTimer;

.field private mWindowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "window"

    .line 26
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mWindowManager:Landroid/view/WindowManager;

    const-string v0, ""

    const/4 v1, 0x0

    .line 27
    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mToast:Landroid/widget/Toast;

    .line 28
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mTimer:Ljava/util/Timer;

    .line 29
    invoke-direct {p0, p1}, Lcom/framework/starlib/view/ToastEx;->setupLayoutParams(Landroid/content/Context;)V

    return-void
.end method

.method private setupLayoutParams(Landroid/content/Context;)V
    .locals 4

    .line 33
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    .line 34
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 35
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 36
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 37
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x1030004

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 38
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x7f6

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_0

    .line 39
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 40
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v2, :cond_1

    .line 41
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 42
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_2

    .line 43
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 45
    :cond_2
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d5

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 48
    :goto_0
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x98

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 49
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "Toast"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 50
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

    .line 51
    :cond_3
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    :goto_1
    iput v0, p0, Lcom/framework/starlib/view/ToastEx;->mGravity:I

    .line 52
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "toast_y_offset"

    const-string v2, "dimen"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_4

    const/16 v0, 0x258

    .line 58
    :cond_4
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/framework/starlib/view/ToastEx;->mOffsetY:I

    return-void
.end method


# virtual methods
.method public declared-synchronized hide()V
    .locals 2

    monitor-enter p0

    .line 66
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mToastTimer:Lcom/framework/starlib/view/ToastEx$ToastTimer;

    invoke-virtual {v0}, Lcom/framework/starlib/view/ToastEx$ToastTimer;->cancel()Z

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mToastTimer:Lcom/framework/starlib/view/ToastEx$ToastTimer;

    .line 68
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 69
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/framework/starlib/view/ToastEx;->mToast:Landroid/widget/Toast;

    invoke-virtual {v1}, Landroid/widget/Toast;->getView()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0, p1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public declared-synchronized show(Ljava/lang/CharSequence;I)V
    .locals 6

    monitor-enter p0

    .line 108
    :try_start_0
    iget v3, p0, Lcom/framework/starlib/view/ToastEx;->mGravity:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/framework/starlib/view/ToastEx;->show(Ljava/lang/CharSequence;IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 109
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

    .line 104
    :try_start_0
    invoke-virtual/range {v0 .. v5}, Lcom/framework/starlib/view/ToastEx;->show(Ljava/lang/CharSequence;IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 105
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized show(Ljava/lang/CharSequence;IIII)V
    .locals 1

    monitor-enter p0

    .line 75
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 76
    iget v0, p0, Lcom/framework/starlib/view/ToastEx;->mGravity:I

    if-ne p3, v0, :cond_0

    .line 77
    iget-object p3, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 p4, 0x0

    iput p4, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 78
    iget-object p3, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p4, p0, Lcom/framework/starlib/view/ToastEx;->mOffsetY:I

    iput p4, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_0

    .line 80
    :cond_0
    iget-object p3, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p4, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 81
    iget-object p3, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p5, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 84
    :goto_0
    iget-object p3, p0, Lcom/framework/starlib/view/ToastEx;->mToastTimer:Lcom/framework/starlib/view/ToastEx$ToastTimer;

    const/4 p4, 0x0

    if-eqz p3, :cond_1

    .line 85
    iget-object p3, p0, Lcom/framework/starlib/view/ToastEx;->mToastTimer:Lcom/framework/starlib/view/ToastEx$ToastTimer;

    invoke-virtual {p3}, Lcom/framework/starlib/view/ToastEx$ToastTimer;->cancel()Z

    .line 86
    iput-object p4, p0, Lcom/framework/starlib/view/ToastEx;->mToastTimer:Lcom/framework/starlib/view/ToastEx$ToastTimer;

    .line 87
    iget-object p3, p0, Lcom/framework/starlib/view/ToastEx;->mToast:Landroid/widget/Toast;

    invoke-virtual {p3, p1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 89
    :cond_1
    iget-object p3, p0, Lcom/framework/starlib/view/ToastEx;->mToast:Landroid/widget/Toast;

    invoke-virtual {p3, p1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    .line 90
    iget-object p1, p0, Lcom/framework/starlib/view/ToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/framework/starlib/view/ToastEx;->mToast:Landroid/widget/Toast;

    invoke-virtual {p3}, Landroid/widget/Toast;->getView()Landroid/view/View;

    move-result-object p3

    iget-object p5, p0, Lcom/framework/starlib/view/ToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p5}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    :goto_1
    new-instance p1, Lcom/framework/starlib/view/ToastEx$ToastTimer;

    invoke-direct {p1, p0, p0, p4}, Lcom/framework/starlib/view/ToastEx$ToastTimer;-><init>(Lcom/framework/starlib/view/ToastEx;Lcom/framework/starlib/view/ToastEx;Lcom/framework/starlib/view/ToastEx$1;)V

    iput-object p1, p0, Lcom/framework/starlib/view/ToastEx;->mToastTimer:Lcom/framework/starlib/view/ToastEx$ToastTimer;

    const/16 p1, 0x7d0

    if-gez p2, :cond_2

    const p2, 0x7fffffff

    goto :goto_2

    :cond_2
    if-ltz p2, :cond_3

    if-ge p2, p1, :cond_3

    const/16 p2, 0x7d0

    .line 100
    :cond_3
    :goto_2
    iget-object p1, p0, Lcom/framework/starlib/view/ToastEx;->mTimer:Ljava/util/Timer;

    iget-object p3, p0, Lcom/framework/starlib/view/ToastEx;->mToastTimer:Lcom/framework/starlib/view/ToastEx$ToastTimer;

    int-to-long p4, p2

    invoke-virtual {p1, p3, p4, p5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
