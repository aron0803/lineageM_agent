.class public abstract Lcom/framework/starlib/BaseScriptThread;
.super Ljava/lang/Thread;
.source "BaseScriptThread.java"


# instance fields
.field public context:Landroid/content/Context;

.field private mChannel:Ljava/nio/channels/SocketChannel;

.field public mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

.field private mInterrupted:Z

.field private mSelector:Ljava/nio/channels/Selector;

.field private newtoastExNew:Lcom/framework/starlib/view/NewToastEx_old;

.field private showMessageSVar1:I

.field private showMessageVar1:Ljava/lang/String;

.field private showMessageVar2:I

.field private showMessageVar3:I

.field private toastEx:Lcom/framework/starlib/view/ToastEx;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/framework/starlib/service/FloatMonkService;)V
    .locals 2

    .line 56
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/framework/starlib/BaseScriptThread;->mInterrupted:Z

    .line 52
    iput v0, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageSVar1:I

    const-string v1, ""

    .line 53
    iput-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar1:Ljava/lang/String;

    .line 54
    iput v0, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar2:I

    .line 55
    iput v0, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar3:I

    .line 57
    iput-object p1, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    .line 58
    iput-object p2, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    return-void
.end method

.method private NewsystemMessage(I)V
    .locals 1

    .line 265
    iput p1, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageSVar1:I

    .line 266
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 267
    new-instance v0, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$ztvvP16Y9ZnL6pnVCaJV_aBbujc;

    invoke-direct {v0, p0}, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$ztvvP16Y9ZnL6pnVCaJV_aBbujc;-><init>(Lcom/framework/starlib/BaseScriptThread;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$TelegramMessage$5(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 801
    invoke-static {p0, p1, p2}, Lcom/framework/starlib/util/LineUtils;->Telegrampost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$lineMessage$4(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 795
    invoke-static {p0, p1, p2}, Lcom/framework/starlib/util/LineUtils;->post(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private systemMessage(I)V
    .locals 1

    .line 257
    iput p1, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageSVar1:I

    .line 258
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 259
    new-instance v0, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$N2z9FOgQmwKL9S0l0VfGMC6oH3M;

    invoke-direct {v0, p0}, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$N2z9FOgQmwKL9S0l0VfGMC6oH3M;-><init>(Lcom/framework/starlib/BaseScriptThread;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private translate(II)Landroid/graphics/Point;
    .locals 5

    .line 664
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 665
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    move-result v1

    .line 666
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 667
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    const/4 v0, 0x1

    if-eq v1, v0, :cond_2

    const/4 v3, 0x2

    if-eq v1, v3, :cond_1

    const/4 v3, 0x3

    if-eq v1, v3, :cond_0

    goto :goto_0

    .line 680
    :cond_0
    iget v1, v2, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v0

    sub-int/2addr v1, p2

    move p2, p1

    move p1, v1

    goto :goto_0

    .line 676
    :cond_1
    iget v1, v2, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v0

    sub-int p1, v1, p1

    .line 677
    iget v1, v2, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, v0

    sub-int p2, v1, p2

    goto :goto_0

    .line 673
    :cond_2
    iget v1, v2, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, v0

    sub-int p1, v1, p1

    move v4, p2

    move p2, p1

    move p1, v4

    .line 684
    :goto_0
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, p1, p2}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method


# virtual methods
.method public CLNG(Ljava/lang/String;)I
    .locals 0

    .line 404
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

.method public CStr(I)Ljava/lang/String;
    .locals 0

    .line 128
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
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

    .line 318
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 319
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 320
    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public GetIsHPBarVisible()Z
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0}, Lcom/framework/starlib/service/FloatMonkService;->GetIsHPBarVisible()Z

    move-result v0

    return v0
.end method

.method public GetIsShowingPauseButton()Z
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0}, Lcom/framework/starlib/service/FloatMonkService;->GetIsShowingPauseButton()Z

    move-result v0

    return v0
.end method

.method public GetZygoteID(Ljava/lang/Boolean;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const-string v0, "zygote64"

    .line 348
    invoke-virtual {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->NewgetProcessID(Ljava/lang/String;)I

    move-result v0

    const-string v1, "zygote"

    .line 349
    invoke-virtual {p0, v1}, Lcom/framework/starlib/BaseScriptThread;->NewgetProcessID(Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :cond_3

    const-string v2, "pgrep \'zygote\'"

    .line 354
    invoke-virtual {p0, v2}, Lcom/framework/starlib/BaseScriptThread;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 355
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_1

    .line 356
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 357
    invoke-virtual {p0, v3}, Lcom/framework/starlib/BaseScriptThread;->CLNG(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_0

    invoke-virtual {p0, v3}, Lcom/framework/starlib/BaseScriptThread;->CLNG(Ljava/lang/String;)I

    move-result v4

    if-eq v4, v0, :cond_0

    .line 358
    invoke-virtual {p0, v3}, Lcom/framework/starlib/BaseScriptThread;->CLNG(Ljava/lang/String;)I

    move-result v1

    goto :goto_0

    :cond_1
    const-string v2, "pidof \'zygote\'"

    .line 362
    invoke-virtual {p0, v2}, Lcom/framework/starlib/BaseScriptThread;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 363
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_3

    .line 364
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 365
    invoke-virtual {p0, v3}, Lcom/framework/starlib/BaseScriptThread;->CLNG(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_2

    invoke-virtual {p0, v3}, Lcom/framework/starlib/BaseScriptThread;->CLNG(Ljava/lang/String;)I

    move-result v4

    if-eq v4, v0, :cond_2

    .line 366
    invoke-virtual {p0, v3}, Lcom/framework/starlib/BaseScriptThread;->CLNG(Ljava/lang/String;)I

    move-result v1

    goto :goto_1

    .line 373
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_4

    return v0

    :cond_4
    return v1
.end method

.method public NewgetProcessID(Ljava/lang/String;)I
    .locals 6

    .line 757
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v1, "$\'"

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x1a

    if-lt v0, v4, :cond_0

    new-array v0, v2, [Ljava/lang/String;

    .line 758
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ps -A | grep \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-array v0, v2, [Ljava/lang/String;

    .line 760
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ps | grep \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    .line 762
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 763
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v0, "\\s+"

    .line 764
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 765
    array-length v0, p1

    const/4 v1, 0x7

    if-le v0, v1, :cond_1

    .line 766
    aget-object p1, p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_1
    return v3
.end method

.method public NewshowMessage(Ljava/lang/String;)V
    .locals 1

    .line 434
    iput-object p1, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar1:Ljava/lang/String;

    .line 446
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/service/FloatMonkService;->NewshowMessage(Ljava/lang/String;)V

    return-void
.end method

.method public NewshowMessage(Ljava/lang/String;II)V
    .locals 2

    .line 412
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 414
    iput-object p1, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar1:Ljava/lang/String;

    .line 415
    iput p2, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar2:I

    .line 416
    iput p3, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar3:I

    .line 429
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0, p1, p2, p3}, Lcom/framework/starlib/service/FloatMonkService;->NewshowMessage(Ljava/lang/String;II)V

    return-void
.end method

.method public NewshowMessage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 450
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 451
    invoke-virtual {p0, p1}, Lcom/framework/starlib/BaseScriptThread;->NewshowMessage(Ljava/lang/String;)V

    return-void
.end method

.method public NewshowMessage(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 2

    .line 455
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 456
    invoke-virtual {p0, p1, p3, p4}, Lcom/framework/starlib/BaseScriptThread;->NewshowMessage(Ljava/lang/String;II)V

    return-void
.end method

.method public Oldtap(II)V
    .locals 1

    .line 213
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/service/FloatMonkService;->Oldtap(II)V

    return-void
.end method

.method public SendRefreshHPBar(ZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 6

    .line 231
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/framework/starlib/service/FloatMonkService;->SendRefreshHPBar(ZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public SendSetPauseImageStart()V
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0}, Lcom/framework/starlib/service/FloatMonkService;->SendSetPauseImageStart()V

    return-void
.end method

.method public SendSetPauseImageStop()V
    .locals 1

    .line 227
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0}, Lcom/framework/starlib/service/FloatMonkService;->SendSetPauseImageStop()V

    return-void
.end method

.method public ServiceReStart()Z
    .locals 2

    .line 546
    sget v0, Lcom/framework/starlib/R$string;->scriptservice_restart:I

    invoke-direct {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->NewsystemMessage(I)V

    .line 549
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 550
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    invoke-virtual {v0}, Ljava/nio/channels/Selector;->close()V

    .line 551
    iput-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    .line 554
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    if-eqz v0, :cond_1

    .line 555
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    invoke-virtual {v0}, Ljava/nio/channels/SocketChannel;->close()V

    .line 556
    iput-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 559
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_0
    const/16 v0, 0x3e8

    .line 562
    invoke-virtual {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->Systemdelay(I)V

    .line 564
    iget-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v1}, Lcom/framework/starlib/service/FloatMonkService;->ReStartService()Z

    .line 566
    invoke-virtual {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->Systemdelay(I)V

    .line 568
    invoke-virtual {p0}, Lcom/framework/starlib/BaseScriptThread;->connect()Z

    move-result v0

    if-nez v0, :cond_2

    .line 569
    sget v0, Lcom/framework/starlib/R$string;->script_start_failed:I

    invoke-direct {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->systemMessage(I)V

    .line 570
    invoke-virtual {p0}, Lcom/framework/starlib/BaseScriptThread;->scriptEnd()V

    const/4 v0, 0x0

    return v0

    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method public SetBaseResolution(II)V
    .locals 2

    .line 112
    new-instance v0, Lcom/framework/starlib/core/Request/SetResolutionRequest;

    const/16 v1, 0xc8

    invoke-direct {v0, v1, p1, p2}, Lcom/framework/starlib/core/Request/SetResolutionRequest;-><init>(III)V

    .line 113
    invoke-virtual {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->sendRequest(Ljava/lang/Object;)Ljava/lang/String;

    return-void
.end method

.method public SetIsShowingPauseButton(Z)V
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/service/FloatMonkService;->SetIsShowingPauseButton(Z)V

    return-void
.end method

.method public Systemdelay(I)V
    .locals 2

    int-to-long v0, p1

    .line 493
    :try_start_0
    invoke-static {v0, v1}, Lcom/framework/starlib/BaseScriptThread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 496
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public TelegramMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 800
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$Nkcik5_v9WqzIytRVvRGqElTjTA;

    invoke-direct {v1, p1, p2, p3}, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$Nkcik5_v9WqzIytRVvRGqElTjTA;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 802
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public TickCount()J
    .locals 2

    .line 703
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public Time()J
    .locals 2

    .line 708
    invoke-virtual {p0}, Lcom/framework/starlib/BaseScriptThread;->timestamp()J

    move-result-wide v0

    return-wide v0
.end method

.method public cmpColorEx(Ljava/lang/String;F)Z
    .locals 2

    .line 131
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 132
    invoke-static {p1, p2}, Lcom/framework/starlib/core/ScreenService;->cmpColorEx(Ljava/lang/String;F)Z

    move-result p1

    return p1

    .line 134
    :cond_0
    new-instance v0, Lcom/framework/starlib/core/Request/CmpColorExRequest;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p1, p2}, Lcom/framework/starlib/core/Request/CmpColorExRequest;-><init>(ILjava/lang/String;F)V

    .line 135
    invoke-virtual {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->sendRequest(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 136
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    .line 137
    const-class p2, Lcom/framework/starlib/core/response/BooleanResponse;

    invoke-static {p1, p2}, Lcom/framework/starlib/util/JsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/core/response/BooleanResponse;

    .line 138
    invoke-virtual {p1}, Lcom/framework/starlib/core/response/BooleanResponse;->getResult()Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method protected connect()Z
    .locals 6

    .line 580
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xa

    if-ge v2, v3, :cond_1

    .line 587
    :try_start_0
    invoke-static {}, Ljava/nio/channels/SocketChannel;->open()Ljava/nio/channels/SocketChannel;

    move-result-object v3

    iput-object v3, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    .line 588
    invoke-static {}, Ljava/nio/channels/Selector;->open()Ljava/nio/channels/Selector;

    move-result-object v3

    iput-object v3, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    .line 589
    iget-object v3, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    invoke-virtual {v3, v0}, Ljava/nio/channels/SocketChannel;->configureBlocking(Z)Ljava/nio/channels/SelectableChannel;

    .line 590
    iget-object v3, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    iget-object v4, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    const/16 v5, 0x8

    invoke-virtual {v3, v4, v5}, Ljava/nio/channels/SocketChannel;->register(Ljava/nio/channels/Selector;I)Ljava/nio/channels/SelectionKey;

    .line 591
    new-instance v3, Ljava/net/InetSocketAddress;

    const-string v4, "127.0.0.1"

    iget-object v5, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    iget v5, v5, Lcom/framework/starlib/service/FloatMonkService;->MchannelPort:I

    invoke-direct {v3, v4, v5}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    .line 592
    iget-object v4, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    invoke-virtual {v4, v3}, Ljava/nio/channels/SocketChannel;->connect(Ljava/net/SocketAddress;)Z

    .line 593
    iget-object v3, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    invoke-virtual {v3}, Ljava/nio/channels/Selector;->select()I

    .line 594
    iget-object v3, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    invoke-virtual {v3}, Ljava/nio/channels/SocketChannel;->finishConnect()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    move-exception v3

    .line 597
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    add-int/lit8 v2, v2, 0x1

    .line 599
    iget-boolean v3, p0, Lcom/framework/starlib/BaseScriptThread;->mInterrupted:Z

    if-nez v3, :cond_1

    const/16 v3, 0x1f4

    .line 600
    invoke-virtual {p0, v3}, Lcom/framework/starlib/BaseScriptThread;->Systemdelay(I)V

    goto :goto_0

    .line 608
    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 609
    iget-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    invoke-virtual {v1}, Ljava/nio/channels/Selector;->close()V

    .line 610
    iput-object v2, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    .line 613
    :cond_2
    iget-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    if-eqz v1, :cond_3

    .line 614
    iget-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    invoke-virtual {v1}, Ljava/nio/channels/SocketChannel;->close()V

    .line 615
    iput-object v2, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    .line 618
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    :cond_3
    :goto_1
    return v0
.end method

.method public delay(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    int-to-long v0, p1

    .line 485
    :try_start_0
    invoke-static {v0, v1}, Lcom/framework/starlib/BaseScriptThread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 487
    throw p1
.end method

.method public findModule(ILjava/lang/String;)Z
    .locals 2

    .line 329
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cat /proc/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/maps | grep \'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/BaseScriptThread;->Execute(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 335
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 337
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 338
    invoke-virtual {v0, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method protected abstract getAppName()Ljava/lang/String;
.end method

.method public getColorNum(IIIILjava/lang/String;F)I
    .locals 9

    .line 158
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 159
    invoke-static/range {p1 .. p6}, Lcom/framework/starlib/core/ScreenService;->getColorNum(IIIILjava/lang/String;F)I

    move-result p1

    return p1

    .line 161
    :cond_0
    new-instance v8, Lcom/framework/starlib/core/Request/GetColorNumRequest;

    const/4 v1, 0x5

    move-object v0, v8

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/framework/starlib/core/Request/GetColorNumRequest;-><init>(IIIIILjava/lang/String;F)V

    .line 162
    invoke-virtual {p0, v8}, Lcom/framework/starlib/BaseScriptThread;->sendRequest(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 163
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    .line 164
    const-class p2, Lcom/framework/starlib/core/response/IntegerResponse;

    invoke-static {p1, p2}, Lcom/framework/starlib/util/JsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/core/response/IntegerResponse;

    .line 165
    invoke-virtual {p1}, Lcom/framework/starlib/core/response/IntegerResponse;->getResult()I

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public getFront()Ljava/lang/String;
    .locals 5

    const-string v0, "dumpsys window | grep mFocusedAp"

    .line 725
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

    .line 727
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    const-string v3, "u\\d+\\s+([^/\\s]+)/"

    .line 729
    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 730
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 731
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v1, 0x1

    .line 732
    invoke-virtual {v3, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public getFront_old()Ljava/lang/String;
    .locals 5

    const-string v0, "dumpsys activity top | grep \'ACTIVITY\'"

    .line 742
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

    .line 744
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    const-string v3, "ACTIVITY ([^/]+)"

    .line 745
    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 746
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 747
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v1, 0x1

    .line 748
    invoke-virtual {v3, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public getPixelColor(II)Ljava/lang/String;
    .locals 2

    .line 144
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 145
    invoke-static {p1, p2}, Lcom/framework/starlib/core/ScreenService;->getColor(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 147
    :cond_0
    new-instance v0, Lcom/framework/starlib/core/Request/GetPixelColorRequest;

    const/16 v1, 0xf

    invoke-direct {v0, v1, p1, p2}, Lcom/framework/starlib/core/Request/GetPixelColorRequest;-><init>(III)V

    .line 148
    invoke-virtual {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->sendRequest(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 149
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    .line 150
    const-class p2, Lcom/framework/starlib/core/response/StringResponse;

    invoke-static {p1, p2}, Lcom/framework/starlib/util/JsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/core/response/StringResponse;

    .line 151
    invoke-virtual {p1}, Lcom/framework/starlib/core/response/StringResponse;->getResult()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const-string p1, "000000"

    return-object p1
.end method

.method public getProcessID(Ljava/lang/String;)I
    .locals 6

    .line 776
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v1, "$\'"

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x1a

    if-lt v0, v4, :cond_0

    new-array v0, v2, [Ljava/lang/String;

    .line 777
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ps -A | grep \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-array v0, v2, [Ljava/lang/String;

    .line 779
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ps | grep \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    .line 782
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 783
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v0, "\\s+"

    .line 784
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 785
    array-length v0, p1

    const/16 v1, 0x9

    if-ne v0, v1, :cond_1

    .line 786
    aget-object p1, p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_1
    return v3
.end method

.method protected abstract getTag()Ljava/lang/String;
.end method

.method public inputText(Ljava/lang/String;)V
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/service/FloatMonkService;->inputText(Ljava/lang/String;)V

    return-void
.end method

.method public interrupt()V
    .locals 1

    .line 501
    invoke-super {p0}, Ljava/lang/Thread;->interrupt()V

    const/4 v0, 0x1

    .line 502
    iput-boolean v0, p0, Lcom/framework/starlib/BaseScriptThread;->mInterrupted:Z

    return-void
.end method

.method public isInterrupted()Z
    .locals 1

    .line 506
    iget-boolean v0, p0, Lcom/framework/starlib/BaseScriptThread;->mInterrupted:Z

    return v0
.end method

.method public isPaused()Z
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0}, Lcom/framework/starlib/service/FloatMonkService;->isPaused()Z

    move-result v0

    return v0
.end method

.method public isRunning(Ljava/lang/String;)Z
    .locals 2

    .line 386
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    if-eqz v0, :cond_1

    .line 388
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    .line 389
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 391
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 392
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 393
    iget-object v1, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public keepCapture()V
    .locals 2

    .line 98
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 100
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->captureScreen()Landroid/graphics/Bitmap;

    goto :goto_0

    .line 102
    :cond_0
    new-instance v0, Lcom/framework/starlib/core/Request/BaseRequest;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/framework/starlib/core/Request/BaseRequest;-><init>(I)V

    .line 103
    invoke-virtual {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->sendRequest(Ljava/lang/Object;)Ljava/lang/String;

    :goto_0
    return-void
.end method

.method public keyPress(I)V
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/service/FloatMonkService;->keyPress(I)V

    return-void
.end method

.method public killApp(Ljava/lang/String;)V
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/service/FloatMonkService;->killApp(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$NewsystemMessage$1$BaseScriptThread()V
    .locals 2

    .line 268
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    iget v1, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageSVar1:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->NewshowMessage(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$showMessage$2$BaseScriptThread()V
    .locals 3

    .line 286
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->toastEx:Lcom/framework/starlib/view/ToastEx;

    if-nez v0, :cond_0

    .line 287
    new-instance v0, Lcom/framework/starlib/view/ToastEx;

    iget-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/framework/starlib/view/ToastEx;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->toastEx:Lcom/framework/starlib/view/ToastEx;

    .line 290
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->toastEx:Lcom/framework/starlib/view/ToastEx;

    iget-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar1:Ljava/lang/String;

    const/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2}, Lcom/framework/starlib/view/ToastEx;->show(Ljava/lang/CharSequence;I)V

    return-void
.end method

.method public synthetic lambda$showMessage$3$BaseScriptThread()V
    .locals 5

    .line 302
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->toastEx:Lcom/framework/starlib/view/ToastEx;

    if-nez v0, :cond_0

    .line 303
    new-instance v0, Lcom/framework/starlib/view/ToastEx;

    iget-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/framework/starlib/view/ToastEx;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->toastEx:Lcom/framework/starlib/view/ToastEx;

    .line 306
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->toastEx:Lcom/framework/starlib/view/ToastEx;

    iget-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar1:Ljava/lang/String;

    const/16 v2, 0x7d0

    iget v3, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar2:I

    iget v4, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar3:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/framework/starlib/view/ToastEx;->show(Ljava/lang/CharSequence;III)V

    return-void
.end method

.method public synthetic lambda$systemMessage$0$BaseScriptThread()V
    .locals 3

    .line 260
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    iget v1, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageSVar1:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public lineMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 794
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$3ZgQ9Ik-tIafuPBpLdT3Z7-RVUU;

    invoke-direct {v1, p1, p2, p3}, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$3ZgQ9Ik-tIafuPBpLdT3Z7-RVUU;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 796
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public msgBox(Ljava/lang/String;)V
    .locals 2

    .line 698
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {p0}, Lcom/framework/starlib/BaseScriptThread;->getAppName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/framework/starlib/service/FloatMonkService;->showMsgBox(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public releaseCapture()V
    .locals 2

    .line 120
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 121
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->RecycleBitmap()V

    goto :goto_0

    .line 123
    :cond_0
    new-instance v0, Lcom/framework/starlib/core/Request/BaseRequest;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/framework/starlib/core/Request/BaseRequest;-><init>(I)V

    .line 124
    invoke-virtual {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->sendRequest(Ljava/lang/Object;)Ljava/lang/String;

    :goto_0
    return-void
.end method

.method public runApp(Ljava/lang/String;)V
    .locals 2

    .line 195
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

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

    .line 197
    invoke-virtual {p1}, Ljava/lang/NullPointerException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public screenshot(Ljava/lang/String;)V
    .locals 2

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "screencap -p \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/BaseScriptThread;->Execute(Ljava/lang/String;)Ljava/util/List;

    return-void
.end method

.method public scriptEnd()V
    .locals 2

    .line 510
    invoke-virtual {p0}, Lcom/framework/starlib/BaseScriptThread;->interrupt()V

    .line 512
    sget v0, Lcom/framework/starlib/R$string;->script_end:I

    invoke-direct {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->NewsystemMessage(I)V

    .line 513
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0}, Lcom/framework/starlib/service/FloatMonkService;->onScriptEnd()V

    .line 516
    :try_start_0
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 517
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    invoke-virtual {v0}, Ljava/nio/channels/Selector;->close()V

    .line 518
    iput-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    .line 521
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    if-eqz v0, :cond_1

    .line 522
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    invoke-virtual {v0}, Ljava/nio/channels/SocketChannel;->close()V

    .line 523
    iput-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 526
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public scriptStart()Z
    .locals 1

    .line 532
    sget v0, Lcom/framework/starlib/R$string;->script_start:I

    invoke-direct {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->NewsystemMessage(I)V

    const/16 v0, 0x5dc

    .line 533
    invoke-virtual {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->Systemdelay(I)V

    .line 535
    invoke-virtual {p0}, Lcom/framework/starlib/BaseScriptThread;->connect()Z

    move-result v0

    if-nez v0, :cond_0

    .line 536
    sget v0, Lcom/framework/starlib/R$string;->script_start_failed:I

    invoke-direct {p0, v0}, Lcom/framework/starlib/BaseScriptThread;->systemMessage(I)V

    .line 537
    invoke-virtual {p0}, Lcom/framework/starlib/BaseScriptThread;->scriptEnd()V

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected sendRequest(Ljava/lang/Object;)Ljava/lang/String;
    .locals 10

    const-string v0, "--end--"

    .line 627
    invoke-static {p1}, Lcom/framework/starlib/util/JsonUtils;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 628
    iget-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    const-string v2, ""

    if-nez v1, :cond_0

    return-object v2

    .line 632
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    .line 633
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 634
    iget-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    invoke-virtual {v1, p1}, Ljava/nio/channels/SocketChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 635
    iget-object p1, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    iget-object v1, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    const/4 v3, 0x1

    invoke-virtual {p1, v1, v3}, Ljava/nio/channels/SocketChannel;->register(Ljava/nio/channels/Selector;I)Ljava/nio/channels/SelectionKey;

    .line 636
    iget-object p1, p0, Lcom/framework/starlib/BaseScriptThread;->mSelector:Ljava/nio/channels/Selector;

    invoke-virtual {p1}, Ljava/nio/channels/Selector;->select()I

    .line 637
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x400

    .line 638
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 639
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 642
    :cond_1
    iget-object v5, p0, Lcom/framework/starlib/BaseScriptThread;->mChannel:Ljava/nio/channels/SocketChannel;

    invoke-virtual {v5, v1}, Ljava/nio/channels/SocketChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v5

    if-lez v5, :cond_2

    .line 644
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v6

    .line 645
    new-instance v7, Ljava/lang/String;

    const-string v8, "UTF-8"

    const/4 v9, 0x0

    invoke-direct {v7, v6, v9, v5, v8}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 646
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_3

    .line 647
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v9, v0}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p1

    move-object v2, p1

    goto :goto_0

    :cond_2
    const/4 v6, -0x1

    if-ne v5, v6, :cond_3

    goto :goto_0

    .line 653
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    sub-long/2addr v5, v3

    const-wide/16 v7, 0x1388

    cmp-long v9, v5, v7

    if-ltz v9, :cond_1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 655
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-object v2
.end method

.method public setPauseVisibility(Z)V
    .locals 1

    .line 251
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/service/FloatMonkService;->setPauseVisibility(Z)V

    return-void
.end method

.method public showMessage(I)V
    .locals 1

    .line 273
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 274
    invoke-virtual {p0, p1}, Lcom/framework/starlib/BaseScriptThread;->showMessage(Ljava/lang/String;)V

    return-void
.end method

.method public showMessage(II)V
    .locals 1

    .line 472
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 473
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    invoke-virtual {v0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 474
    invoke-virtual {p0, p1, p2}, Lcom/framework/starlib/BaseScriptThread;->showMessage(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public showMessage(III)V
    .locals 1

    .line 278
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 279
    invoke-virtual {p0, p1, p2, p3}, Lcom/framework/starlib/BaseScriptThread;->showMessage(Ljava/lang/String;II)V

    return-void
.end method

.method public showMessage(IIII)V
    .locals 1

    .line 478
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 479
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->context:Landroid/content/Context;

    invoke-virtual {v0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 480
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/framework/starlib/BaseScriptThread;->showMessage(Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method public showMessage(Ljava/lang/String;)V
    .locals 1

    .line 283
    iput-object p1, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar1:Ljava/lang/String;

    .line 284
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 285
    new-instance v0, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$rToBafY_4MqzP-bI1OYKdJyVmJw;

    invoke-direct {v0, p0}, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$rToBafY_4MqzP-bI1OYKdJyVmJw;-><init>(Lcom/framework/starlib/BaseScriptThread;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public showMessage(Ljava/lang/String;II)V
    .locals 0

    .line 297
    iput-object p1, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar1:Ljava/lang/String;

    .line 298
    iput p2, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar2:I

    .line 299
    iput p3, p0, Lcom/framework/starlib/BaseScriptThread;->showMessageVar3:I

    .line 300
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 301
    new-instance p2, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$S8ERFY76zag1NcYIWOa4KemYU6w;

    invoke-direct {p2, p0}, Lcom/framework/starlib/-$$Lambda$BaseScriptThread$S8ERFY76zag1NcYIWOa4KemYU6w;-><init>(Lcom/framework/starlib/BaseScriptThread;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public showMessage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 462
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 463
    invoke-virtual {p0, p1}, Lcom/framework/starlib/BaseScriptThread;->showMessage(Ljava/lang/String;)V

    return-void
.end method

.method public showMessage(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 2

    .line 467
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 468
    invoke-virtual {p0, p1, p3, p4}, Lcom/framework/starlib/BaseScriptThread;->showMessage(Ljava/lang/String;II)V

    return-void
.end method

.method public swipe(IIIII)V
    .locals 6

    .line 217
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/framework/starlib/service/FloatMonkService;->swipe(IIIII)V

    return-void
.end method

.method public tap(II)V
    .locals 1

    const/16 v0, 0x32

    .line 688
    invoke-virtual {p0, p1, p2, v0}, Lcom/framework/starlib/BaseScriptThread;->tap(III)V

    return-void
.end method

.method public tap(III)V
    .locals 6

    .line 692
    invoke-direct {p0, p1, p2}, Lcom/framework/starlib/BaseScriptThread;->translate(II)Landroid/graphics/Point;

    move-result-object p1

    .line 693
    new-instance p2, Lcom/framework/starlib/core/Request/TouchRequest;

    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, p1, Landroid/graphics/Point;->y:I

    const/16 v1, 0x65

    const/4 v4, 0x0

    move-object v0, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/framework/starlib/core/Request/TouchRequest;-><init>(IIIII)V

    .line 694
    invoke-virtual {p0, p2}, Lcom/framework/starlib/BaseScriptThread;->sendRequest(Ljava/lang/Object;)Ljava/lang/String;

    return-void
.end method

.method public timestamp()J
    .locals 4

    .line 711
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public todayTime()J
    .locals 4

    const-string v0, "GMT+8"

    .line 715
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    const/4 v2, 0x0

    .line 716
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xc

    .line 717
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    .line 718
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xe

    .line 719
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 720
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public touchDown(II)V
    .locals 1

    .line 172
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/service/FloatMonkService;->TouchDown(II)V

    return-void
.end method

.method public touchMove(II)V
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/service/FloatMonkService;->touchMove(II)V

    return-void
.end method

.method public touchUp()V
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/framework/starlib/BaseScriptThread;->mFloatingService:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0}, Lcom/framework/starlib/service/FloatMonkService;->TouchUp()V

    return-void
.end method
