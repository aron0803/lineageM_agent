.class public Lcom/framework/starlib/FloatActionController;
.super Ljava/lang/Object;
.source "FloatActionController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/framework/starlib/FloatActionController$LittleMonkProviderHolder;
    }
.end annotation


# instance fields
.field public ScreenGBData:Lcom/framework/starlib/view/GBData;

.field private mFloatCallBack:Lcom/framework/starlib/FloatCallBack;

.field public mcontext:Landroid/content/Context;

.field public reader:Landroid/media/ImageReader;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, Lcom/framework/starlib/FloatActionController;->reader:Landroid/media/ImageReader;

    .line 40
    iput-object v0, p0, Lcom/framework/starlib/FloatActionController;->ScreenGBData:Lcom/framework/starlib/view/GBData;

    .line 42
    iput-object v0, p0, Lcom/framework/starlib/FloatActionController;->mcontext:Landroid/content/Context;

    return-void
.end method

.method synthetic constructor <init>(Lcom/framework/starlib/FloatActionController$1;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/framework/starlib/FloatActionController;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/framework/starlib/FloatActionController;
    .locals 1

    .line 30
    invoke-static {}, Lcom/framework/starlib/FloatActionController$LittleMonkProviderHolder;->access$000()Lcom/framework/starlib/FloatActionController;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public GetImageReader()Landroid/media/ImageReader;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/framework/starlib/FloatActionController;->reader:Landroid/media/ImageReader;

    return-object v0
.end method

.method public addObtainNumer()V
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/framework/starlib/FloatActionController;->mFloatCallBack:Lcom/framework/starlib/FloatCallBack;

    if-nez v0, :cond_0

    return-void

    .line 108
    :cond_0
    invoke-interface {v0}, Lcom/framework/starlib/FloatCallBack;->addObtainNumer()V

    return-void
.end method

.method public callGuide(I)V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/framework/starlib/FloatActionController;->mFloatCallBack:Lcom/framework/starlib/FloatCallBack;

    if-nez v0, :cond_0

    return-void

    .line 85
    :cond_0
    invoke-interface {v0, p1}, Lcom/framework/starlib/FloatCallBack;->guideUser(I)V

    return-void
.end method

.method public hide()V
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/framework/starlib/FloatActionController;->mFloatCallBack:Lcom/framework/starlib/FloatCallBack;

    if-nez v0, :cond_0

    return-void

    .line 101
    :cond_0
    invoke-interface {v0}, Lcom/framework/starlib/FloatCallBack;->hide()V

    return-void
.end method

.method public registerCallLittleMonk(Lcom/framework/starlib/FloatCallBack;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/framework/starlib/FloatActionController;->mFloatCallBack:Lcom/framework/starlib/FloatCallBack;

    return-void
.end method

.method public setObtainNumber(I)V
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/framework/starlib/FloatActionController;->mFloatCallBack:Lcom/framework/starlib/FloatCallBack;

    if-nez v0, :cond_0

    return-void

    .line 115
    :cond_0
    invoke-interface {v0, p1}, Lcom/framework/starlib/FloatCallBack;->setObtainNumber(I)V

    return-void
.end method

.method public show()V
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/framework/starlib/FloatActionController;->mFloatCallBack:Lcom/framework/starlib/FloatCallBack;

    if-nez v0, :cond_0

    return-void

    .line 93
    :cond_0
    invoke-interface {v0}, Lcom/framework/starlib/FloatCallBack;->show()V

    return-void
.end method

.method public startMonkServer(Landroid/content/Context;Landroid/media/ImageReader;Landroid/media/projection/MediaProjection;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/framework/starlib/FloatActionController;->mcontext:Landroid/content/Context;

    .line 50
    new-instance p2, Lcom/framework/starlib/view/GBData;

    invoke-direct {p2}, Lcom/framework/starlib/view/GBData;-><init>()V

    iput-object p2, p0, Lcom/framework/starlib/FloatActionController;->ScreenGBData:Lcom/framework/starlib/view/GBData;

    .line 54
    iput-object p1, p2, Lcom/framework/starlib/view/GBData;->mcontext:Landroid/content/Context;

    .line 55
    iget-object p1, p0, Lcom/framework/starlib/FloatActionController;->ScreenGBData:Lcom/framework/starlib/view/GBData;

    iput-object p3, p1, Lcom/framework/starlib/view/GBData;->mMediaProjection:Landroid/media/projection/MediaProjection;

    return-void
.end method

.method public stopMonkServer(Landroid/content/Context;)V
    .locals 2

    .line 69
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/framework/starlib/service/FloatMonkService;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 70
    invoke-virtual {p1, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    return-void
.end method
