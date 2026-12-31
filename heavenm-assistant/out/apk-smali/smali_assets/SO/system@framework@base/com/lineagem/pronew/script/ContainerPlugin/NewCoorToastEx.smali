.class public Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;
.super Ljava/lang/Object;
.source "NewCoorToastEx.java"


# instance fields
.field private CoorTimerNowIndex:I

.field private LastX:I

.field private LastY:I

.field private Page_CoorStatusBar:Landroid/view/View;

.field private isViewAdded:Z

.field private mGravity:I

.field private mLayoutParams:Landroid/view/WindowManager$LayoutParams;

.field private mOffsetY:I

.field private mTimer:Ljava/util/Timer;

.field private mToast:Landroid/widget/TextView;

.field private mWindowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->CoorTimerNowIndex:I

    .line 33
    iput v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->LastX:I

    iput v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->LastY:I

    .line 34
    iput-boolean v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->isViewAdded:Z

    const-string v0, "OyQ5DA4D"

    .line 37
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mWindowManager:Landroid/view/WindowManager;

    const-string v0, "F2YKJgQDFwcKNiEMChoaIko="

    .line 39
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "ICwuBxQACwELIhkCHwwc"

    .line 40
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const v1, 0x7f0a0058

    const/4 v2, 0x0

    .line 41
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->Page_CoorStatusBar:Landroid/view/View;

    const v1, 0x7f0800cb

    .line 43
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 44
    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/16 v2, 0x64

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v1, 0x2

    .line 45
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextAlignment(I)V

    const-string v1, ""

    .line 46
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    iput-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mToast:Landroid/widget/TextView;

    .line 49
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mTimer:Ljava/util/Timer;

    .line 50
    invoke-direct {p0, p1}, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->setupLayoutParams(Landroid/content/Context;)V

    return-void
.end method

.method private setupLayoutParams(Landroid/content/Context;)V
    .locals 5

    .line 55
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    .line 56
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 57
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 58
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 59
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 60
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 61
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7f6

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 62
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_1

    .line 63
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_0

    .line 65
    :cond_1
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d5

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 68
    :goto_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x98

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 69
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "GCI2GxU="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 70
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

    .line 71
    :cond_2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    :goto_1
    iput v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mGravity:I

    .line 72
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

    .line 78
    :cond_3
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mOffsetY:I

    return-void
.end method


# virtual methods
.method public declared-synchronized hide()V
    .locals 2

    monitor-enter p0

    .line 86
    :try_start_0
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mToast:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 87
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 88
    new-instance v1, Lcom/lineagem/pronew/script/ContainerPlugin/-$$Lambda$NewCoorToastEx$FJSGwZtuS4SCHx7CaF_FNlWQcRY;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/script/ContainerPlugin/-$$Lambda$NewCoorToastEx$FJSGwZtuS4SCHx7CaF_FNlWQcRY;-><init>(Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public synthetic lambda$hide$0$NewCoorToastEx()V
    .locals 4

    .line 90
    :try_start_0
    iget-boolean v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->isViewAdded:Z

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->Page_CoorStatusBar:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 92
    iput-boolean v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->isViewAdded:Z

    .line 93
    iput v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->LastX:I

    .line 94
    iput v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->LastY:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "F2YKBSIbOxoxKxQQHw=="

    .line 97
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

.method public setText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public declared-synchronized show(Ljava/lang/CharSequence;I)V
    .locals 6

    monitor-enter p0

    .line 165
    :try_start_0
    iget v3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mGravity:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->show(Ljava/lang/CharSequence;IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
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

    .line 161
    :try_start_0
    invoke-virtual/range {v0 .. v5}, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->show(Ljava/lang/CharSequence;IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 162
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

    .line 104
    :try_start_0
    iget-object p2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p3, p2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 105
    iget p2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mGravity:I

    const/4 v0, 0x0

    if-ne p3, p2, :cond_0

    .line 106
    iget-object p2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 107
    iget-object p2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mOffsetY:I

    iput p3, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_0

    .line 109
    :cond_0
    iget-object p2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p4, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 110
    iget-object p2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p5, p2, Landroid/view/WindowManager$LayoutParams;->y:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    const/4 p2, 0x1

    .line 114
    :try_start_1
    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    const/16 p4, 0x64

    invoke-virtual {p3, p4}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 115
    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    iget-boolean p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->isViewAdded:Z

    if-nez p1, :cond_1

    .line 118
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->Page_CoorStatusBar:Landroid/view/View;

    iget-object p4, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    iput-boolean p2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->isViewAdded:Z

    .line 120
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->LastX:I

    .line 121
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->LastY:I

    goto :goto_1

    .line 122
    :cond_1
    iget p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->LastX:I

    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p3, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    if-ne p1, p3, :cond_2

    iget p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->LastY:I

    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p3, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    if-eq p1, p3, :cond_3

    .line 123
    :cond_2
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mWindowManager:Landroid/view/WindowManager;

    iget-object p3, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->Page_CoorStatusBar:Landroid/view/View;

    iget-object p4, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p3, p4}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->LastX:I

    .line 125
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->LastY:I

    .line 128
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->mToast:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catch_0
    move-exception p1

    :try_start_2
    const-string p3, "F2YKBSIbOxoxKxQQHw=="

    .line 130
    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "F2YKLRkXMRgRLRoNSyoPE1FYV1V2"

    invoke-static {p5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    :goto_2
    iget p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->CoorTimerNowIndex:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->CoorTimerNowIndex:I

    const/16 p2, 0x2710

    if-le p1, p2, :cond_4

    .line 145
    iput v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewCoorToastEx;->CoorTimerNowIndex:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 158
    :cond_4
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
