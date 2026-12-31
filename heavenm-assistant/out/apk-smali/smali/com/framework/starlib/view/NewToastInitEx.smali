.class public Lcom/framework/starlib/view/NewToastInitEx;
.super Ljava/lang/Object;
.source "NewToastInitEx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;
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

.field private mToastTimer:Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;

.field private mWindowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToastTimer:Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;

    const-wide/16 v1, 0x0

    .line 32
    iput-wide v1, p0, Lcom/framework/starlib/view/NewToastInitEx;->StopShowTime:J

    const/4 v1, 0x0

    .line 33
    iput v1, p0, Lcom/framework/starlib/view/NewToastInitEx;->TimerNowIndex:I

    .line 36
    iput-boolean v1, p0, Lcom/framework/starlib/view/NewToastInitEx;->isViewAdded:Z

    const-string v1, "window"

    .line 39
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iput-object v1, p0, Lcom/framework/starlib/view/NewToastInitEx;->mWindowManager:Landroid/view/WindowManager;

    const-string v1, "[+]NewToastInitEx"

    .line 42
    invoke-static {v1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "layout_inflater"

    .line 43
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/LayoutInflater;

    .line 44
    sget v2, Lcom/framework/starlib/R$layout;->statusbarview:I

    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->Page_StatusBar:Landroid/view/View;

    .line 47
    sget v1, Lcom/framework/starlib/R$id;->statusBar:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 48
    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/16 v2, 0xb4

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v1, 0x2

    .line 49
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextAlignment(I)V

    const-string v1, ""

    .line 50
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    iput-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToast:Landroid/widget/TextView;

    .line 53
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mTimer:Ljava/util/Timer;

    .line 54
    invoke-direct {p0, p1}, Lcom/framework/starlib/view/NewToastInitEx;->setupLayoutParams(Landroid/content/Context;)V

    .line 55
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastInitEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->Page_StatusBar:Landroid/view/View;

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 56
    iput-boolean p1, p0, Lcom/framework/starlib/view/NewToastInitEx;->isViewAdded:Z

    .line 57
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToast:Landroid/widget/TextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private setupLayoutParams(Landroid/content/Context;)V
    .locals 4

    .line 61
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    .line 62
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 63
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 64
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 65
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x1030004

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 66
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x7f6

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_0

    .line 67
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 68
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v2, :cond_1

    .line 69
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 70
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_2

    .line 71
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 73
    :cond_2
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d5

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 76
    :goto_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x98

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 77
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "Toast"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 78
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

    .line 79
    :cond_3
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    :goto_1
    iput v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mGravity:I

    .line 80
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "toast_y_offset"

    const-string v2, "dimen"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_4

    const/16 v0, 0x258

    .line 86
    :cond_4
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/framework/starlib/view/NewToastInitEx;->mOffsetY:I

    return-void
.end method


# virtual methods
.method public StopTimer()V
    .locals 2

    .line 95
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToast:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 96
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 97
    new-instance v1, Lcom/framework/starlib/view/-$$Lambda$NewToastInitEx$1wUykRN-cGzmTNB8o2ne56A_Pkg;

    invoke-direct {v1, p0}, Lcom/framework/starlib/view/-$$Lambda$NewToastInitEx$1wUykRN-cGzmTNB8o2ne56A_Pkg;-><init>(Lcom/framework/starlib/view/NewToastInitEx;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToastTimer:Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 112
    invoke-virtual {v0}, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->cancel()Z

    .line 113
    iput-object v1, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToastTimer:Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;

    .line 115
    :cond_1
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mTimer:Ljava/util/Timer;

    if-eqz v0, :cond_2

    .line 116
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 117
    iput-object v1, p0, Lcom/framework/starlib/view/NewToastInitEx;->mTimer:Ljava/util/Timer;

    :cond_2
    return-void
.end method

.method public TickCount()J
    .locals 2

    .line 211
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public hide()V
    .locals 2

    .line 132
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToast:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 133
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 134
    new-instance v1, Lcom/framework/starlib/view/-$$Lambda$NewToastInitEx$_7zQQztwnprBzGphPjovH8jUlSc;

    invoke-direct {v1, p0}, Lcom/framework/starlib/view/-$$Lambda$NewToastInitEx$_7zQQztwnprBzGphPjovH8jUlSc;-><init>(Lcom/framework/starlib/view/NewToastInitEx;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public synthetic lambda$StopTimer$0$NewToastInitEx()V
    .locals 3

    .line 99
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToast:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 100
    iget-boolean v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->isViewAdded:Z

    if-eqz v0, :cond_0

    .line 101
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastInitEx;->Page_StatusBar:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 102
    iput-boolean v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->isViewAdded:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 105
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[+]StopTimer Exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[+]NewToastInitEx"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public synthetic lambda$hide$1$NewToastInitEx()V
    .locals 2

    .line 135
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToast:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    .line 136
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public show(Ljava/lang/CharSequence;I)V
    .locals 6

    .line 207
    iget v3, p0, Lcom/framework/starlib/view/NewToastInitEx;->mGravity:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/framework/starlib/view/NewToastInitEx;->show(Ljava/lang/CharSequence;IIII)V

    return-void
.end method

.method public show(Ljava/lang/CharSequence;III)V
    .locals 6

    const/16 v3, 0x33

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v4, p3

    move v5, p4

    .line 203
    invoke-virtual/range {v0 .. v5}, Lcom/framework/starlib/view/NewToastInitEx;->show(Ljava/lang/CharSequence;IIII)V

    return-void
.end method

.method public show(Ljava/lang/CharSequence;IIII)V
    .locals 4

    .line 147
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 148
    iget v0, p0, Lcom/framework/starlib/view/NewToastInitEx;->mGravity:I

    const/4 v1, 0x0

    if-ne p3, v0, :cond_0

    .line 149
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 150
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p4, p0, Lcom/framework/starlib/view/NewToastInitEx;->mOffsetY:I

    iput p4, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_0

    .line 152
    :cond_0
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p4, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 153
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p5, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 157
    :goto_0
    invoke-virtual {p0}, Lcom/framework/starlib/view/NewToastInitEx;->TickCount()J

    move-result-wide p3

    iget-wide v2, p0, Lcom/framework/starlib/view/NewToastInitEx;->StopShowTime:J

    const/16 p5, 0xb4

    cmp-long v0, p3, v2

    if-gez v0, :cond_1

    .line 160
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p3, p5}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 161
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 162
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastInitEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/framework/starlib/view/NewToastInitEx;->Page_StatusBar:Landroid/view/View;

    iget-object p4, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p4}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 165
    :cond_1
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p3, p5}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 166
    iget-object p3, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastInitEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/framework/starlib/view/NewToastInitEx;->Page_StatusBar:Landroid/view/View;

    iget-object p4, p0, Lcom/framework/starlib/view/NewToastInitEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p4}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    iget-object p1, p0, Lcom/framework/starlib/view/NewToastInitEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1
    if-gez p2, :cond_2

    .line 181
    invoke-virtual {p0}, Lcom/framework/starlib/view/NewToastInitEx;->TickCount()J

    move-result-wide p1

    const-wide/32 p3, 0x7fffffff

    add-long/2addr p1, p3

    iput-wide p1, p0, Lcom/framework/starlib/view/NewToastInitEx;->StopShowTime:J

    goto :goto_2

    :cond_2
    if-ltz p2, :cond_3

    const/16 p1, 0x7d0

    if-gt p2, p1, :cond_3

    .line 184
    invoke-virtual {p0}, Lcom/framework/starlib/view/NewToastInitEx;->TickCount()J

    move-result-wide p2

    int-to-long p4, p1

    add-long/2addr p2, p4

    iput-wide p2, p0, Lcom/framework/starlib/view/NewToastInitEx;->StopShowTime:J

    goto :goto_2

    .line 186
    :cond_3
    invoke-virtual {p0}, Lcom/framework/starlib/view/NewToastInitEx;->TickCount()J

    move-result-wide p3

    int-to-long p1, p2

    add-long/2addr p3, p1

    iput-wide p3, p0, Lcom/framework/starlib/view/NewToastInitEx;->StopShowTime:J

    .line 190
    :goto_2
    iget p1, p0, Lcom/framework/starlib/view/NewToastInitEx;->TimerNowIndex:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/framework/starlib/view/NewToastInitEx;->TimerNowIndex:I

    const/16 p2, 0x2710

    if-le p1, p2, :cond_4

    .line 192
    iput v1, p0, Lcom/framework/starlib/view/NewToastInitEx;->TimerNowIndex:I

    :cond_4
    return-void
.end method
