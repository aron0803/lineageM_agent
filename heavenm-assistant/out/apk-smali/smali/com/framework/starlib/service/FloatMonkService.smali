.class public abstract Lcom/framework/starlib/service/FloatMonkService;
.super Landroid/app/Service;
.source "FloatMonkService.java"

# interfaces
.implements Lcom/framework/starlib/FloatCallBack;


# instance fields
.field public MchannelPort:I

.field public mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

.field private mHasShown:Z

.field private mHomeKeyReceiver:Lcom/framework/starlib/receiver/HomeWatcherReceiver;

.field public mViewPagerAdapter:Lcom/framework/starlib/util/ViewPagerAdapter;

.field private mWindowManager:Landroid/view/WindowManager;

.field private newtoastExold:Lcom/framework/starlib/view/NewToastEx_old;

.field private newtoastInitEx:Lcom/framework/starlib/view/NewToastInitEx;

.field public showMessageVar1:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput v0, p0, Lcom/framework/starlib/service/FloatMonkService;->MchannelPort:I

    const-string v0, ""

    .line 65
    iput-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->showMessageVar1:Ljava/lang/String;

    return-void
.end method

.method private getAvailablePort()I
    .locals 2

    .line 619
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/16 v1, 0xfa0

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/lit16 v0, v0, 0x1770

    .line 623
    :goto_0
    :try_start_0
    new-instance v1, Ljava/net/ServerSocket;

    invoke-direct {v1, v0}, Ljava/net/ServerSocket;-><init>(I)V

    invoke-virtual {v1}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v1

    .line 626
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private getObtainNumber(Landroid/content/Context;)I
    .locals 2

    const/4 v0, 0x0

    .line 285
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "daytask_obtain_number"

    invoke-static {p1, v1, v0}, Lcom/framework/starlib/util/SpUtil;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method private getWindowManager(Landroid/content/Context;)Landroid/view/WindowManager;
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mWindowManager:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    const-string v0, "window"

    .line 245
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/framework/starlib/service/FloatMonkService;->mWindowManager:Landroid/view/WindowManager;

    .line 247
    :cond_0
    iget-object p1, p0, Lcom/framework/starlib/service/FloatMonkService;->mWindowManager:Landroid/view/WindowManager;

    return-object p1
.end method


# virtual methods
.method public Floathide()V
    .locals 2

    .line 309
    iget-boolean v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mHasShown:Z

    if-eqz v0, :cond_0

    .line 310
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    :cond_0
    const/4 v0, 0x0

    .line 311
    iput-boolean v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mHasShown:Z

    return-void
.end method

.method public Floatshow()V
    .locals 3

    .line 315
    iget-boolean v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mHasShown:Z

    if-nez v0, :cond_0

    .line 316
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iget-object v2, v1, Lcom/framework/starlib/view/FloatLayout;->wmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    const/4 v0, 0x1

    .line 317
    iput-boolean v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mHasShown:Z

    return-void
.end method

.method public GetIsHPBarVisible()Z
    .locals 1

    .line 430
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iget-boolean v0, v0, Lcom/framework/starlib/view/FloatLayout;->IsHPBarVisible:Z

    return v0
.end method

.method public GetIsShowingPauseButton()Z
    .locals 1

    .line 409
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->GetIsShowingPauseButton()Z

    move-result v0

    return v0
.end method

.method public GetRunButtonType()I
    .locals 1

    .line 462
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iget v0, v0, Lcom/framework/starlib/view/FloatLayout;->RunButtonType:I

    return v0
.end method

.method public HideshowInitMessage()V
    .locals 1

    .line 504
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->newtoastInitEx:Lcom/framework/starlib/view/NewToastInitEx;

    if-nez v0, :cond_0

    .line 505
    new-instance v0, Lcom/framework/starlib/view/NewToastInitEx;

    invoke-direct {v0, p0}, Lcom/framework/starlib/view/NewToastInitEx;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->newtoastInitEx:Lcom/framework/starlib/view/NewToastInitEx;

    .line 508
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->newtoastInitEx:Lcom/framework/starlib/view/NewToastInitEx;

    invoke-virtual {v0}, Lcom/framework/starlib/view/NewToastInitEx;->hide()V

    return-void
