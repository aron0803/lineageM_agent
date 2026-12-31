.class public Lcom/framework/starlib/BotMainActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "BotMainActivity.java"


# instance fields
.field public Screenreader:Landroid/media/ImageReader;

.field public mMediaProjection:Landroid/media/projection/MediaProjection;

.field private mScreenManager:Lcom/framework/starlib/ScreenManager;

.field public mVirtualDisplay:Landroid/hardware/display/VirtualDisplay;

.field public mediaProjectionManager:Landroid/media/projection/MediaProjectionManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private setUpVirtualDisplay()V
    .locals 0

    return-void
.end method


# virtual methods
.method public StartOnePixel()V
    .locals 0

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    const/4 p1, -0x1

    const-string v0, "[+]"

    if-eq p2, p1, :cond_0

    const-string p1, "User cancelled"

    .line 76
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    const-string p2, "User cancelled!"

    .line 77
    invoke-static {p0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    const-string p1, "[+] Starting screen capture"

    .line 81
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    iget-object p1, p0, Lcom/framework/starlib/BotMainActivity;->mediaProjectionManager:Landroid/media/projection/MediaProjectionManager;

    invoke-virtual {p1, p2, p3}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object p1

    iput-object p1, p0, Lcom/framework/starlib/BotMainActivity;->mMediaProjection:Landroid/media/projection/MediaProjection;

    .line 83
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1f

    if-lt p1, p2, :cond_1

    .line 86
    iget-object p1, p0, Lcom/framework/starlib/BotMainActivity;->mMediaProjection:Landroid/media/projection/MediaProjection;

    invoke-static {p1}, Lcom/framework/starlib/core/ScreenService;->setPendingProjection(Landroid/media/projection/MediaProjection;)V

    .line 87
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->setupPendingProjection()V

    .line 89
    :cond_1
    invoke-direct {p0}, Lcom/framework/starlib/BotMainActivity;->setUpVirtualDisplay()V

    :cond_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 41
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 42
    invoke-virtual {p0}, Lcom/framework/starlib/BotMainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/framework/starlib/SettingPreference;->setContext(Landroid/content/Context;)V

    return-void
.end method

.method protected requestCaptureScreen()Z
    .locals 3

    .line 59
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x15

    if-ge v0, v2, :cond_0

    return v1

    .line 63
    :cond_0
    invoke-static {}, Lcom/topjohnwu/superuser/internal/InternalUtils;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "media_projection"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/projection/MediaProjectionManager;

    iput-object v0, p0, Lcom/framework/starlib/BotMainActivity;->mediaProjectionManager:Landroid/media/projection/MediaProjectionManager;

    if-nez v0, :cond_1

    return v1

    .line 67
    :cond_1
    invoke-virtual {v0}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/framework/starlib/BotMainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return v1
.end method
