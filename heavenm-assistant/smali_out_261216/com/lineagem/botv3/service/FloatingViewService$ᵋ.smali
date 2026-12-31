.class public Lcom/lineagem/botv3/service/FloatingViewService$ᵋ;
.super Ljava/util/TimerTask;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/botv3/service/FloatingViewService;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic ܟ:Lcom/lineagem/botv3/service/FloatingViewService;


# direct methods
.method public constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/lineagem/botv3/service/FloatingViewService$ᵋ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/lineagem/botv3/service/FloatingViewService$ᵋ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :try_start_hb
    invoke-static {v0}, Lcom/lineagem/botv3/service/FloatingViewService;->heartbeat(Landroid/content/Context;)Z

    .line 8
    .line 9
    .line 10
    move-result v0
    :try_end_hb
    .catch Ljava/lang/Throwable; { :try_start_hb .. :try_end_hb } :Lcatch_hb

    .line 11
    if-nez v0, :cond_10

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    nop

    .line 15
    .line 16
    .line 17
    :cond_10
    return-void
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    :Lcatch_hb
    return-void
.end method
