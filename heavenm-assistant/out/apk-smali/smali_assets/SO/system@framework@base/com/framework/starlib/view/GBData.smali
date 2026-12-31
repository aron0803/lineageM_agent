.class public Lcom/framework/starlib/view/GBData;
.super Ljava/lang/Thread;
.source "GBData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/framework/starlib/view/GBData$ScreenCapLoopThread;,
        Lcom/framework/starlib/view/GBData$RGB;
    }
.end annotation


# instance fields
.field public GetscreenCount:I

.field public IsInnerKeepScreen:Z

.field public IsKeepScreen:Z

.field public LockReadBitMap:Z

.field public ScreenCapLoopInedex:I

.field private TAG:Ljava/lang/String;

.field private Tmpbitmap:Landroid/graphics/Bitmap;

.field private bitmap:Landroid/graphics/Bitmap;

.field public mMediaProjection:Landroid/media/projection/MediaProjection;

.field public mVirtualDisplay:Landroid/hardware/display/VirtualDisplay;

.field public mcontext:Landroid/content/Context;

.field public reader:Landroid/media/ImageReader;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const-string v0, "[+]GBData"

    .line 42
    iput-object v0, p0, Lcom/framework/starlib/view/GBData;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 43
    iput-object v0, p0, Lcom/framework/starlib/view/GBData;->reader:Landroid/media/ImageReader;

    .line 44
    iput-object v0, p0, Lcom/framework/starlib/view/GBData;->mcontext:Landroid/content/Context;

    .line 45
    iput-object v0, p0, Lcom/framework/starlib/view/GBData;->mMediaProjection:Landroid/media/projection/MediaProjection;

    .line 46
    iput-object v0, p0, Lcom/framework/starlib/view/GBData;->mVirtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 48
    iput-object v0, p0, Lcom/framework/starlib/view/GBData;->Tmpbitmap:Landroid/graphics/Bitmap;

    .line 49
    iput-object v0, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    .line 50
    iput v0, p0, Lcom/framework/starlib/view/GBData;->GetscreenCount:I

    .line 51
    iput-boolean v0, p0, Lcom/framework/starlib/view/GBData;->IsKeepScreen:Z

    .line 52
    iput-boolean v0, p0, Lcom/framework/starlib/view/GBData;->IsInnerKeepScreen:Z

    .line 53
    iput v0, p0, Lcom/framework/starlib/view/GBData;->ScreenCapLoopInedex:I

    .line 54
    iput-boolean v0, p0, Lcom/framework/starlib/view/GBData;->LockReadBitMap:Z

    return-void
.end method

