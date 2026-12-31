.class public Lcom/framework/starlib/core/ScreenService;
.super Ljava/lang/Object;
.source "ScreenService.java"


# static fields
.field public static GetscreenCount:I = 0x0

.field public static IsCloudPhone:Z = false

.field public static IsInnerKeepScreen:Z = false

.field public static IsKeepScreen:Z = false

.field public static LockReadBitMap:Z = false

.field public static PreSetResolutionX:I = 0x0

.field public static PreSetResolutionY:I = 0x0

.field public static ScreenCapLoopInedex:I = 0x0

.field private static final TAG:Ljava/lang/String; = "[+]GBDataScreenService"

.field private static bitmap:Landroid/graphics/Bitmap; = null

.field private static volatile imageReader:Landroid/media/ImageReader; = null

.field private static mediaProjection:Landroid/media/projection/MediaProjection; = null

.field private static mpDensity:I = 0x0

.field private static mpHeight:I = 0x0

.field private static volatile mpInitialized:Z = false

.field private static mpWidth:I

.field private static reusableBitmap:Landroid/graphics/Bitmap;

.field private static rowPixels:[I

.field private static savedProjection:Landroid/media/projection/MediaProjection;

.field private static virtualDisplay:Landroid/hardware/display/VirtualDisplay;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static CLNG(Ljava/lang/String;)I
    .locals 0

    .line 457
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static CapScreen_old()Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static CompareColorStr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)Z
    .locals 7

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p3

    const/high16 p3, 0x437f0000    # 255.0f

    mul-float v0, v0, p3

    float-to-int p3, v0

    .line 438
    invoke-static {p0}, Lcom/framework/starlib/core/ScreenService;->Len(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x6

    if-ne v0, v2, :cond_3

    invoke-static {p1}, Lcom/framework/starlib/core/ScreenService;->Len(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v2, :cond_3

    invoke-static {p2}, Lcom/framework/starlib/core/ScreenService;->Len(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v2, :cond_3

    const/4 v0, 0x1

    const/4 v2, 0x1

    :goto_0
    const/4 v3, 0x5

    if-gt v2, v3, :cond_2

    const/4 v3, 0x2

    .line 440
    invoke-static {p0, v2, v3}, Lcom/framework/starlib/core/ScreenService;->Mid(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    .line 441
    invoke-static {p1, v2, v3}, Lcom/framework/starlib/core/ScreenService;->Mid(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v6

    .line 442
    invoke-static {p2, v2, v3}, Lcom/framework/starlib/core/ScreenService;->Mid(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    sub-int v5, v3, v4

    .line 443
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-gt v5, p3, :cond_0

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

.method public static GetRGBFromRGBA(I)Lcom/framework/starlib/core/RGB;
    .locals 9

    shr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v5, v1, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v6, v1, 0xff

    and-int/lit16 v7, p0, 0xff

    int-to-float p0, v0

    const/high16 v0, 0x437f0000    # 255.0f

    div-float v8, p0, v0

    const/16 v2, 0xff

    const/16 v3, 0xff

    const/16 v4, 0xff

    .line 324
    invoke-static/range {v2 .. v8}, Lcom/framework/starlib/core/ScreenService;->rgbaToRGB(IIIIIIF)Lcom/framework/starlib/core/RGB;

    move-result-object p0

    return-object p0
.end method

.method public static InStr(ILjava/lang/String;Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 470
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-gt p0, v1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    if-lez p0, :cond_2

    add-int/lit8 p0, p0, -0x1

    .line 471
    invoke-virtual {p1, p2, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method public static LCase(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 475
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static Left(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 491
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public static Len(Ljava/lang/String;)I
    .locals 0

    .line 494
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    return p0
.end method

.method public static Mid(Ljava/lang/String;II)Ljava/lang/String;
    .locals 1

    if-lez p1, :cond_1

    add-int/lit8 p1, p1, -0x1

    .line 482
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p1, v0, :cond_1

    add-int/2addr p2, p1

    .line 485
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0

    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method public static RGBToStr(Lcom/framework/starlib/core/RGB;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 337
    iget v2, p0, Lcom/framework/starlib/core/RGB;->R:I

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "%02X"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v4, v0, [Ljava/lang/Object;

    .line 338
    iget v5, p0, Lcom/framework/starlib/core/RGB;->G:I

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-array v0, v0, [Ljava/lang/Object;

    .line 339
    iget p0, p0, Lcom/framework/starlib/core/RGB;->B:I

    and-int/lit16 p0, p0, 0xff

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v0, v3

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 340
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static RecycleBitmap()V
    .locals 3

    .line 239
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_0

    .line 240
    sput-object v1, Lcom/framework/starlib/core/ScreenService;->bitmap:Landroid/graphics/Bitmap;

    return-void

    .line 243
    :cond_0
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 244
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 246
    :cond_1
    sput-object v1, Lcom/framework/starlib/core/ScreenService;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public static Replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 478
    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static Right(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 497
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 498
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public static Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 465
    invoke-static {p0, p1}, Lorg/apache/commons/lang3/StringUtils;->splitByWholeSeparatorPreserveAllTokens(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static UBOUND([Ljava/lang/Object;)I
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 461
    :cond_0
    array-length p0, p0

    add-int/lit8 p0, p0, -0x1

    :goto_0
    return p0
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    .line 27
    sput-boolean p0, Lcom/framework/starlib/core/ScreenService;->mpInitialized:Z

    return p0
.end method

.method static synthetic access$102(Landroid/media/projection/MediaProjection;)Landroid/media/projection/MediaProjection;
    .locals 0

    .line 27
    sput-object p0, Lcom/framework/starlib/core/ScreenService;->savedProjection:Landroid/media/projection/MediaProjection;

    return-object p0
.end method

.method private static captureByMediaProjection()Landroid/graphics/Bitmap;
    .locals 5

    .line 135
    sget-boolean v0, Lcom/framework/starlib/core/ScreenService;->mpInitialized:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    sget-object v0, Lcom/framework/starlib/core/ScreenService;->imageReader:Landroid/media/ImageReader;

    if-nez v0, :cond_0

    goto :goto_4

    .line 139
    :cond_0
    :try_start_0
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->imageReader:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v1

    if-nez v1, :cond_2

    .line 142
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->reusableBitmap:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 165
    :try_start_1
    invoke-virtual {v1}, Landroid/media/Image;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_1
    return-object v0

    .line 145
    :cond_2
    :try_start_2
    invoke-virtual {v1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    .line 146
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 147
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v3

    .line 148
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v0

    .line 150
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 152
    sget v4, Lcom/framework/starlib/core/ScreenService;->mpWidth:I

    mul-int v4, v4, v0

    if-ne v3, v4, :cond_3

    .line 154
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->reusableBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v2}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    goto :goto_0

    .line 157
    :cond_3
    invoke-static {v2, v3, v0}, Lcom/framework/starlib/core/ScreenService;->copyWithPadding(Ljava/nio/ByteBuffer;II)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    if-eqz v1, :cond_4

    .line 165
    :goto_1
    :try_start_3
    invoke-virtual {v1}, Landroid/media/Image;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    :try_start_4
    const-string v2, "[+]GBDataScreenService"

    const-string v3, "captureByMediaProjection error"

    .line 161
    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v1, :cond_4

    goto :goto_1

    .line 168
    :catch_2
    :cond_4
    :goto_2
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->reusableBitmap:Landroid/graphics/Bitmap;

    return-object v0

    :goto_3
    if-eqz v1, :cond_5

    .line 165
    :try_start_5
    invoke-virtual {v1}, Landroid/media/Image;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 167
    :catch_3
    :cond_5
    throw v0

    :cond_6
    :goto_4
    return-object v1
.end method

.method public static captureSaveScreen()Landroid/graphics/Bitmap;
    .locals 1

    .line 280
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->captureScreen()Landroid/graphics/Bitmap;

    .line 285
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public static captureScreen()Landroid/graphics/Bitmap;
    .locals 2

    .line 254
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 256
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->captureByMediaProjection()Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/framework/starlib/core/ScreenService;->bitmap:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 259
    :cond_0
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->RecycleBitmap()V

    .line 260
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->screenShotByReflect()Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/framework/starlib/core/ScreenService;->bitmap:Landroid/graphics/Bitmap;

    .line 270
    :goto_0
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public static cmpColor(Ljava/lang/String;F)Z
    .locals 7

    .line 413
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    const-string v0, "|"

    .line 414
    invoke-static {p0, v0}, Lcom/framework/starlib/core/ScreenService;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 415
    invoke-static {p0}, Lcom/framework/starlib/core/ScreenService;->UBOUND([Ljava/lang/Object;)I

    move-result v0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_1

    .line 416
    aget-object v0, p0, v1

    invoke-static {v0}, Lcom/framework/starlib/core/ScreenService;->CLNG(Ljava/lang/String;)I

    move-result v0

    const/4 v3, 0x1

    .line 417
    aget-object v4, p0, v3

    invoke-static {v4}, Lcom/framework/starlib/core/ScreenService;->CLNG(Ljava/lang/String;)I

    move-result v4

    .line 418
    aget-object p0, p0, v2

    const-string v2, "-"

    .line 420
    invoke-static {v3, p0, v2}, Lcom/framework/starlib/core/ScreenService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_0

    .line 421
    invoke-static {p0, v2}, Lcom/framework/starlib/core/ScreenService;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 422
    aget-object v1, p0, v1

    .line 423
    aget-object p0, p0, v3

    move-object v6, v1

    move-object v1, p0

    move-object p0, v6

    goto :goto_0

    :cond_0
    const-string v1, "000000"

    .line 428
    :goto_0
    invoke-static {v0, v4}, Lcom/framework/starlib/core/ScreenService;->getColor(II)Ljava/lang/String;

    move-result-object v0

    .line 429
    invoke-static {p0, v1, v0, p1}, Lcom/framework/starlib/core/ScreenService;->CompareColorStr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)Z

    move-result p0

    return p0

    :cond_1
    return v1
.end method

.method public static cmpColorEx(Ljava/lang/String;F)Z
    .locals 8

    .line 389
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->bitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 390
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->captureScreen()Landroid/graphics/Bitmap;

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 394
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2

    const-string v3, ","

    .line 395
    invoke-static {p0, v3}, Lcom/framework/starlib/core/ScreenService;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 396
    array-length v3, p0

    if-lez v3, :cond_2

    .line 397
    array-length v3, p0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_1
    if-ge v4, v3, :cond_3

    aget-object v7, p0, v4

    .line 398
    invoke-static {v7, p1}, Lcom/framework/starlib/core/ScreenService;->cmpColor(Ljava/lang/String;F)Z

    move-result v7

    if-eqz v7, :cond_1

    add-int/lit8 v5, v5, 0x1

    :cond_1
    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_3
    if-eqz v0, :cond_4

    .line 407
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->RecycleBitmap()V

    :cond_4
    int-to-double v3, v5

    int-to-double v5, v6

    div-double/2addr v3, v5

    float-to-double p0, p1

    cmpl-double v0, v3, p0

    if-ltz v0, :cond_5

    goto :goto_2

    :cond_5
    const/4 v1, 0x0

    :goto_2
    return v1
.end method

.method private static copyWithPadding(Ljava/nio/ByteBuffer;II)V
    .locals 10

    .line 173
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->rowPixels:[I

    if-nez v0, :cond_0

    .line 174
    sget v0, Lcom/framework/starlib/core/ScreenService;->mpWidth:I

    sget v1, Lcom/framework/starlib/core/ScreenService;->mpHeight:I

    mul-int v0, v0, v1

    new-array v0, v0, [I

    sput-object v0, Lcom/framework/starlib/core/ScreenService;->rowPixels:[I

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 176
    :goto_0
    sget v9, Lcom/framework/starlib/core/ScreenService;->mpHeight:I

    if-ge v1, v9, :cond_2

    const/4 v2, 0x0

    .line 177
    :goto_1
    sget v3, Lcom/framework/starlib/core/ScreenService;->mpWidth:I

    if-ge v2, v3, :cond_1

    mul-int v3, v1, p1

    mul-int v4, v2, p2

    add-int/2addr v3, v4

    .line 179
    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v5, v3, 0x1

    .line 180
    invoke-virtual {p0, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v6, v3, 0x2

    .line 181
    invoke-virtual {p0, v6}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v6

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v3, v3, 0x3

    .line 182
    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    .line 183
    sget-object v7, Lcom/framework/starlib/core/ScreenService;->rowPixels:[I

    sget v8, Lcom/framework/starlib/core/ScreenService;->mpWidth:I

    mul-int v8, v8, v1

    add-int/2addr v8, v2

    shl-int/lit8 v3, v3, 0x18

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v3, v4

    shl-int/lit8 v4, v5, 0x8

    or-int/2addr v3, v4

    or-int/2addr v3, v6

    aput v3, v7, v8

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 186
    :cond_2
    sget-object v2, Lcom/framework/starlib/core/ScreenService;->reusableBitmap:Landroid/graphics/Bitmap;

    sget-object v3, Lcom/framework/starlib/core/ScreenService;->rowPixels:[I

    const/4 v4, 0x0

    sget v8, Lcom/framework/starlib/core/ScreenService;->mpWidth:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v5, v8

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-void
.end method

.method public static getColor(II)Ljava/lang/String;
    .locals 2

    .line 298
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 299
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->captureScreen()Landroid/graphics/Bitmap;

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 304
    :goto_0
    sget-object v1, Lcom/framework/starlib/core/ScreenService;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    if-ltz p0, :cond_1

    if-ltz p1, :cond_1

    .line 305
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ge p0, v1, :cond_1

    sget-object v1, Lcom/framework/starlib/core/ScreenService;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ge p1, v1, :cond_1

    .line 306
    sget-object v1, Lcom/framework/starlib/core/ScreenService;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, p0, p1}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p0

    .line 307
    invoke-static {p0}, Lcom/framework/starlib/core/ScreenService;->GetRGBFromRGBA(I)Lcom/framework/starlib/core/RGB;

    move-result-object p0

    invoke-static {p0}, Lcom/framework/starlib/core/ScreenService;->RGBToStr(Lcom/framework/starlib/core/RGB;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    const-string p0, "000000"

    :goto_1
    if-eqz v0, :cond_2

    .line 312
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->RecycleBitmap()V

    :cond_2
    return-object p0
.end method

.method public static getColorNum(IIIILjava/lang/String;F)I
    .locals 17

    .line 350
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->bitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 351
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->captureScreen()Landroid/graphics/Bitmap;

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move/from16 v3, p0

    move/from16 v4, p2

    const/4 v5, 0x0

    :goto_1
    if-gt v3, v4, :cond_6

    move/from16 v7, p1

    move/from16 v6, p3

    :goto_2
    if-gt v7, v6, :cond_5

    .line 357
    invoke-static {v3, v7}, Lcom/framework/starlib/core/ScreenService;->getColor(II)Ljava/lang/String;

    move-result-object v8

    .line 358
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_4

    const-string v9, "|"

    move-object/from16 v10, p4

    .line 359
    invoke-static {v10, v9}, Lcom/framework/starlib/core/ScreenService;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 360
    invoke-static {v9}, Lcom/framework/starlib/core/ScreenService;->UBOUND([Ljava/lang/Object;)I

    move-result v11

    if-ltz v11, :cond_3

    .line 361
    array-length v11, v9

    const/4 v12, 0x0

    :goto_3
    if-ge v12, v11, :cond_3

    aget-object v13, v9, v12

    const-string v14, "-"

    .line 362
    invoke-static {v2, v13, v14}, Lcom/framework/starlib/core/ScreenService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v15

    if-lez v15, :cond_1

    .line 363
    invoke-static {v13, v14}, Lcom/framework/starlib/core/ScreenService;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .line 364
    aget-object v14, v13, v1

    .line 365
    aget-object v13, v13, v2

    move/from16 v15, p5

    move-object/from16 v16, v14

    move-object v14, v13

    move-object/from16 v13, v16

    goto :goto_4

    :cond_1
    const-string v14, "000000"

    move/from16 v15, p5

    .line 370
    :goto_4
    invoke-static {v13, v14, v8, v15}, Lcom/framework/starlib/core/ScreenService;->CompareColorStr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)Z

    move-result v13

    if-eqz v13, :cond_2

    add-int/lit8 v5, v5, 0x1

    :cond_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_3
    :goto_5
    move/from16 v15, p5

    goto :goto_6

    :cond_4
    move-object/from16 v10, p4

    goto :goto_5

    :goto_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_5
    move-object/from16 v10, p4

    move/from16 v15, p5

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_6
    if-eqz v0, :cond_7

    .line 380
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->RecycleBitmap()V

    :cond_7
    return v5
.end method

.method public static init()V
    .locals 0

    return-void
.end method

.method public static initMediaProjection(Landroid/media/projection/MediaProjection;)V
    .locals 0

    .line 67
    sput-object p0, Lcom/framework/starlib/core/ScreenService;->savedProjection:Landroid/media/projection/MediaProjection;

    .line 68
    invoke-static {p0}, Lcom/framework/starlib/core/ScreenService;->setupProjection(Landroid/media/projection/MediaProjection;)V

    return-void
.end method

.method public static release()V
    .locals 2

    .line 534
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->releaseProjectionInternals()V

    .line 535
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->reusableBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 536
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->reusableBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 537
    sput-object v1, Lcom/framework/starlib/core/ScreenService;->reusableBitmap:Landroid/graphics/Bitmap;

    .line 539
    :cond_0
    sput-object v1, Lcom/framework/starlib/core/ScreenService;->rowPixels:[I

    return-void
.end method

.method private static releaseProjectionInternals()V
    .locals 1

    const/4 v0, 0x0

    .line 524
    sput-boolean v0, Lcom/framework/starlib/core/ScreenService;->mpInitialized:Z

    .line 525
    :try_start_0
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/framework/starlib/core/ScreenService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 526
    :catch_0
    :cond_0
    :try_start_1
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->imageReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/framework/starlib/core/ScreenService;->imageReader:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 527
    :catch_1
    :cond_1
    :try_start_2
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/framework/starlib/core/ScreenService;->mediaProjection:Landroid/media/projection/MediaProjection;

    invoke-virtual {v0}, Landroid/media/projection/MediaProjection;->stop()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_2
    const/4 v0, 0x0

    .line 528
    sput-object v0, Lcom/framework/starlib/core/ScreenService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 529
    sput-object v0, Lcom/framework/starlib/core/ScreenService;->imageReader:Landroid/media/ImageReader;

    .line 530
    sput-object v0, Lcom/framework/starlib/core/ScreenService;->mediaProjection:Landroid/media/projection/MediaProjection;

    return-void
.end method

.method public static rgbaToRGB(IIIIIIF)Lcom/framework/starlib/core/RGB;
    .locals 2

    .line 329
    new-instance v0, Lcom/framework/starlib/core/RGB;

    invoke-direct {v0}, Lcom/framework/starlib/core/RGB;-><init>()V

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p6

    int-to-float p0, p0

    mul-float p0, p0, v1

    int-to-float p3, p3

    mul-float p3, p3, p6

    add-float/2addr p0, p3

    float-to-int p0, p0

    .line 330
    iput p0, v0, Lcom/framework/starlib/core/RGB;->R:I

    int-to-float p0, p1

    mul-float p0, p0, v1

    int-to-float p1, p4

    mul-float p1, p1, p6

    add-float/2addr p0, p1

    float-to-int p0, p0

    .line 331
    iput p0, v0, Lcom/framework/starlib/core/RGB;->G:I

    int-to-float p0, p2

    mul-float v1, v1, p0

    int-to-float p0, p5

    mul-float p6, p6, p0

    add-float/2addr v1, p6

    float-to-int p0, v1

    .line 332
    iput p0, v0, Lcom/framework/starlib/core/RGB;->B:I

    return-object v0
.end method

.method private static saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 507
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 508
    :try_start_1
    sget-object p1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x64

    invoke-virtual {p0, p1, v1, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 509
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 507
    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    .line 509
    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    :try_start_5
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p0

    .line 510
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public static screenShotByReflect()Landroid/graphics/Bitmap;
    .locals 12

    .line 194
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 195
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 196
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    const/4 v1, 0x2

    new-array v2, v1, [F

    .line 198
    iget v3, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    const/4 v4, 0x0

    aput v3, v2, v4

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v0, v0

    const/4 v3, 0x1

    aput v0, v2, v3

    const/4 v0, 0x0

    .line 200
    :try_start_0
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v6, 0x1b

    const-string v7, "screenshot"

    const-string v8, "android.view.SurfaceControl"

    if-le v5, v6, :cond_1

    .line 201
    :try_start_1
    aget v5, v2, v4

    .line 202
    aget v2, v2, v3

    .line 203
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 204
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 206
    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v8, 0x4

    new-array v9, v8, [Ljava/lang/Class;

    .line 207
    const-class v10, Landroid/graphics/Rect;

    aput-object v10, v9, v4

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v3

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v1

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x3

    aput-object v10, v9, v11

    invoke-virtual {v6, v7, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 209
    invoke-virtual {v7, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 211
    sget-boolean v9, Lcom/framework/starlib/core/ScreenService;->IsCloudPhone:Z

    if-eqz v9, :cond_0

    .line 212
    sget v2, Lcom/framework/starlib/core/ScreenService;->PreSetResolutionX:I

    .line 213
    sget v5, Lcom/framework/starlib/core/ScreenService;->PreSetResolutionY:I

    :cond_0
    new-array v8, v8, [Ljava/lang/Object;

    .line 216
    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9}, Landroid/graphics/Rect;-><init>()V

    aput-object v9, v8, v4

    .line 217
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v8, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v8, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v11

    .line 216
    invoke-virtual {v7, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 218
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 219
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    .line 222
    :cond_1
    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    new-array v6, v1, [Ljava/lang/Class;

    .line 223
    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v4

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v3

    invoke-virtual {v5, v7, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v1, v1, [Ljava/lang/Object;

    .line 224
    aget v6, v2, v4

    float-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v4

    aget v2, v2, v3

    float-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-virtual {v5, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "[+]screenShotByReflect"

    const-string v3, "[+]screenShotByReflect Error"

    .line 227
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static setPendingProjection(Landroid/media/projection/MediaProjection;)V
    .locals 0

    .line 77
    sput-object p0, Lcom/framework/starlib/core/ScreenService;->savedProjection:Landroid/media/projection/MediaProjection;

    return-void
.end method

.method public static setupPendingProjection()V
    .locals 1

    .line 82
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->savedProjection:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/framework/starlib/core/ScreenService;->mpInitialized:Z

    if-nez v0, :cond_0

    .line 83
    sget-object v0, Lcom/framework/starlib/core/ScreenService;->savedProjection:Landroid/media/projection/MediaProjection;

    invoke-static {v0}, Lcom/framework/starlib/core/ScreenService;->setupProjection(Landroid/media/projection/MediaProjection;)V

    :cond_0
    return-void
.end method

.method private static declared-synchronized setupProjection(Landroid/media/projection/MediaProjection;)V
    .locals 13

    const-class v0, Lcom/framework/starlib/core/ScreenService;

    monitor-enter v0

    .line 89
    :try_start_0
    invoke-static {}, Lcom/framework/starlib/core/ScreenService;->releaseProjectionInternals()V

    .line 91
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 92
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    sput v2, Lcom/framework/starlib/core/ScreenService;->mpWidth:I

    .line 93
    iget v2, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    sput v2, Lcom/framework/starlib/core/ScreenService;->mpHeight:I

    .line 94
    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    sput v1, Lcom/framework/starlib/core/ScreenService;->mpDensity:I

    const-string v1, "[+]GBDataScreenService"

    .line 95
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setupProjection: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v3, Lcom/framework/starlib/core/ScreenService;->mpWidth:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v3, Lcom/framework/starlib/core/ScreenService;->mpHeight:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " dpi="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v3, Lcom/framework/starlib/core/ScreenService;->mpDensity:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    sget-object v1, Lcom/framework/starlib/core/ScreenService;->reusableBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/framework/starlib/core/ScreenService;->reusableBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 98
    :cond_0
    sget v1, Lcom/framework/starlib/core/ScreenService;->mpWidth:I

    sget v2, Lcom/framework/starlib/core/ScreenService;->mpHeight:I

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    sput-object v1, Lcom/framework/starlib/core/ScreenService;->reusableBitmap:Landroid/graphics/Bitmap;

    .line 101
    :cond_1
    sput-object p0, Lcom/framework/starlib/core/ScreenService;->mediaProjection:Landroid/media/projection/MediaProjection;

    .line 103
    new-instance v1, Lcom/framework/starlib/core/ScreenService$1;

    invoke-direct {v1}, Lcom/framework/starlib/core/ScreenService$1;-><init>()V

    new-instance v2, Landroid/os/Handler;

    .line 110
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 103
    invoke-virtual {p0, v1, v2}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V

    const-string p0, "[+]GBDataScreenService"

    const-string v1, "setupProjection: creating ImageReader..."

    .line 112
    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    sget p0, Lcom/framework/starlib/core/ScreenService;->mpWidth:I

    sget v1, Lcom/framework/starlib/core/ScreenService;->mpHeight:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    invoke-static {p0, v1, v3, v2}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p0

    sput-object p0, Lcom/framework/starlib/core/ScreenService;->imageReader:Landroid/media/ImageReader;

    const-string p0, "[+]GBDataScreenService"

    const-string v1, "setupProjection: creating VirtualDisplay..."

    .line 115
    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    sget-object v4, Lcom/framework/starlib/core/ScreenService;->mediaProjection:Landroid/media/projection/MediaProjection;

    const-string v5, "ScreenCap"

    sget v6, Lcom/framework/starlib/core/ScreenService;->mpWidth:I

    sget v7, Lcom/framework/starlib/core/ScreenService;->mpHeight:I

    sget v8, Lcom/framework/starlib/core/ScreenService;->mpDensity:I

    const/16 v9, 0x10

    sget-object p0, Lcom/framework/starlib/core/ScreenService;->imageReader:Landroid/media/ImageReader;

    .line 120
    invoke-virtual {p0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 116
    invoke-virtual/range {v4 .. v12}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object p0

    sput-object p0, Lcom/framework/starlib/core/ScreenService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 122
    sput-boolean v3, Lcom/framework/starlib/core/ScreenService;->mpInitialized:Z

    const-string p0, "[+]GBDataScreenService"

    .line 123
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MediaProjection ready ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/framework/starlib/core/ScreenService;->mpWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/framework/starlib/core/ScreenService;->mpHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    const/4 v1, 0x0

    .line 125
    :try_start_1
    sput-boolean v1, Lcom/framework/starlib/core/ScreenService;->mpInitialized:Z

    const-string v1, "[+]GBDataScreenService"

    .line 126
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setupProjection FAILED: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 128
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0

    throw p0
.end method

.method public static writeBytesToFile(Ljava/lang/String;[B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 515
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 516
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 517
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception p0

    .line 515
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    .line 517
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method