.end method

.method public NewShowToast(Ljava/lang/String;)V
    .locals 0

    .line 525
    invoke-virtual {p0, p1}, Lcom/framework/starlib/service/FloatMonkService;->NewshowMessage(Ljava/lang/String;)V

    return-void
.end method

.method public NewshowInitMessage(Ljava/lang/String;)V
    .locals 2

    .line 490
    iput-object p1, p0, Lcom/framework/starlib/service/FloatMonkService;->showMessageVar1:Ljava/lang/String;

    .line 493
    iget-object p1, p0, Lcom/framework/starlib/service/FloatMonkService;->newtoastInitEx:Lcom/framework/starlib/view/NewToastInitEx;

    if-nez p1, :cond_0

    .line 494
    new-instance p1, Lcom/framework/starlib/view/NewToastInitEx;

    invoke-direct {p1, p0}, Lcom/framework/starlib/view/NewToastInitEx;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/framework/starlib/service/FloatMonkService;->newtoastInitEx:Lcom/framework/starlib/view/NewToastInitEx;

    .line 497
    :cond_0
    iget-object p1, p0, Lcom/framework/starlib/service/FloatMonkService;->newtoastInitEx:Lcom/framework/starlib/view/NewToastInitEx;

    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->showMessageVar1:Ljava/lang/String;

    const/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1}, Lcom/framework/starlib/view/NewToastInitEx;->show(Ljava/lang/CharSequence;I)V

    return-void
.end method

.method public NewshowMessage(Ljava/lang/String;)V
    .locals 1

    .line 513
    iput-object p1, p0, Lcom/framework/starlib/service/FloatMonkService;->showMessageVar1:Ljava/lang/String;

    .line 514
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 515
    new-instance v0, Lcom/framework/starlib/service/-$$Lambda$FloatMonkService$Qs7Uhxf82AdsjZHDNJNLuBVK2JQ;

    invoke-direct {v0, p0}, Lcom/framework/starlib/service/-$$Lambda$FloatMonkService$Qs7Uhxf82AdsjZHDNJNLuBVK2JQ;-><init>(Lcom/framework/starlib/service/FloatMonkService;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public NewshowMessage(Ljava/lang/String;II)V
    .locals 1

    .line 397
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0, p1, p2, p3}, Lcom/framework/starlib/view/FloatLayout;->NewshowMessage(Ljava/lang/String;II)V

    return-void
.end method

.method public Oldtap(II)V
    .locals 1

    .line 366
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/FloatLayout;->Oldtap(II)V

    return-void
.end method

.method protected abstract OnScriptRun()V
.end method

.method protected abstract OnScriptStop()V
.end method

.method public abstract OnSettingLoad()V
.end method

.method public abstract OnSettingSave()V
.end method