.method private CompareColorNum(IIIF)Z
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p4

    const/high16 p4, 0x437f0000    # 255.0f

    mul-float v0, v0, p4

    float-to-int p4, v0

    .line 633
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p3}, Landroid/graphics/Color;->red(I)I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, p4, :cond_0

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    invoke-static {p3}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, p4, :cond_0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v0

    invoke-static {p3}, Landroid/graphics/Color;->green(I)I

    move-result v2

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, p4, :cond_0

    return v1

    .line 636
    :cond_0
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result p4

    invoke-static {p3}, Landroid/graphics/Color;->red(I)I

    move-result v0

    sub-int/2addr p4, v0

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p4

    invoke-static {p2}, Landroid/graphics/Color;->red(I)I

    move-result v0

    if-gt p4, v0, :cond_1

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p4

    invoke-static {p3}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    sub-int/2addr p4, v0

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p4

    invoke-static {p2}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    if-gt p4, v0, :cond_1

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result p1

    invoke-static {p3}, Landroid/graphics/Color;->green(I)I

    move-result p3

    sub-int/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-static {p2}, Landroid/graphics/Color;->green(I)I

    move-result p2

    if-gt p1, p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method static synthetic access$000(Lcom/framework/starlib/view/GBData;)Landroid/graphics/Bitmap;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/framework/starlib/view/GBData;->Tmpbitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$002(Lcom/framework/starlib/view/GBData;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/framework/starlib/view/GBData;->Tmpbitmap:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method private static saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    .line 97
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 99
    :try_start_1
    sget-object p1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v0, 0x64

    invoke-virtual {p0, p1, v0, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 106
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_5

    :catch_0
    move-exception p0

    .line 109
    :goto_0
    :try_start_3
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_5

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_2

    :catch_1
    move-exception p0

    move-object v0, v1

    goto :goto_1

    :catchall_1
    move-exception p0

    goto :goto_2

    :catch_2
    move-exception p0

    .line 102
    :goto_1
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v0, :cond_1

    .line 106
    :try_start_5
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_5

    :catch_3
    move-exception p0

    goto :goto_4

    :catch_4
    move-exception p0

    goto :goto_0

    :goto_2
    if-eqz v0, :cond_0

    :try_start_6
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_3

    :catch_5
    move-exception p1

    .line 109
    :try_start_7
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 111
    :cond_0
    :goto_3
    throw p0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    .line 113
    :goto_4
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_5
    return-void
.end method

.method private screenShotByReflect()V
    .locals 9

    const-string v0, "[+]screencap"

    .line 121
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    const/4 v2, 0x2

    new-array v3, v2, [F

    .line 122
    iget v4, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    const/4 v5, 0x0

    aput v4, v3, v5

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    const/4 v4, 0x1

    aput v1, v3, v4

    :try_start_0
    const-string v1, "[+]screenShotByReflect"

    .line 125
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "android.view.SurfaceControl"

    .line 126
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v6, "screenshot"

    new-array v7, v2, [Ljava/lang/Class;

    .line 127
    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v5

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v4

    invoke-virtual {v1, v6, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v6, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    .line 128
    aget v7, v3, v5

    float-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v2, v5

    aget v3, v3, v4

    float-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-virtual {v1, v6, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/framework/starlib/view/GBData;->Tmpbitmap:Landroid/graphics/Bitmap;

    if-nez v1, :cond_0

    const-string v1, "[+]Tmpbitmap = null"

    .line 130
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "[+]screenShotByReflect Error"

    .line 133
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private takeScreenshot()Landroid/graphics/Bitmap;
    .locals 1

    .line 145
    invoke-direct {p0}, Lcom/framework/starlib/view/GBData;->screenShotByReflect()V

    .line 146
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->Tmpbitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method


# virtual methods
.method public CLNG(Ljava/lang/String;)I
    .locals 0

    .line 642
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

.method public ChmodEx(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "chmod "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/GBData;->Execute(Ljava/lang/String;)Ljava/util/List;

    return-void
.end method

.method public CompareColorStr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)Z
    .locals 7

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p4

    const/high16 p4, 0x437f0000    # 255.0f

    mul-float v0, v0, p4

    float-to-int p4, v0

    .line 609
    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/GBData;->Len(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x6

    if-ne v0, v2, :cond_3

    invoke-virtual {p0, p2}, Lcom/framework/starlib/view/GBData;->Len(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v2, :cond_3

    invoke-virtual {p0, p3}, Lcom/framework/starlib/view/GBData;->Len(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v2, :cond_3

    const/4 v0, 0x1

    const/4 v2, 0x1

    :goto_0
    const/4 v3, 0x5

    if-gt v2, v3, :cond_2

    const/4 v3, 0x2

    .line 612
    invoke-virtual {p0, p1, v2, v3}, Lcom/framework/starlib/view/GBData;->Mid(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    .line 613
    invoke-virtual {p0, p2, v2, v3}, Lcom/framework/starlib/view/GBData;->Mid(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v6

    .line 614
    invoke-virtual {p0, p3, v2, v3}, Lcom/framework/starlib/view/GBData;->Mid(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    sub-int v5, v3, v4

    .line 615
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-gt v5, p4, :cond_0

    goto :goto_1

    :cond_0
    sub-int v5, v4, v6

    if-lt v3, v5, :cond_1

    add-int/2addr v4, v6

    if-gt v3, v4, :cond_1

    :goto_1
    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    return v0

    :cond_3
    return v1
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

    .line 161
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 162
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 163
    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object p1

    invoke-virtual {p1}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public GetRGBFromRGBA(I)Lcom/framework/starlib/view/GBData$RGB;
    .locals 10

    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v6, v1, 0xff

    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v7, v1, 0xff

    shr-int/lit8 p1, p1, 0x0

    and-int/lit16 v8, p1, 0xff

    int-to-float p1, v0

    const/high16 v0, 0x437f0000    # 255.0f

    div-float v9, p1, v0

    const/16 v3, 0xff

    const/16 v4, 0xff

    const/16 v5, 0xff

    move-object v2, p0

    .line 386
    invoke-virtual/range {v2 .. v9}, Lcom/framework/starlib/view/GBData;->rgbaToRGB(IIIIIIF)Lcom/framework/starlib/view/GBData$RGB;

    move-result-object p1

    return-object p1
.end method

.method public InStr(ILjava/lang/String;Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 665
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-gt p1, v1, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    if-lez p1, :cond_2

    add-int/lit8 p1, p1, -0x1

    .line 668
    invoke-virtual {p2, p3, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v0
.end method

.method public LCase(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 676
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public Left(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 700
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    const/4 v0, 0x0

    .line 702
    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public Len(Ljava/lang/String;)I
    .locals 0

    .line 710
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    return p1
.end method

.method public Mid(Ljava/lang/String;II)Ljava/lang/String;
    .locals 1

    if-lez p2, :cond_1

    add-int/lit8 p2, p2, -0x1

    .line 685
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_1

    add-int/2addr p3, p2

    .line 687
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p3, v0, :cond_0

    .line 689
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 691
    :cond_0
    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const-string p1, ""

    return-object p1
.end method

.method public RGBToStr(Lcom/framework/starlib/view/GBData$RGB;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 409
    iget v2, p1, Lcom/framework/starlib/view/GBData$RGB;->R:I

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "%02X"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v4, v0, [Ljava/lang/Object;

    .line 410
    iget v5, p1, Lcom/framework/starlib/view/GBData$RGB;->G:I

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-array v0, v0, [Ljava/lang/Object;

    .line 411
    iget p1, p1, Lcom/framework/starlib/view/GBData$RGB;->B:I

    and-int/lit16 p1, p1, 0xff

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 680
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public Right(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 715
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 717
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 657
    invoke-static {p1, p2}, Lorg/apache/commons/lang3/StringUtils;->splitByWholeSeparatorPreserveAllTokens(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public StartVirtualDisplay()V
    .locals 14

    .line 57
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->mcontext:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->mVirtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->reader:Landroid/media/ImageReader;

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->TAG:Ljava/lang/String;

    const-string v1, "[+]mVirtualDisplay.release"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->mVirtualDisplay:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    .line 60
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->reader:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V

    .line 63
    :cond_0
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 64
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 65
    iget-object v2, p0, Lcom/framework/starlib/view/GBData;->mcontext:Landroid/content/Context;

    const-string v3, "window"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    .line 66
    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    .line 67
    invoke-virtual {v2, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 68
    invoke-virtual {v2, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 71
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[+]size.x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Landroid/graphics/Point;->x:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Landroid/graphics/Point;->y:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "[+]screencap"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    iget v2, v0, Landroid/graphics/Point;->x:I

    iget v3, v0, Landroid/graphics/Point;->y:I

    const/4 v4, 0x1

    invoke-static {v2, v3, v4, v4}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v2

    iput-object v2, p0, Lcom/framework/starlib/view/GBData;->reader:Landroid/media/ImageReader;

    .line 73
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_1

    .line 74
    iget-object v5, p0, Lcom/framework/starlib/view/GBData;->mMediaProjection:Landroid/media/projection/MediaProjection;

    iget v7, v0, Landroid/graphics/Point;->x:I

    iget v8, v0, Landroid/graphics/Point;->y:I

    iget v9, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v10, 0x10

    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->reader:Landroid/media/ImageReader;

    .line 77
    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-string v6, "ScreenCapture"

    .line 74
    invoke-virtual/range {v5 .. v13}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/framework/starlib/view/GBData;->mVirtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 83
    :cond_1
    iget v0, p0, Lcom/framework/starlib/view/GBData;->ScreenCapLoopInedex:I

    add-int/2addr v0, v4

    iput v0, p0, Lcom/framework/starlib/view/GBData;->ScreenCapLoopInedex:I

    return-void
.end method

.method public StopCapScreen()V
    .locals 1

    const/4 v0, 0x0

    .line 151
    iput v0, p0, Lcom/framework/starlib/view/GBData;->ScreenCapLoopInedex:I

    return-void
.end method

.method public UBOUND([Ljava/lang/Object;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 652
    :cond_0
    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public captureScreen()Landroid/graphics/Bitmap;
    .locals 8

    .line 303
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->TAG:Ljava/lang/String;

    const-string v1, "[+]captureScreen"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->reader:Landroid/media/ImageReader;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 327
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->TAG:Ljava/lang/String;

    const-string v2, "[+]captureScreen: reader is null"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 336
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 338
    :catch_0
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->TAG:Ljava/lang/String;

    const-string v2, "[+]captureScreen: fail"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    :goto_0
    if-nez v0, :cond_2

    .line 342
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    .line 343
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->TAG:Ljava/lang/String;

    const-string v2, "[+]captureScreen: image is null"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_1
    return-object v0

    .line 349
    :cond_2
    invoke-virtual {v0}, Landroid/media/Image;->getWidth()I

    move-result v2

    .line 350
    invoke-virtual {v0}, Landroid/media/Image;->getHeight()I

    move-result v3

    .line 351
    invoke-virtual {v0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v4

    const/4 v5, 0x0

    .line 352
    aget-object v6, v4, v5

    invoke-virtual {v6}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 353
    aget-object v7, v4, v5

    invoke-virtual {v7}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v7

    .line 354
    aget-object v4, v4, v5

    invoke-virtual {v4}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v4

    mul-int v5, v7, v2

    sub-int/2addr v4, v5

    .line 356
    iget-object v5, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_3

    .line 357
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    .line 358
    iput-object v1, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    .line 360
    :cond_3
    iget-object v1, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    if-nez v1, :cond_4

    .line 362
    div-int/2addr v4, v7

    add-int/2addr v2, v4

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    .line 366
    :cond_4
    iget-object v1, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v6}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 368
    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 373
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public captureScreen_old()Landroid/graphics/Bitmap;
    .locals 4

    .line 231
    iget-boolean v0, p0, Lcom/framework/starlib/view/GBData;->LockReadBitMap:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    :goto_0
    const/16 v2, 0x64

    if-ge v0, v2, :cond_1

    const-wide/16 v2, 0xa

    .line 234
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    .line 238
    :goto_1
    iget-boolean v2, p0, Lcom/framework/starlib/view/GBData;->LockReadBitMap:Z

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 243
    :cond_1
    :goto_2
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 244
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 245
    iput-object v2, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    .line 247
    :cond_2
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->Tmpbitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    .line 252
    iget-object v1, p0, Lcom/framework/starlib/view/GBData;->reader:Landroid/media/ImageReader;

    if-nez v1, :cond_3

    return-object v2

    :cond_3
    if-nez v0, :cond_4

    return-object v2

    :cond_4
    return-object v0
.end method

.method public cmpColor(Ljava/lang/String;F)Z
    .locals 7

    .line 584
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    const-string v0, "|"

    .line 585
    invoke-virtual {p0, p1, v0}, Lcom/framework/starlib/view/GBData;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 586
    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/GBData;->UBOUND([Ljava/lang/Object;)I

    move-result v0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_1

    .line 587
    aget-object v0, p1, v1

    invoke-virtual {p0, v0}, Lcom/framework/starlib/view/GBData;->CLNG(Ljava/lang/String;)I

    move-result v0

    const/4 v3, 0x1

    .line 588
    aget-object v4, p1, v3

    invoke-virtual {p0, v4}, Lcom/framework/starlib/view/GBData;->CLNG(Ljava/lang/String;)I

    move-result v4

    .line 589
    aget-object p1, p1, v2

    const-string v2, "-"

    .line 590
    invoke-virtual {p0, v3, p1, v2}, Lcom/framework/starlib/view/GBData;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_0

    .line 591
    invoke-virtual {p0, p1, v2}, Lcom/framework/starlib/view/GBData;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 592
    aget-object v1, p1, v1

    .line 593
    aget-object p1, p1, v3

    move-object v6, v1

    move-object v1, p1

    move-object p1, v6

    goto :goto_0

    :cond_0
    const-string v1, "000000"

    .line 598
    :goto_0
    invoke-virtual {p0, v0, v4}, Lcom/framework/starlib/view/GBData;->getColor(II)Ljava/lang/String;

    move-result-object v0

    .line 600
    invoke-virtual {p0, p1, v1, v0, p2}, Lcom/framework/starlib/view/GBData;->CompareColorStr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)Z

    move-result p1

    return p1

    :cond_1
    return v1
.end method

.method public cmpColorEx(Ljava/lang/String;F)Z
    .locals 7

    .line 552
    iget-boolean v0, p0, Lcom/framework/starlib/view/GBData;->IsKeepScreen:Z

    if-nez v0, :cond_0

    .line 553
    invoke-virtual {p0}, Lcom/framework/starlib/view/GBData;->captureScreen()Landroid/graphics/Bitmap;

    :cond_0
    const/4 v0, 0x1

    .line 555
    iput-boolean v0, p0, Lcom/framework/starlib/view/GBData;->IsInnerKeepScreen:Z

    .line 556
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_2

    const-string v1, ","

    .line 557
    invoke-virtual {p0, p1, v1}, Lcom/framework/starlib/view/GBData;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 558
    array-length v1, p1

    if-lez v1, :cond_2

    .line 559
    array-length v1, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v6, p1, v3

    .line 560
    invoke-virtual {p0, v6, p2}, Lcom/framework/starlib/view/GBData;->cmpColor(Ljava/lang/String;F)Z

    move-result v6

    if-eqz v6, :cond_1

    add-int/lit8 v4, v4, 0x1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    const/4 v5, 0x0

    :cond_3
    int-to-double v3, v4

    int-to-double v5, v5

    div-double/2addr v3, v5

    float-to-double p1, p2

    cmpl-double v1, v3, p1

    if-ltz v1, :cond_4

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    .line 573
    :goto_1
    iput-boolean v2, p0, Lcom/framework/starlib/view/GBData;->IsInnerKeepScreen:Z

    return v0
.end method

.method public getColor(II)Ljava/lang/String;
    .locals 5

    .line 421
    iget-boolean v0, p0, Lcom/framework/starlib/view/GBData;->IsKeepScreen:Z

    const-string v1, "0"

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/framework/starlib/view/GBData;->IsInnerKeepScreen:Z

    if-nez v0, :cond_4

    .line 423
    iget-boolean v0, p0, Lcom/framework/starlib/view/GBData;->LockReadBitMap:Z

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    const/4 v0, 0x0

    :goto_0
    const/16 v3, 0x64

    if-ge v0, v3, :cond_1

    const-wide/16 v3, 0xa

    .line 426
    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    .line 430
    :goto_1
    iget-boolean v3, p0, Lcom/framework/starlib/view/GBData;->LockReadBitMap:Z

    if-nez v3, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 435
    :cond_1
    :goto_2
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 436
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v0, 0x0

    .line 437
    iput-object v0, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    .line 439
    :cond_2
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->Tmpbitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    .line 443
    iget-object v2, p0, Lcom/framework/starlib/view/GBData;->reader:Landroid/media/ImageReader;

    if-nez v2, :cond_3

    return-object v1

    :cond_3
    if-nez v0, :cond_4

    .line 458
    iget-object p1, p0, Lcom/framework/starlib/view/GBData;->TAG:Ljava/lang/String;

    const-string p2, "[+]getColor: image is null"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 486
    :cond_4
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    .line 487
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-gt p1, v0, :cond_5

    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-gt p2, v0, :cond_5

    .line 488
    iget-object v0, p0, Lcom/framework/starlib/view/GBData;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p1

    .line 489
    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/GBData;->GetRGBFromRGBA(I)Lcom/framework/starlib/view/GBData$RGB;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/framework/starlib/view/GBData;->RGBToStr(Lcom/framework/starlib/view/GBData$RGB;)Ljava/lang/String;

    move-result-object v1

    :cond_5
    return-object v1
.end method

.method public getColorNum(IIIILjava/lang/String;F)I
    .locals 17

    move-object/from16 v0, p0

    .line 506
    iget-boolean v1, v0, Lcom/framework/starlib/view/GBData;->IsKeepScreen:Z

    if-nez v1, :cond_0

    .line 507
    invoke-virtual/range {p0 .. p0}, Lcom/framework/starlib/view/GBData;->captureScreen()Landroid/graphics/Bitmap;

    :cond_0
    const/4 v1, 0x1

    .line 510
    iput-boolean v1, v0, Lcom/framework/starlib/view/GBData;->IsInnerKeepScreen:Z

    const/4 v2, 0x0

    move/from16 v3, p1

    move/from16 v4, p3

    const/4 v5, 0x0

    :goto_0
    if-gt v3, v4, :cond_6

    move/from16 v7, p2

    move/from16 v6, p4

    :goto_1
    if-gt v7, v6, :cond_5

    .line 514
    invoke-virtual {v0, v3, v7}, Lcom/framework/starlib/view/GBData;->getColor(II)Ljava/lang/String;

    move-result-object v8

    .line 515
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_4

    const-string v9, "|"

    move-object/from16 v10, p5

    .line 516
    invoke-virtual {v0, v10, v9}, Lcom/framework/starlib/view/GBData;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 517
    invoke-virtual {v0, v9}, Lcom/framework/starlib/view/GBData;->UBOUND([Ljava/lang/Object;)I

    move-result v11

    if-ltz v11, :cond_3

    .line 518
    array-length v11, v9

    const/4 v12, 0x0

    :goto_2
    if-ge v12, v11, :cond_3

    aget-object v13, v9, v12

    const-string v14, "-"

    .line 519
    invoke-virtual {v0, v1, v13, v14}, Lcom/framework/starlib/view/GBData;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v15

    if-lez v15, :cond_1

    .line 520
    invoke-virtual {v0, v13, v14}, Lcom/framework/starlib/view/GBData;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .line 521
    aget-object v14, v13, v2

    .line 522
    aget-object v13, v13, v1

    move/from16 v15, p6

    move-object/from16 v16, v14

    move-object v14, v13

    move-object/from16 v13, v16

    goto :goto_3

    :cond_1
    const-string v14, "000000"

    move/from16 v15, p6

    .line 530
    :goto_3
    invoke-virtual {v0, v13, v14, v8, v15}, Lcom/framework/starlib/view/GBData;->CompareColorStr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)Z

    move-result v13

    if-eqz v13, :cond_2

    add-int/lit8 v5, v5, 0x1

    :cond_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_3
    :goto_4
    move/from16 v15, p6

    goto :goto_5

    :cond_4
    move-object/from16 v10, p5

    goto :goto_4

    :goto_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_5
    move-object/from16 v10, p5

    move/from16 v15, p6

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 539
    :cond_6
    iput-boolean v2, v0, Lcom/framework/starlib/view/GBData;->IsInnerKeepScreen:Z

    return v5
.end method

.method public rgbaToRGB(IIIIIIF)Lcom/framework/starlib/view/GBData$RGB;
    .locals 2

    .line 393
    new-instance v0, Lcom/framework/starlib/view/GBData$RGB;

    invoke-direct {v0, p0}, Lcom/framework/starlib/view/GBData$RGB;-><init>(Lcom/framework/starlib/view/GBData;)V

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p7

    int-to-float p1, p1

    mul-float p1, p1, v1

    int-to-float p4, p4

    mul-float p4, p4, p7

    add-float/2addr p1, p4

    int-to-float p2, p2

    mul-float p2, p2, v1

    int-to-float p4, p5

    mul-float p4, p4, p7

    add-float/2addr p2, p4

    int-to-float p3, p3

    mul-float v1, v1, p3

    int-to-float p3, p6

    mul-float p7, p7, p3

    add-float/2addr v1, p7

    float-to-int p1, p1

    .line 398
    iput p1, v0, Lcom/framework/starlib/view/GBData$RGB;->R:I

    float-to-int p1, p2

    .line 399
    iput p1, v0, Lcom/framework/starlib/view/GBData$RGB;->G:I

    float-to-int p1, v1

    .line 400
    iput p1, v0, Lcom/framework/starlib/view/GBData$RGB;->B:I

    return-object v0
.end method
