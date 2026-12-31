.class Lcom/topjohnwu/superuser/internal/PendingJob;
.super Lcom/topjohnwu/superuser/internal/JobImpl;
.source "PendingJob.java"


# instance fields
.field private isSU:Z

.field private retry:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/topjohnwu/superuser/internal/JobImpl;-><init>()V

    .line 30
    iput-boolean p1, p0, Lcom/topjohnwu/superuser/internal/PendingJob;->isSU:Z

    const/4 p1, 0x0

    .line 31
    iput-boolean p1, p0, Lcom/topjohnwu/superuser/internal/PendingJob;->retry:Z

    .line 32
    invoke-static {}, Lcom/topjohnwu/superuser/internal/NOPList;->getInstance()Lcom/topjohnwu/superuser/internal/NOPList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/topjohnwu/superuser/internal/PendingJob;->to(Ljava/util/List;)Lcom/topjohnwu/superuser/Shell$Job;

    return-void
.end method


# virtual methods
.method public exec()Lcom/topjohnwu/superuser/Shell$Result;
    .locals 2

    .line 39
    :try_start_0
    invoke-static {}, Lcom/topjohnwu/superuser/Shell;->getShell()Lcom/topjohnwu/superuser/Shell;

    move-result-object v0

    check-cast v0, Lcom/topjohnwu/superuser/internal/ShellImpl;

    iput-object v0, p0, Lcom/topjohnwu/superuser/internal/PendingJob;->shell:Lcom/topjohnwu/superuser/internal/ShellImpl;
    :try_end_0
    .catch Lcom/topjohnwu/superuser/NoShellException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    iget-boolean v0, p0, Lcom/topjohnwu/superuser/internal/PendingJob;->isSU:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/PendingJob;->shell:Lcom/topjohnwu/superuser/internal/ShellImpl;

    invoke-virtual {v0}, Lcom/topjohnwu/superuser/internal/ShellImpl;->isRoot()Z

    move-result v0

    if-nez v0, :cond_0

    .line 44
    sget-object v0, Lcom/topjohnwu/superuser/internal/ResultImpl;->INSTANCE:Lcom/topjohnwu/superuser/Shell$Result;

    return-object v0

    .line 45
    :cond_0
    invoke-super {p0}, Lcom/topjohnwu/superuser/internal/JobImpl;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object v0

    .line 46
    iget-boolean v1, p0, Lcom/topjohnwu/superuser/internal/PendingJob;->retry:Z

    if-nez v1, :cond_1

    sget-object v1, Lcom/topjohnwu/superuser/internal/ResultImpl;->SHELL_ERR:Lcom/topjohnwu/superuser/Shell$Result;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    .line 48
    iput-boolean v0, p0, Lcom/topjohnwu/superuser/internal/PendingJob;->retry:Z

    .line 49
    invoke-virtual {p0}, Lcom/topjohnwu/superuser/internal/PendingJob;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object v0

    :cond_1
    return-object v0

    .line 41
    :catch_0
    sget-object v0, Lcom/topjohnwu/superuser/internal/ResultImpl;->INSTANCE:Lcom/topjohnwu/superuser/Shell$Result;

    return-object v0
.end method

.method public synthetic lambda$null$0$PendingJob(Lcom/topjohnwu/superuser/Shell$ResultCallback;Lcom/topjohnwu/superuser/Shell$Result;)V
    .locals 1

    .line 63
    iget-boolean v0, p0, Lcom/topjohnwu/superuser/internal/PendingJob;->retry:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/topjohnwu/superuser/internal/ResultImpl;->SHELL_ERR:Lcom/topjohnwu/superuser/Shell$Result;

    if-ne p2, v0, :cond_0

    const/4 p2, 0x1

    .line 65
    iput-boolean p2, p0, Lcom/topjohnwu/superuser/internal/PendingJob;->retry:Z

    .line 66
    invoke-virtual {p0, p1}, Lcom/topjohnwu/superuser/internal/PendingJob;->submit(Lcom/topjohnwu/superuser/Shell$ResultCallback;)V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 68
    invoke-interface {p1, p2}, Lcom/topjohnwu/superuser/Shell$ResultCallback;->onResult(Lcom/topjohnwu/superuser/Shell$Result;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public synthetic lambda$submit$1$PendingJob(Lcom/topjohnwu/superuser/Shell$ResultCallback;Lcom/topjohnwu/superuser/Shell;)V
    .locals 1

    .line 57
    iget-boolean v0, p0, Lcom/topjohnwu/superuser/internal/PendingJob;->isSU:Z

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/topjohnwu/superuser/Shell;->isRoot()Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 58
    sget-object p2, Lcom/topjohnwu/superuser/internal/ResultImpl;->INSTANCE:Lcom/topjohnwu/superuser/Shell$Result;

    invoke-interface {p1, p2}, Lcom/topjohnwu/superuser/Shell$ResultCallback;->onResult(Lcom/topjohnwu/superuser/Shell$Result;)V

    return-void

    .line 61
    :cond_0
    check-cast p2, Lcom/topjohnwu/superuser/internal/ShellImpl;

    iput-object p2, p0, Lcom/topjohnwu/superuser/internal/PendingJob;->shell:Lcom/topjohnwu/superuser/internal/ShellImpl;

    .line 62
    new-instance p2, Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$m1IB2VIa3c0_nYx_M-NPJ1MgkxM;

    invoke-direct {p2, p0, p1}, Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$m1IB2VIa3c0_nYx_M-NPJ1MgkxM;-><init>(Lcom/topjohnwu/superuser/internal/PendingJob;Lcom/topjohnwu/superuser/Shell$ResultCallback;)V

    invoke-super {p0, p2}, Lcom/topjohnwu/superuser/internal/JobImpl;->submit(Lcom/topjohnwu/superuser/Shell$ResultCallback;)V

    return-void
.end method

.method public submit(Lcom/topjohnwu/superuser/Shell$ResultCallback;)V
    .locals 1

    .line 56
    new-instance v0, Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$E523Ajew17wbjslAwkH1Mp3X4l4;

    invoke-direct {v0, p0, p1}, Lcom/topjohnwu/superuser/internal/-$$Lambda$PendingJob$E523Ajew17wbjslAwkH1Mp3X4l4;-><init>(Lcom/topjohnwu/superuser/internal/PendingJob;Lcom/topjohnwu/superuser/Shell$ResultCallback;)V

    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->getShell(Lcom/topjohnwu/superuser/Shell$GetShellCallback;)V

    return-void
.end method
