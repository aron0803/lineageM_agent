.class public final synthetic Lcom/topjohnwu/superuser/internal/-$$Lambda$InternalUtils$EVfSvl67XN44sQBAXrRCg91llVg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final synthetic INSTANCE:Lcom/topjohnwu/superuser/internal/-$$Lambda$InternalUtils$EVfSvl67XN44sQBAXrRCg91llVg;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/topjohnwu/superuser/internal/-$$Lambda$InternalUtils$EVfSvl67XN44sQBAXrRCg91llVg;

    invoke-direct {v0}, Lcom/topjohnwu/superuser/internal/-$$Lambda$InternalUtils$EVfSvl67XN44sQBAXrRCg91llVg;-><init>()V

    sput-object v0, Lcom/topjohnwu/superuser/internal/-$$Lambda$InternalUtils$EVfSvl67XN44sQBAXrRCg91llVg;->INSTANCE:Lcom/topjohnwu/superuser/internal/-$$Lambda$InternalUtils$EVfSvl67XN44sQBAXrRCg91llVg;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    invoke-static {}, Lcom/topjohnwu/superuser/internal/InternalUtils;->lambda$getContext$0()V

    return-void
.end method
