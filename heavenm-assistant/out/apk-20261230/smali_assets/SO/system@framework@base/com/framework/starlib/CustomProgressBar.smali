.class public Lcom/framework/starlib/CustomProgressBar;
.super Landroid/widget/ProgressBar;
.source "CustomProgressBar.java"


# instance fields
.field private Deducttext2:Ljava/lang/String;

.field dPaint:Landroid/graphics/Paint;

.field private mPaint:Landroid/graphics/Paint;

.field private rect:Landroid/graphics/Rect;

.field private text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/framework/starlib/CustomProgressBar;->rect:Landroid/graphics/Rect;

    .line 17
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/framework/starlib/CustomProgressBar;->mPaint:Landroid/graphics/Paint;

    .line 24
    invoke-direct {p0}, Lcom/framework/starlib/CustomProgressBar;->initText()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 16
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/framework/starlib/CustomProgressBar;->rect:Landroid/graphics/Rect;

    .line 17
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/framework/starlib/CustomProgressBar;->mPaint:Landroid/graphics/Paint;

    .line 36
    invoke-direct {p0}, Lcom/framework/starlib/CustomProgressBar;->initText()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 16
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/framework/starlib/CustomProgressBar;->rect:Landroid/graphics/Rect;

    .line 17
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/framework/starlib/CustomProgressBar;->mPaint:Landroid/graphics/Paint;

    .line 30
    invoke-direct {p0}, Lcom/framework/starlib/CustomProgressBar;->initText()V

    return-void
.end method

.method private initText()V
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/framework/starlib/CustomProgressBar;->mPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    monitor-enter p0

    .line 47
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->onDraw(Landroid/graphics/Canvas;)V

    .line 50
    iget-object v0, p0, Lcom/framework/starlib/CustomProgressBar;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 52
    iget-object v0, p0, Lcom/framework/starlib/CustomProgressBar;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/framework/starlib/CustomProgressBar;->text:Ljava/lang/String;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/framework/starlib/CustomProgressBar;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Lcom/framework/starlib/CustomProgressBar;->rect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 53
    invoke-virtual {p0}, Lcom/framework/starlib/CustomProgressBar;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lcom/framework/starlib/CustomProgressBar;->rect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    sub-int/2addr v0, v1

    .line 55
    invoke-virtual {p0}, Lcom/framework/starlib/CustomProgressBar;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lcom/framework/starlib/CustomProgressBar;->rect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    sub-int/2addr v1, v2

    .line 56
    iget-object v2, p0, Lcom/framework/starlib/CustomProgressBar;->text:Ljava/lang/String;

    int-to-float v0, v0

    int-to-float v1, v1

    iget-object v3, p0, Lcom/framework/starlib/CustomProgressBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setProgress(I)V
    .locals 0

    monitor-enter p0

    .line 42
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/framework/starlib/CustomProgressBar;->text:Ljava/lang/String;

    return-void
.end method
