.class Lcom/framework/starlib/FloatActionController$LittleMonkProviderHolder;
.super Ljava/lang/Object;
.source "FloatActionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/FloatActionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LittleMonkProviderHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/framework/starlib/FloatActionController;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 35
    new-instance v0, Lcom/framework/starlib/FloatActionController;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/framework/starlib/FloatActionController;-><init>(Lcom/framework/starlib/FloatActionController$1;)V

    sput-object v0, Lcom/framework/starlib/FloatActionController$LittleMonkProviderHolder;->sInstance:Lcom/framework/starlib/FloatActionController;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/framework/starlib/FloatActionController;
    .locals 1

    .line 34
    sget-object v0, Lcom/framework/starlib/FloatActionController$LittleMonkProviderHolder;->sInstance:Lcom/framework/starlib/FloatActionController;

    return-object v0
.end method
