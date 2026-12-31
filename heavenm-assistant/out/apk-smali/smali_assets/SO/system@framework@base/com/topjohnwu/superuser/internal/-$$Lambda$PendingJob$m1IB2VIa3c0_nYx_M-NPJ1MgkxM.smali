.class public final synthetic Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$m1IB2VIa3c0_nYx_M-NPJ1MgkxM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/topjohnwu/superuser/Shell$ResultCallback;


# instance fields
.field public final synthetic f$0:Lcom/topjohnwu/superuser/internal/PendingJob;

.field public final synthetic f$1:Lcom/topjohnwu/superuser/Shell$ResultCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/topjohnwu/superuser/internal/PendingJob;Lcom/topjohnwu/superuser/Shell$ResultCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$m1IB2VIa3c0_nYx_M-NPJ1MgkxM;->f$0:Lcom/topjohnwu/superuser/internal/PendingJob;

    iput-object p2, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$m1IB2VIa3c0_nYx_M-NPJ1MgkxM;->f$1:Lcom/topjohnwu/superuser/Shell$ResultCallback;

    return-void
.end method


# virtual methods
.method public final onResult(Lcom/topjohnwu/superuser/Shell$Result;)V
    .locals 2

    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$m1IB2VIa3c0_nYx_M-NPJ1MgkxM;->f$0:Lcom/topjohnwu/superuser/internal/PendingJob;

    iget-object v1, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$m1IB2VIa3c0_nYx_M-NPJ1MgkxM;->f$1:Lcom/topjohnwu/superuser/Shell$ResultCallback;

    invoke-virtual {v0, v1, p1}, Lcom/topjohnwu/superuser/internal/PendingJob;->lambda$null$0$PendingJob(Lcom/topjohnwu/superuser/Shell$ResultCallback;Lcom/topjohnwu/superuser/Shell$Result;)V

    return-void
.end method
