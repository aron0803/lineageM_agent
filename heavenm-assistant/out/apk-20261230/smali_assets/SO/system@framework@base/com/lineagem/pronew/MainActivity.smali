.class public Lcom/lineagem/pronew/MainActivity;
.super Lcom/framework/starlib/BotMainActivity;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lineagem/pronew/MainActivity$UpdateVersionTask;,
        Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;,
        Lcom/lineagem/pronew/MainActivity$ScreenReaderObjects;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final REQUEST_OVERLAY_PERMISSION:I = 0x3e9


# instance fields
.field public IMEI:Ljava/lang/String;

.field public IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

.field private IsCheckingUpdate:Z

.field private IsClosedWelcomwPage:Z

.field private NowRunningService:Landroid/content/Intent;

.field private StopedNotice:Z

.field public deviceIMSI:Ljava/lang/String;

.field private grantResults:[I

.field private pendingOverlayMessage:Ljava/lang/String;

.field private pendingServiceStart:Z

.field private requestCode:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 107
    invoke-direct {p0}, Lcom/framework/starlib/BotMainActivity;-><init>()V

    const/4 v0, 0x0

    .line 109
    iput-object v0, p0, Lcom/lineagem/pronew/MainActivity;->NowRunningService:Landroid/content/Intent;

    const-string v1, ""

    .line 110
    iput-object v1, p0, Lcom/lineagem/pronew/MainActivity;->deviceIMSI:Ljava/lang/String;

    iput-object v1, p0, Lcom/lineagem/pronew/MainActivity;->IMEI:Ljava/lang/String;

    .line 111
    new-instance v1, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    invoke-direct {v1}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;-><init>()V

    iput-object v1, p0, Lcom/lineagem/pronew/MainActivity;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    .line 116
    iput-object v0, p0, Lcom/lineagem/pronew/MainActivity;->pendingOverlayMessage:Ljava/lang/String;

    const/4 v0, 0x0

    .line 117
    iput-boolean v0, p0, Lcom/lineagem/pronew/MainActivity;->IsClosedWelcomwPage:Z

    iput-boolean v0, p0, Lcom/lineagem/pronew/MainActivity;->StopedNotice:Z

    iput-boolean v0, p0, Lcom/lineagem/pronew/MainActivity;->IsCheckingUpdate:Z

    .line 118
    iput-boolean v0, p0, Lcom/lineagem/pronew/MainActivity;->pendingServiceStart:Z

    return-void
.end method

.method static synthetic access$002(Lcom/lineagem/pronew/MainActivity;Z)Z
    .locals 0

    .line 107
    iput-boolean p1, p0, Lcom/lineagem/pronew/MainActivity;->IsCheckingUpdate:Z

    return p1
.end method

.method static synthetic access$100(Lcom/lineagem/pronew/MainActivity;)Z
    .locals 0

    .line 107
    iget-boolean p0, p0, Lcom/lineagem/pronew/MainActivity;->StopedNotice:Z

    return p0
.end method

.method static synthetic access$102(Lcom/lineagem/pronew/MainActivity;Z)Z
    .locals 0

    .line 107
    iput-boolean p1, p0, Lcom/lineagem/pronew/MainActivity;->StopedNotice:Z

    return p1
.end method

.method static synthetic access$200(Lcom/lineagem/pronew/MainActivity;)Z
    .locals 0

    .line 107
    iget-boolean p0, p0, Lcom/lineagem/pronew/MainActivity;->IsClosedWelcomwPage:Z

    return p0
.end method

.method private copyFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 497
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const/4 v1, 0x0

    .line 503
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 504
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x400

    new-array v2, v2, [B

    .line 508
    :goto_0
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 509
    invoke-virtual {v0, v2, v1, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 511
    :cond_0
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 513
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 514
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    const-string v0, "OCww"

    .line 517
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 519
    :goto_1
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2, v1}, Ljava/io/File;->setExecutable(ZZ)Z

    return-void
.end method

.method public static synthetic lambda$mMR7-80wKTW-HXxwUJ-kSVo7EPE(Lcom/lineagem/pronew/MainActivity;)Z
    .locals 0

    invoke-virtual {p0}, Lcom/framework/starlib/BotMainActivity;->requestCaptureScreen()Z

    move-result p0

    return p0
.end method

.method private startBotService()V
    .locals 3

    .line 255
    invoke-static {}, Lcom/framework/starlib/FloatActionController;->getInstance()Lcom/framework/starlib/FloatActionController;

    move-result-object v0

    iget-object v1, p0, Lcom/lineagem/pronew/MainActivity;->Screenreader:Landroid/media/ImageReader;

    iget-object v2, p0, Lcom/lineagem/pronew/MainActivity;->mMediaProjection:Landroid/media/projection/MediaProjection;

    invoke-virtual {v0, p0, v1, v2}, Lcom/framework/starlib/FloatActionController;->startMonkServer(Landroid/content/Context;Landroid/media/ImageReader;Landroid/media/projection/MediaProjection;)V

    .line 256
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "BQAEIQ=="

    .line 257
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/lineagem/pronew/MainActivity;->deviceIMSI:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "BQASIQ=="

    .line 258
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/lineagem/pronew/MainActivity;->IMEI:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "Hy4lDQQaDA=="

    .line 259
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/lineagem/pronew/ScreenMetrics;->getScreenWidth()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "Hy4lDQQaDQ=="

    .line 260
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/lineagem/pronew/ScreenMetrics;->getScreenHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KCg5GwgALSwVLQ=="

    .line 261
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/lineagem/pronew/ScreenMetrics;->getDeviceScreenDensity()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 262
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->ReleaseGamePlugin()V

    const/4 v1, 0x1

    .line 263
    iput-boolean v1, p0, Lcom/lineagem/pronew/MainActivity;->IsClosedWelcomwPage:Z

    .line 264
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    .line 265
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 267
    :cond_0
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 269
    :goto_0
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->StartOnePixel()V

    .line 270
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->finish()V

    return-void
.end method

.method private startFloatingServiceEarly()V
    .locals 3

    .line 245
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "BQAEIQ=="

    .line 246
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/lineagem/pronew/MainActivity;->deviceIMSI:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "BQASIQ=="

    .line 247
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/lineagem/pronew/MainActivity;->IMEI:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "Hy4lDQQaDA=="

    .line 248
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/lineagem/pronew/ScreenMetrics;->getScreenWidth()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "Hy4lDQQaDQ=="

    .line 249
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/lineagem/pronew/ScreenMetrics;->getScreenHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KCg5GwgALSwVLQ=="

    .line 250
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/lineagem/pronew/ScreenMetrics;->getDeviceScreenDensity()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 251
    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method


# virtual methods
.method public ChangedOrientation()V
    .locals 9

    .line 283
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const v1, 0x7f0800b8

    const/16 v2, 0x118

    const v3, 0x7f07007f

    const v4, 0x7f0801c2

    const-string v5, "IyMUBw8SPQ8QNhQXAgYAJFpRXFYpKQ=="

    const v6, 0x7f0800b9

    const/4 v7, 0x0

    const/4 v8, 0x2

    if-ne v0, v8, :cond_0

    .line 285
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "IyMUBw8SPQ8QNhQXAgYAJFpRXFYpKW0zSimywc5k"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v0, v5}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    invoke-virtual {p0, v4}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    const v4, 0x7f070060

    .line 288
    invoke-virtual {v0, v4}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    .line 290
    invoke-virtual {p0, v6}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 291
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 293
    invoke-virtual {p0, v6}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 294
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v4, 0x50

    invoke-direct {v3, v2, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x1a4

    const/16 v4, 0x15e

    .line 295
    invoke-virtual {v3, v2, v4, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 296
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 298
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 299
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v2, 0xb4

    const/16 v3, 0x2d

    invoke-direct {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x352

    const/16 v3, 0x1c2

    .line 300
    invoke-virtual {v1, v2, v3, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 301
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 306
    :cond_0
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v8, 0x1

    if-ne v0, v8, :cond_1

    .line 308
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "IyMUBw8SPQ8QNhQXAgYAJFpRXFYpKW0zSimz89Fk"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v0, v5}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    invoke-virtual {p0, v4}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    const v4, 0x7f07005f

    .line 311
    invoke-virtual {v0, v4}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    .line 313
    invoke-virtual {p0, v6}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 314
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 317
    invoke-virtual {p0, v6}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 318
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v4, 0x64

    invoke-direct {v3, v2, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xdc

    const/16 v4, 0x2da

    .line 319
    invoke-virtual {v3, v2, v4, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 320
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 322
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 323
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v2, 0xc8

    const/16 v3, 0x3c

    invoke-direct {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x168

    const/16 v3, 0x398

    .line 324
    invoke-virtual {v1, v2, v3, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 325
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public CheckSuppoetResulotion(III)Z
    .locals 3

    .line 445
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 446
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const v0, -0x4a7b84f2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p2, v0, :cond_1

    const v0, 0x788f713c

    if-eq p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p2, "fX9vWFZGZA=="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const-string p2, "e39nWVNMZA=="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, -0x1

    :goto_1
    if-eqz p1, :cond_3

    if-eq p1, v2, :cond_3

    return v1

    :cond_3
    const/16 p1, 0xf0

    if-eq p3, p1, :cond_5

    const/16 p1, 0x140

    if-ne p3, p1, :cond_4

    goto :goto_2

    :cond_4
    return v1

    :cond_5
    :goto_2
    return v2
.end method

.method public ClearTmpApk()V
    .locals 6

    .line 532
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->getExternalCacheDir()Ljava/io/File;

    move-result-object v0

    .line 533
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 534
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 535
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "YiwnAw=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 536
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public CopyAttachFileToDir(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    const-string v0, "Yw=="

    .line 468
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "LyInEScdOA0qNjEKGQ=="

    .line 472
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 475
    :try_start_0
    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 476
    array-length v3, v1

    const-string v4, "DT4kDRUHdC4MKBBDKAYbCUYN"

    .line 477
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v4, v3}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    array-length v3, v1

    if-nez v3, :cond_0

    .line 479
    invoke-direct {p0, p1, p2}, Lcom/lineagem/pronew/MainActivity;->copyFile(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 482
    :cond_0
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 483
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    .line 484
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ISYzARM="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v4, v5}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 485
    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->mkdir()Z

    const/4 v3, 0x0

    .line 486
    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_2

    .line 487
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v1, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v4, v5}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 488
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, v1, v3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v1, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v4, v5}, Lcom/lineagem/pronew/MainActivity;->copyFile(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 492
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "BWIYSCQMNw0VMBwMBQ=="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_1
    return-void
.end method

.method public GetMyVersionName()Ljava/lang/String;
    .locals 4

    .line 544
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 545
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 548
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 549
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 551
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v3, 0x8

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Ew=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xe

    const/16 v3, 0x11

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 553
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    const-string v0, ""

    return-object v0
.end method

.method public GetMyVersionName3()Ljava/lang/String;
    .locals 1

    .line 560
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->GetMyVersionName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public LogD(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public ReleaseGamePlugin()V
    .locals 3

    const-string v0, "HwI="

    .line 464
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Yyk2HABbMAkRJVo="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Yz8yGw=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/MainActivity;->CopyAttachFileToDir(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getResStr(I)Ljava/lang/String;
    .locals 1

    .line 1064
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$onCreate$0$MainActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 183
    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity;->pendingOverlayMessage:Ljava/lang/String;

    .line 184
    new-instance p1, Landroid/content/Intent;

    const-string p2, "LSMzGg4dMEYWIQEXAgcJFBxRUUUlIjlGLDUaKSIBKiw9LDwrc2ltYQkfGiEyJx0nKw=="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "PCw0AwATMVI="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 185
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/16 p2, 0x3e9

    .line 186
    invoke-virtual {p0, p1, p2}, Lcom/lineagem/pronew/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public synthetic lambda$onCreate$1$MainActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p2, 0x1

    .line 188
    invoke-virtual {p0, p2, p1}, Lcom/lineagem/pronew/MainActivity;->showErrorDialog(ILjava/lang/String;)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 227
    invoke-super {p0, p1, p2, p3}, Lcom/framework/starlib/BotMainActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p3, 0x1

    const/16 v0, 0x3e9

    if-ne p1, v0, :cond_0

    .line 229
    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity;->pendingOverlayMessage:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 230
    invoke-virtual {p0, p3, v0}, Lcom/lineagem/pronew/MainActivity;->showErrorDialog(ILjava/lang/String;)V

    const/4 v0, 0x0

    .line 231
    iput-object v0, p0, Lcom/lineagem/pronew/MainActivity;->pendingOverlayMessage:Ljava/lang/String;

    :cond_0
    if-ne p1, p3, :cond_1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    .line 236
    iget-boolean p1, p0, Lcom/lineagem/pronew/MainActivity;->pendingServiceStart:Z

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 237
    iput-boolean p1, p0, Lcom/lineagem/pronew/MainActivity;->pendingServiceStart:Z

    .line 238
    invoke-direct {p0}, Lcom/lineagem/pronew/MainActivity;->startBotService()V

    :cond_1
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 347
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const v3, 0x7f0800b8

    if-ne v0, v3, :cond_0

    .line 348
    iget-boolean p1, p0, Lcom/lineagem/pronew/MainActivity;->IsCheckingUpdate:Z

    if-nez p1, :cond_7

    const p1, 0x7f08020b

    .line 349
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const-string v0, "bG13jsvWsvfAo/zrjfXCg4qdHB9i"

    .line 350
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p1, "ASw+BiAXIAETLQEa"

    .line 352
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "F2YKKwkRNwMpJQEGGB04AkBDW14i"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    new-instance p1, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    invoke-direct {p1, p0, p0}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;-><init>(Lcom/lineagem/pronew/MainActivity;Lcom/lineagem/pronew/MainActivity;)V

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "JDkjGFtbexwRKQEERQAJBEJDHFIjIHgBDxAxEEolABcDRgkCRm9EVD4+PgcPKzgBCy9KFxIZC1pTQFk="

    .line 354
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v2

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto/16 :goto_2

    .line 358
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0800b9

    if-ne p1, v0, :cond_7

    .line 359
    invoke-static {}, Lcom/framework/starlib/permission/FloatPermissionManager;->getInstance()Lcom/framework/starlib/permission/FloatPermissionManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/framework/starlib/permission/FloatPermissionManager;->applyFloatWindow(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 361
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 366
    :cond_1
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->requestDrawOverlays()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 367
    invoke-static {p0}, Lcom/lineagem/pronew/ScreenMetrics;->initIfNeeded(Landroid/content/Context;)V

    const-string p1, "LSMzGg4dMEYVIQcOAhodDl1eHGMJDBM3MTwbJiAbJjcqPSs="

    .line 368
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_3

    .line 370
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    new-array v0, v1, [Ljava/lang/String;

    .line 374
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    invoke-static {p0, v0, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_0

    :cond_3
    const-string p1, "PCU4BgQ="

    .line 378
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    .line 380
    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/MainActivity;->deviceIMSI:Ljava/lang/String;

    .line 390
    :goto_0
    invoke-static {}, Lcom/topjohnwu/superuser/Shell;->rootAccess()Z

    move-result p1

    const/4 v0, 0x0

    const-string v2, "q+/tjc/u"

    const v3, 0x108009b

    if-nez p1, :cond_4

    .line 391
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "pOX6jePtsvTPFjosPw=="

    .line 392
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "quf1jtnYseDVoMjDjPPqj5qd17PVq8vCMzsbPEms3uiO7OaCvabXj9sfGCc1kvjijN3lhu3kh+a52JO9q8TujdbR"

    .line 393
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 394
    invoke-virtual {p1, v3}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 395
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 397
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 398
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_2

    .line 401
    :cond_4
    invoke-static {}, Lcom/lineagem/pronew/ScreenMetrics;->getScreenWidth()I

    move-result p1

    invoke-static {}, Lcom/lineagem/pronew/ScreenMetrics;->getScreenHeight()I

    move-result v4

    invoke-static {}, Lcom/lineagem/pronew/ScreenMetrics;->getDeviceScreenDensity()I

    move-result v5

    invoke-virtual {p0, p1, v4, v5}, Lcom/lineagem/pronew/MainActivity;->CheckSuppoetResulotion(III)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_1

    .line 405
    :cond_5
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 406
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "qPXajvXbsufRo+DVjuDjgrq22o/kqtnvSVQ="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/lineagem/pronew/ScreenMetrics;->getScreenWidth()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "NA=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/lineagem/pronew/ScreenMetrics;->getScreenHeight()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "bAkHIVs="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/lineagem/pronew/ScreenMetrics;->getDeviceScreenDensity()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "ZQ=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v4, "pOvWjNzLs/zNo/zajt7LgKi017vTpdTVjsjYgM7PkNPsjObh2o6a1sLKs9fPksDRgsbPWWFYXF8CSAUDfG1lXFEQJAFFZJPr/UlOUAAASgB+dWdIUkZkDBUtfw=="

    .line 407
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 409
    invoke-virtual {p1, v3}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 410
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 412
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 413
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 422
    :goto_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1f

    if-lt p1, v0, :cond_6

    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity;->mMediaProjection:Landroid/media/projection/MediaProjection;

    if-nez p1, :cond_6

    .line 423
    iput-boolean v1, p0, Lcom/lineagem/pronew/MainActivity;->pendingServiceStart:Z

    .line 427
    invoke-direct {p0}, Lcom/lineagem/pronew/MainActivity;->startFloatingServiceEarly()V

    .line 430
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/lineagem/pronew/-$$Lambda$MainActivity$mMR7-80wKTW-HXxwUJ-kSVo7EPE;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/-$$Lambda$MainActivity$mMR7-80wKTW-HXxwUJ-kSVo7EPE;-><init>(Lcom/lineagem/pronew/MainActivity;)V

    const-wide/16 v1, 0x12c

    .line 431
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    .line 433
    :cond_6
    invoke-direct {p0}, Lcom/lineagem/pronew/MainActivity;->startBotService()V

    :cond_7
    :goto_2
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 276
    invoke-super {p0, p1}, Lcom/framework/starlib/BotMainActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 278
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->ChangedOrientation()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 131
    invoke-super {p0, p1}, Lcom/framework/starlib/BotMainActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0a001c

    .line 132
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/MainActivity;->setContentView(I)V

    const-string p1, "ASw+BiAXIAETLQEa"

    .line 135
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "F2YKBw83Jg0EMBBCSkg="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->ChangedOrientation()V

    .line 139
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "F2YKKw0RNRoxKQUiGwI="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->ClearTmpApk()V

    .line 144
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->GetMyVersionName()Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f08020b

    .line 145
    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 146
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "q9jhjej5s+HtounPg/DxgLCKCA=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "F2YKKwkRNwMpJQEGGB04AkBDW14i"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/MainActivity;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    new-instance p1, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;

    invoke-direct {p1, p0, p0}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;-><init>(Lcom/lineagem/pronew/MainActivity;Lcom/lineagem/pronew/MainActivity;)V

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "JDkjGFtbexwRKQEERQAJBEJDHFIjIHgBDxAxEEolABcDRgkCRm9EVD4+PgcPKzgBCy9KFxIZC1pTQFk="

    .line 153
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/MainActivity$CheckUpdateVersionTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    const p1, 0x7f0800b9

    .line 156
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 159
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0800b8

    .line 162
    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 163
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-array p1, v2, [Ljava/lang/String;

    const-string v0, "LSMzGg4dMEYVIQcOAhodDl1eHGYeBAMtPjEMPCAWOyInNj0zfWJzdgk="

    .line 166
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v3

    iget v1, p0, Lcom/lineagem/pronew/MainActivity;->requestCode:I

    invoke-static {p0, p1, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 167
    iget p1, p0, Lcom/lineagem/pronew/MainActivity;->requestCode:I

    new-array v1, v2, [Ljava/lang/String;

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v3

    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity;->grantResults:[I

    invoke-virtual {p0, p1, v1, v0}, Lcom/lineagem/pronew/MainActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    new-array p1, v2, [Ljava/lang/String;

    const-string v0, "LSMzGg4dMEYVIQcOAhodDl1eHGMJDBM3JCwALTcKNC80OjooYHF1dA=="

    .line 168
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v3

    iget v1, p0, Lcom/lineagem/pronew/MainActivity;->requestCode:I

    invoke-static {p0, p1, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 169
    iget p1, p0, Lcom/lineagem/pronew/MainActivity;->requestCode:I

    new-array v1, v2, [Ljava/lang/String;

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v3

    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity;->grantResults:[I

    invoke-virtual {p0, p1, v1, v0}, Lcom/lineagem/pronew/MainActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 172
    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    const-string v0, "Yz4zCwAGMEc1LRYXHhsLFB18U0I4CCUaDgYGDQQgWxcTHQ=="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->ReadFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string v0, "fQ=="

    .line 174
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 175
    iget-object p1, p0, Lcom/lineagem/pronew/MainActivity;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    const-string v0, "Yz4zCwAGMEc1LRYXHhsLFB18U0I4CCUaDgZ6HB0w"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->ReadFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 176
    iget-object v0, p0, Lcom/lineagem/pronew/MainActivity;->IOLib:Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;

    const-string v1, "Yz4zCwAGMEc1LRYXHhsLFB0="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "ACwkHCQGJgcXFhACD0caH0Y="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "fA=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v3, v4}, Lcom/lineagem/pronew/script/ScriptPlugin/IOSaveReadUtil;->SaveFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const-string v3, "pObcjdHzsNPAoM3oguXBj5iU1o7tq9bHhczejef3kPj1jM7WCA=="

    if-lt v0, v1, :cond_0

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 179
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "pdHXgMf1su/dosDNg8/4gJin1J3GpM74"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 180
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "pObcgff/sf36p/XvgsjBgJaK163kqNLehc/CjuLNkvfDjsbs14y91fTHstnFl9Tlg+j/ivL5gdu+1ImUqPPogcDbs8zfrfnMg8PKgb2g1ZX2rtfq"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 181
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "qcTajd/0vMDIodv5"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/lineagem/pronew/-$$Lambda$MainActivity$ry1qPbwzu2plCxfFGOY65s37JoY;

    invoke-direct {v2, p0, p1}, Lcom/lineagem/pronew/-$$Lambda$MainActivity$ry1qPbwzu2plCxfFGOY65s37JoY;-><init>(Lcom/lineagem/pronew/MainActivity;Ljava/lang/String;)V

    .line 182
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "q9jygeD6"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/lineagem/pronew/-$$Lambda$MainActivity$bLKBleXiF5nRGH1UeDtGAH1eJ8c;

    invoke-direct {v2, p0, p1}, Lcom/lineagem/pronew/-$$Lambda$MainActivity$bLKBleXiF5nRGH1UeDtGAH1eJ8c;-><init>(Lcom/lineagem/pronew/MainActivity;Ljava/lang/String;)V

    .line 188
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 189
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_0

    .line 191
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Lcom/lineagem/pronew/MainActivity;->showErrorDialog(ILjava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 525
    invoke-super {p0}, Lcom/framework/starlib/BotMainActivity;->onDestroy()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    const/4 p2, 0x1

    if-eq p1, p2, :cond_0

    return-void

    .line 1042
    :cond_0
    array-length p1, p3

    const/4 p2, 0x0

    if-lez p1, :cond_1

    aget p1, p3, p2

    if-nez p1, :cond_1

    const-string p1, "PCglBQgHJwEKKg=="

    .line 1045
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "Kz82BhURMA=="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    const-string p1, "HCglBQgHJwEKKlUHDgcHAlYQRl5sPzIJBVQtBxA2VSYTHQsVXFFeET85OBoAEzE="

    .line 1050
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1053
    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->onDestroy()V

    :goto_0
    return-void
.end method

.method protected requestDrawOverlays()Z
    .locals 4

    .line 332
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x17

    if-lt v0, v2, :cond_0

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "pdHXgMf1sefzocv0jdzAgJin1J3GpM74"

    .line 333
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 334
    new-instance v0, Landroid/content/Intent;

    const-string v1, "LSMzGg4dMEYWIQEXAgcJFBxRUUUlIjlGLDUaKSIBKiw9LDwrc2ltYQkfGiEyJx0nKw=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PCw0AwATMVI="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/16 v1, 0x3e9

    .line 335
    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    const/4 v0, 0x0

    return v0

    :cond_0
    return v1
.end method

.method public showErrorDialog(ILjava/lang/String;)V
    .locals 1

    const-string p1, "PyglHggXMQ=="

    .line 203
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "PyU4H0EQPQkJKxJDDRwABEZZXV8="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f0d003b

    .line 205
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 206
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 207
    new-instance p2, Lcom/lineagem/pronew/MainActivity$1;

    invoke-direct {p2, p0}, Lcom/lineagem/pronew/MainActivity$1;-><init>(Lcom/lineagem/pronew/MainActivity;)V

    const v0, 0x7f0d0041

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 212
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 213
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p2, v0, :cond_0

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 214
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v0, 0x7f6

    invoke-virtual {p2, v0}, Landroid/view/Window;->setType(I)V

    goto :goto_0

    .line 215
    :cond_0
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge p2, v0, :cond_1

    .line 216
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v0, 0x7d3

    invoke-virtual {p2, v0}, Landroid/view/Window;->setType(I)V

    .line 218
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const v0, 0x106000b

    invoke-virtual {p2, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 219
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    const/4 p2, -0x1

    .line 220
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p0}, Lcom/lineagem/pronew/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f050040

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setTextColor(I)V

    return-void
.end method
