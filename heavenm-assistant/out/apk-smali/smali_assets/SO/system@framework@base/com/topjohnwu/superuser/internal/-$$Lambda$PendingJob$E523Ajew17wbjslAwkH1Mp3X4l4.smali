.class public final synthetic Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$E523Ajew17wbjslAwkH1Mp3X4l4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/topjohnwu/superuser/Shell$GetShellCallback;


# instance fields
.field public final synthetic f$0:Lcom/topjohnwu/superuser/internal/PendingJob;

.field public final synthetic f$1:Lcom/topjohnwu/superuser/Shell$ResultCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/topjohnwu/superuser/internal/PendingJob;Lcom/topjohnwu/superuser/Shell$ResultCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$E523Ajew17wbjslAwkH1Mp3X4l4;->f$0:Lcom/topjohnwu/superuser/internal/PendingJob;

    iput-object p2, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$E523Ajew17wbjslAwkH1Mp3X4l4;->f$1:Lcom/topjohnwu/superuser/Shell$ResultCallback;

    return-void
.end method


# virtual methods
.method public final onShell(Lcom/topjohnwu/superuser/Shell;)V
    .locals 2

    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$E523Ajew17wbjslAwkH1Mp3X4l4;->f$0:Lcom/topjohnwu/superuser/internal/PendingJob;

    iget-object v1, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$E523Ajew17wbjslAwkH1Mp3X4l4;->f$1:Lcom/topjohnwu/superuser/Shell$ResultCallback;

    invoke-virtual {v0, v1, p1}, Lcom/topjohnwu/superuser/internal/PendingJob;->lambda$submit$1$PendingJob(Lcom/topjohnwu/superuser/Shell$ResultCallback;Lcom/topjohnwu/superuser/Shell;)V

    return-void
.end method