.method public ReStartService()Z
    .locals 4

    .line 567
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/framework/starlib/service/FloatMonkService;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/libcapsc.so"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 568
    invoke-direct {p0}, Lcom/framework/starlib/service/FloatMonkService;->getAvailablePort()I

    move-result v1

    iput v1, p0, Lcom/framework/starlib/service/FloatMonkService;->MchannelPort:I

    .line 569
    invoke-virtual {p0}, Lcom/framework/starlib/service/FloatMonkService;->getAppProcess()Ljava/lang/String;

    move-result-object v1

    .line 570
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "export CLASSPATH="

    .line 571
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/framework/starlib/service/FloatMonkService;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "exec "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/system/bin"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/framework/starlib/core/CoreService;->CLASS_NAME:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/framework/starlib/service/FloatMonkService;->MchannelPort:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 574
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[+]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[+]startService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const-string v1, "su"

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 578
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 579
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 580
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    .line 581
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    .line 584
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public SendRefreshHPBar(ZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 6

    .line 391
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/framework/starlib/view/FloatLayout;->SendRefreshHPBar(ZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public SendSetPauseImageStart()V
    .locals 1

    .line 383
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->SendSetPauseImageStart()V

    return-void
.end method

.method public SendSetPauseImageStop()V
    .locals 1

    .line 386
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->SendSetPauseImageStop()V

    return-void
.end method

.method public SetIsShowingPauseButton(Z)V
    .locals 1

    .line 425
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/view/FloatLayout;->SetIsShowingPauseButton(Z)V

    return-void
.end method

.method public Time()J
    .locals 2

    .line 530
    invoke-virtual {p0}, Lcom/framework/starlib/service/FloatMonkService;->timestamp()J

    move-result-wide v0

    return-wide v0
.end method

.method public TouchDown(II)V
    .locals 1

    .line 346
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/FloatLayout;->TouchDown(II)V

    return-void
.end method

.method public TouchUp()V
    .locals 1

    .line 353
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->TouchUp()V

    return-void
.end method

.method public TracePrint(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public addObtainNumer()V
    .locals 1

    .line 132
    invoke-virtual {p0, p0}, Lcom/framework/starlib/service/FloatMonkService;->addObtainNumer(Landroid/content/Context;)V

    const/4 v0, 0x4

    .line 133
    invoke-virtual {p0, v0}, Lcom/framework/starlib/service/FloatMonkService;->guideUser(I)V

    return-void
.end method

.method public addObtainNumer(Landroid/content/Context;)V
    .locals 3

    const/4 v0, 0x0

    .line 269
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "daytask_obtain_number"

    invoke-static {p1, v2, v1}, Lcom/framework/starlib/util/SpUtil;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gez v1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    add-int/lit8 v0, v0, 0x1

    .line 274
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1, v2, v0}, Lcom/framework/starlib/util/SpUtil;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public addView(Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mViewPagerAdapter:Lcom/framework/starlib/util/ViewPagerAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/util/ViewPagerAdapter;->addView(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public captureScreen()Landroid/graphics/Bitmap;
    .locals 1

    .line 334
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->captureScreen()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public checkRedDot(Landroid/content/Context;)V
    .locals 1

    .line 254
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    if-nez v0, :cond_0

    return-void

    .line 256
    :cond_0
    invoke-direct {p0, p1}, Lcom/framework/starlib/service/FloatMonkService;->getObtainNumber(Landroid/content/Context;)I

    return-void
.end method

.method public cmpColorEx(Ljava/lang/String;F)Z
    .locals 1

    .line 338
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/FloatLayout;->cmpColorEx(Ljava/lang/String;F)Z

    move-result p1

    return p1
.end method

.method public createFloatWindow(Landroid/content/Context;)V
    .locals 1

    .line 176
    invoke-direct {p0, p1}, Lcom/framework/starlib/service/FloatMonkService;->getWindowManager(Landroid/content/Context;)Landroid/view/WindowManager;

    .line 178
    new-instance v0, Lcom/framework/starlib/service/FloatMonkService$1;

    invoke-direct {v0, p0, p1, p0}, Lcom/framework/starlib/service/FloatMonkService$1;-><init>(Lcom/framework/starlib/service/FloatMonkService;Landroid/content/Context;Lcom/framework/starlib/service/FloatMonkService;)V

    iput-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    const/4 v0, 0x1

    .line 220
    iput-boolean v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mHasShown:Z

    .line 224
    invoke-virtual {p0, p1}, Lcom/framework/starlib/service/FloatMonkService;->checkRedDot(Landroid/content/Context;)V

    return-void
.end method

.method protected abstract createSettingView(Landroid/view/LayoutInflater;)V
.end method

.method public getAppProcess()Ljava/lang/String;
    .locals 2

    .line 609
    new-instance v0, Ljava/io/File;

    const-string v1, "/system/bin/app_process64"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "app_process64"

    goto :goto_0

    .line 611
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/system/bin/app_process32"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "app_process32"

    goto :goto_0

    :cond_1
    const-string v0, "app_process"

    :goto_0
    return-object v0
.end method

.method public getColorNum(IIIILjava/lang/String;F)I
    .locals 7

    .line 342
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/framework/starlib/view/FloatLayout;->getColorNum(IIIILjava/lang/String;F)I

    move-result p1

    return p1
.end method

.method public getPixelColor(II)Ljava/lang/String;
    .locals 1

    .line 330
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/FloatLayout;->getPixelColor(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public abstract getSettingLayoutResId()I
.end method

.method public getSettingWindow()Landroid/view/ViewGroup;
    .locals 1

    .line 321
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->getSettingWindow()Landroid/view/ViewGroup;

    move-result-object v0

    return-object v0
.end method

.method public getSildeTab()Lcom/flyco/tablayout/SlidingTabLayout;
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iget-object v0, v0, Lcom/framework/starlib/view/FloatLayout;->SildeTab:Lcom/flyco/tablayout/SlidingTabLayout;

    return-object v0
.end method

.method public getViewAdapter()Lcom/framework/starlib/util/ViewPagerAdapter;
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mViewPagerAdapter:Lcom/framework/starlib/util/ViewPagerAdapter;

    return-object v0
.end method

.method public getViewPager()Landroidx/viewpager/widget/ViewPager;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iget-object v0, v0, Lcom/framework/starlib/view/FloatLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-object v0
.end method

.method public guideUser(I)V
    .locals 0

    .line 107
    invoke-virtual {p0, p0}, Lcom/framework/starlib/service/FloatMonkService;->updataRedAndDialog(Landroid/content/Context;)V

    return-void
.end method

.method public hide()V
    .locals 0

    .line 116
    invoke-virtual {p0}, Lcom/framework/starlib/service/FloatMonkService;->hide()V

    return-void
.end method

.method public inputText(Ljava/lang/String;)V
    .locals 1

    .line 356
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/view/FloatLayout;->inputText(Ljava/lang/String;)V

    return-void
.end method

.method public isPaused()Z
    .locals 1

    .line 326
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->isPaused()Z

    move-result v0

    return v0
.end method

.method public keepCapture()V
    .locals 1

    .line 373
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->keepCapture()V

    return-void
.end method

.method public keyPress(I)V
    .locals 1

    .line 359
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/view/FloatLayout;->keyPress(I)V

    return-void
.end method

.method public killApp(Ljava/lang/String;)V
    .locals 1

    .line 380
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/view/FloatLayout;->killApp(Ljava/lang/String;)V

    return-void
.end method

.method protected killServer()V
    .locals 4

    .line 414
    :goto_0
    invoke-static {}, Lcom/framework/starlib/util/ProcessUtils;->getAppProcess()Ljava/lang/String;

    move-result-object v0

    .line 415
    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v0

    if-gtz v0, :cond_0

    return-void

    .line 420
    :cond_0
    iget-object v1, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "kill "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/framework/starlib/view/FloatLayout;->Execute(Ljava/lang/String;)Ljava/util/List;

    goto :goto_0
.end method

.method public synthetic lambda$NewshowMessage$1$FloatMonkService()V
    .locals 3

    .line 516
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->newtoastExold:Lcom/framework/starlib/view/NewToastEx_old;

    if-nez v0, :cond_0

    .line 517
    new-instance v0, Lcom/framework/starlib/view/NewToastEx_old;

    invoke-direct {v0, p0}, Lcom/framework/starlib/view/NewToastEx_old;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->newtoastExold:Lcom/framework/starlib/view/NewToastEx_old;

    .line 520
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->newtoastExold:Lcom/framework/starlib/view/NewToastEx_old;

    iget-object v1, p0, Lcom/framework/starlib/service/FloatMonkService;->showMessageVar1:Ljava/lang/String;

    const/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2}, Lcom/framework/starlib/view/NewToastEx_old;->show(Ljava/lang/CharSequence;I)V

    return-void
.end method

.method public synthetic lambda$showMsgBox$0$FloatMonkService(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 469
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 p2, 0x0

    check-cast p2, Landroid/content/DialogInterface$OnClickListener;

    const-string v0, "\u78ba\u5b9a"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 472
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p2, v0, :cond_0

    .line 473
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v0, 0x7f6

    invoke-virtual {p2, v0}, Landroid/view/Window;->setType(I)V

    goto :goto_0

    .line 474
    :cond_0
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p2, v0, :cond_1

    .line 475
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Landroid/view/Window;->setType(I)V

    goto :goto_0

    .line 476
    :cond_1
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x18

    if-lt p2, v0, :cond_2

    .line 477
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v0, 0x7d3

    invoke-virtual {p2, v0}, Landroid/view/Window;->setType(I)V

    goto :goto_0

    .line 479
    :cond_2
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v0, 0x7d5

    invoke-virtual {p2, v0}, Landroid/view/Window;->setType(I)V

    .line 482
    :goto_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public largeLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 599
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "[+]"

    const/16 v2, 0x1f4

    if-le v0, v2, :cond_0

    .line 600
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

    .line 601
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/framework/starlib/service/FloatMonkService;->largeLog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 603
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

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 68
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 72
    invoke-static {}, Lcom/framework/starlib/FloatActionController;->getInstance()Lcom/framework/starlib/FloatActionController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/framework/starlib/FloatActionController;->registerCallLittleMonk(Lcom/framework/starlib/FloatCallBack;)V

    .line 74
    new-instance v0, Lcom/framework/starlib/receiver/HomeWatcherReceiver;

    invoke-direct {v0}, Lcom/framework/starlib/receiver/HomeWatcherReceiver;-><init>()V

    iput-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mHomeKeyReceiver:Lcom/framework/starlib/receiver/HomeWatcherReceiver;

    .line 75
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 76
    iget-object v1, p0, Lcom/framework/starlib/service/FloatMonkService;->mHomeKeyReceiver:Lcom/framework/starlib/receiver/HomeWatcherReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/framework/starlib/service/FloatMonkService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 80
    invoke-virtual {p0, p0}, Lcom/framework/starlib/service/FloatMonkService;->createFloatWindow(Landroid/content/Context;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 94
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 97
    invoke-virtual {p0}, Lcom/framework/starlib/service/FloatMonkService;->removeFloatWindowManager()V

    .line 99
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mHomeKeyReceiver:Lcom/framework/starlib/receiver/HomeWatcherReceiver;

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {p0, v0}, Lcom/framework/starlib/service/FloatMonkService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    return-void
.end method

.method public abstract onScriptEnd()V
.end method

.method public releaseCapture()V
    .locals 1

    .line 376
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->releaseCapture()V

    return-void
.end method

.method public removeFloatWindowManager()V
    .locals 2

    .line 233
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    .line 234
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0}, Lcom/framework/starlib/view/FloatLayout;->isAttachedToWindow()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 236
    :goto_0
    iget-boolean v1, p0, Lcom/framework/starlib/service/FloatMonkService;->mHasShown:Z

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mWindowManager:Landroid/view/WindowManager;

    if-eqz v0, :cond_1

    .line 237
    iget-object v1, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method public setObtainNumber(I)V
    .locals 0

    .line 141
    invoke-virtual {p0, p0, p1}, Lcom/framework/starlib/service/FloatMonkService;->setObtainNumber(Landroid/content/Context;I)V

    return-void
.end method

.method public setObtainNumber(Landroid/content/Context;I)V
    .locals 1

    if-gez p2, :cond_0

    const/4 p2, 0x0

    .line 295
    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "daytask_obtain_number"

    invoke-static {p1, v0, p2}, Lcom/framework/starlib/util/SpUtil;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    .line 296
    invoke-virtual {p0, p1}, Lcom/framework/starlib/service/FloatMonkService;->checkRedDot(Landroid/content/Context;)V

    return-void
.end method

.method public setPauseVisibility(Z)V
    .locals 1

    .line 435
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/view/FloatLayout;->setPauseVisibility(Z)V

    return-void
.end method

.method public show()V
    .locals 0

    .line 124
    invoke-virtual {p0}, Lcom/framework/starlib/service/FloatMonkService;->Floatshow()V

    return-void
.end method

.method public showMsgBox(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "igcps"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_skipmsgbox

    .line 467
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 468
    new-instance v1, Lcom/framework/starlib/service/-$$Lambda$FloatMonkService$RVKm9zVq1IBdR7wZT6Uv5j7WtWQ;

    invoke-direct {v1, p0, p1, p2}, Lcom/framework/starlib/service/-$$Lambda$FloatMonkService$RVKm9zVq1IBdR7wZT6Uv5j7WtWQ;-><init>(Lcom/framework/starlib/service/FloatMonkService;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_skipmsgbox
    return-void
.end method

.method public startScript()V
    .locals 3

    .line 439
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/framework/starlib/view/FloatLayout;->setPauseVisibility(Z)V

    .line 440
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iget-object v0, v0, Lcom/framework/starlib/view/FloatLayout;->RunButton:Landroid/widget/Button;

    const-string v2, "\u4e2d\u6b62"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 441
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iput v1, v0, Lcom/framework/starlib/view/FloatLayout;->RunButtonType:I

    .line 442
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iget-object v0, v0, Lcom/framework/starlib/view/FloatLayout;->mFloatMainIcon:Landroid/widget/ImageView;

    sget v1, Lcom/framework/starlib/R$drawable;->ic_floating_size_running:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method protected startService()Z
    .locals 4

    .line 538
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/framework/starlib/service/FloatMonkService;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/libcapsc.so"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 539
    invoke-direct {p0}, Lcom/framework/starlib/service/FloatMonkService;->getAvailablePort()I

    move-result v1

    iput v1, p0, Lcom/framework/starlib/service/FloatMonkService;->MchannelPort:I

    .line 540
    invoke-virtual {p0}, Lcom/framework/starlib/service/FloatMonkService;->getAppProcess()Ljava/lang/String;

    move-result-object v1

    .line 541
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "export CLASSPATH="

    .line 542
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/framework/starlib/service/FloatMonkService;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "exec "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/system/bin"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/framework/starlib/core/CoreService;->CLASS_NAME:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/framework/starlib/service/FloatMonkService;->MchannelPort:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 545
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[+]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[+]startService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 549
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const-string v1, "su"

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 550
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 551
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 552
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    .line 553
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    .line 556
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public stopScript()V
    .locals 3

    .line 447
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/framework/starlib/view/FloatLayout;->setPauseVisibility(Z)V

    .line 448
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iget-object v0, v0, Lcom/framework/starlib/view/FloatLayout;->mFloatView:Landroid/widget/ImageView;

    sget v2, Lcom/framework/starlib/R$mipmap;->btn_pause:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 449
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iput v1, v0, Lcom/framework/starlib/view/FloatLayout;->FloatIconType:I

    .line 450
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iget-object v0, v0, Lcom/framework/starlib/view/FloatLayout;->RunButton:Landroid/widget/Button;

    const-string v2, "\u958b\u59cb"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 451
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iput v1, v0, Lcom/framework/starlib/view/FloatLayout;->RunButtonType:I

    .line 452
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iget-object v0, v0, Lcom/framework/starlib/view/FloatLayout;->mFloatMainIcon:Landroid/widget/ImageView;

    sget v1, Lcom/framework/starlib/R$drawable;->ic_floating_size:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 455
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iget-object v0, v0, Lcom/framework/starlib/view/FloatLayout;->newtoastEx:Lcom/framework/starlib/view/NewToastEx;

    if-eqz v0, :cond_0

    .line 456
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    iget-object v0, v0, Lcom/framework/starlib/view/FloatLayout;->newtoastEx:Lcom/framework/starlib/view/NewToastEx;

    invoke-virtual {v0}, Lcom/framework/starlib/view/NewToastEx;->StopTimer()V

    .line 457
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/framework/starlib/view/FloatLayout;->newtoastEx:Lcom/framework/starlib/view/NewToastEx;

    :cond_0
    return-void
.end method

.method public swipe(IIIII)V
    .locals 6

    .line 370
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/framework/starlib/view/FloatLayout;->swipe(IIIII)V

    return-void
.end method

.method public tap(II)V
    .locals 1

    .line 362
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/FloatLayout;->tap(II)V

    return-void
.end method

.method public timestamp()J
    .locals 4

    .line 533
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public touchMove(II)V
    .locals 1

    .line 349
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService;->mFloatLayout:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {v0, p1, p2}, Lcom/framework/starlib/view/FloatLayout;->touchMove(II)V

    return-void
.end method

.method public updataRedAndDialog(Landroid/content/Context;)V
    .locals 0

    .line 305
    invoke-virtual {p0, p1}, Lcom/framework/starlib/service/FloatMonkService;->checkRedDot(Landroid/content/Context;)V

    return-void
.end method
