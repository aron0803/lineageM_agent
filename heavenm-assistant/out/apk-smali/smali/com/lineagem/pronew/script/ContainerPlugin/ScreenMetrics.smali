.class public Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;
.super Ljava/lang/Object;
.source "ScreenMetrics.java"


# static fields
.field private static deviceScreenDensity:I = 0x0

.field private static deviceScreenHeight:I = 0x0

.field private static deviceScreenWidth:I = 0x0

.field private static initialized:Z = false

.field private static ori:I


# instance fields
.field private mDesignHeight:I

.field private mDesignWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->mDesignWidth:I

    .line 119
    iput p2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->mDesignHeight:I

    return-void
.end method

.method public static getDeviceScreenDensity()I
    .locals 1

    .line 50
    sget v0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->deviceScreenDensity:I

    return v0
.end method

.method public static getDeviceScreenHeight()I
    .locals 1

    .line 42
    sget v0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->deviceScreenHeight:I

    return v0
.end method

.method public static getDeviceScreenWidth()I
    .locals 1

    .line 46
    sget v0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->deviceScreenWidth:I

    return v0
.end method

.method public static getOri()I
    .locals 1

    .line 34
    sget v0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->ori:I

    return v0
.end method

.method public static getScreenHeight()I
    .locals 2

    .line 72
    sget v0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->ori:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 73
    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenHeight()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 75
    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenWidth()I

    move-result v0

    return v0

    .line 77
    :cond_0
    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenHeight()I

    move-result v0

    return v0

    .line 80
    :cond_1
    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenHeight()I

    move-result v1

    if-le v0, v1, :cond_2

    .line 82
    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenWidth()I

    move-result v0

    return v0

    .line 84
    :cond_2
    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenHeight()I

    move-result v0

    return v0
.end method

.method public static getScreenWidth()I
    .locals 2

    .line 54
    sget v0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->ori:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 55
    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenHeight()I

    move-result v1

    if-le v0, v1, :cond_0

    .line 57
    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenWidth()I

    move-result v0

    return v0

    .line 59
    :cond_0
    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenHeight()I

    move-result v0

    return v0

    .line 62
    :cond_1
    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenHeight()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 64
    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenWidth()I

    move-result v0

    return v0

    .line 66
    :cond_2
    invoke-static {}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->getDeviceScreenHeight()I

    move-result v0

    return v0
.end method

.method public static initIfNeeded(Landroid/content/Context;)V
    .locals 1

    .line 21
    sget-boolean v0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->initialized:Z

    if-eqz v0, :cond_0

    return-void

    .line 23
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 24
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 25
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    .line 26
    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    sput p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->ori:I

    .line 27
    iget p0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    sput p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->deviceScreenDensity:I

    .line 28
    iget p0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    sput p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->deviceScreenWidth:I

    .line 29
    iget p0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sput p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->deviceScreenHeight:I

    const/4 p0, 0x1

    .line 30
    sput-boolean p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->initialized:Z

    return-void
.end method

.method public static rescaleX(II)I
    .locals 1

    if-eqz p1, :cond_1

    .line 102
    sget-boolean v0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->initialized:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    mul-int p0, p0, p1

    .line 104
    sget p1, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->deviceScreenWidth:I

    div-int/2addr p0, p1

    :cond_1
    :goto_0
    return p0
.end method

.method public static rescaleY(II)I
    .locals 1

    if-eqz p1, :cond_1

    .line 108
    sget-boolean v0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->initialized:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    mul-int p0, p0, p1

    .line 110
    sget p1, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->deviceScreenHeight:I

    div-int/2addr p0, p1

    :cond_1
    :goto_0
    return p0
.end method

.method public static scaleX(II)I
    .locals 1

    if-eqz p1, :cond_1

    .line 90
    sget-boolean v0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->initialized:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    sget v0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->deviceScreenWidth:I

    mul-int p0, p0, v0

    div-int/2addr p0, p1

    :cond_1
    :goto_0
    return p0
.end method

.method public static scaleY(II)I
    .locals 1

    if-eqz p1, :cond_1

    .line 96
    sget-boolean v0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->initialized:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    sget v0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->deviceScreenHeight:I

    mul-int p0, p0, v0

    div-int/2addr p0, p1

    :cond_1
    :goto_0
    return p0
.end method

.method public static setOri(I)V
    .locals 0

    .line 38
    sput p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->ori:I

    return-void
.end method


# virtual methods
.method public rescaleX(I)I
    .locals 1

    .line 148
    iget v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->mDesignWidth:I

    invoke-static {p1, v0}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->rescaleX(II)I

    move-result p1

    return p1
.end method

.method public rescaleY(I)I
    .locals 1

    .line 153
    iget v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->mDesignHeight:I

    invoke-static {p1, v0}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->rescaleY(II)I

    move-result p1

    return p1
.end method

.method public scaleX(I)I
    .locals 1

    .line 134
    iget v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->mDesignWidth:I

    invoke-static {p1, v0}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->scaleX(II)I

    move-result p1

    return p1
.end method

.method public scaleY(I)I
    .locals 1

    .line 138
    iget v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->mDesignHeight:I

    invoke-static {p1, v0}, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->scaleY(II)I

    move-result p1

    return p1
.end method

.method public setDesignHeight(I)V
    .locals 0

    .line 130
    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->mDesignHeight:I

    return-void
.end method

.method public setDesignWidth(I)V
    .locals 0

    .line 126
    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->mDesignWidth:I

    return-void
.end method

.method public setScreenMetrics(II)V
    .locals 0

    .line 143
    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->mDesignWidth:I

    .line 144
    iput p2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/ScreenMetrics;->mDesignHeight:I

    return-void
.end method
