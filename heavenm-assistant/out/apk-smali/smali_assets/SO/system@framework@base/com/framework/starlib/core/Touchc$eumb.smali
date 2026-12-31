.class Lcom/framework/starlib/core/Touchc$eumb;
.super Ljava/lang/Object;
.source "Touchc.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/core/Touchc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "eumb"
.end annotation


# instance fields
.field public a:Z

.field public b:I

.field public c:I

.field public d:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 306
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 307
    iput-boolean v0, p0, Lcom/framework/starlib/core/Touchc$eumb;->a:Z

    .line 308
    iput v0, p0, Lcom/framework/starlib/core/Touchc$eumb;->b:I

    .line 309
    iput v0, p0, Lcom/framework/starlib/core/Touchc$eumb;->c:I

    .line 310
    iput v0, p0, Lcom/framework/starlib/core/Touchc$eumb;->d:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/framework/starlib/core/Touchc$1;)V
    .locals 0

    .line 300
    invoke-direct {p0}, Lcom/framework/starlib/core/Touchc$eumb;-><init>()V

    return-void
.end method
