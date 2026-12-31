.class Lcom/topjohnwu/superuser/internal/SerialExecutorService;
.super Ljava/util/concurrent/AbstractExecutorService;
.source "SerialExecutorService.java"


# instance fields
.field private isShutdown:Z

.field private mActive:Ljava/util/concurrent/FutureTask;

.field private mTasks:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/util/concurrent/FutureTask;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/util/concurrent/AbstractExecutorService;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mTasks:Ljava/util/ArrayDeque;

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->isShutdown:Z

    return-void
.end method

.method private declared-synchronized scheduleNext()V
    .locals 2

    monitor-enter p0

    .line 56
    :try_start_0
    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mTasks:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/FutureTask;

    iput-object v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mActive:Ljava/util/concurrent/FutureTask;

    if-eqz v0, :cond_0

    .line 57
    sget-object v0, Lcom/topjohnwu/superuser/Shell;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    iget-object v1, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mActive:Ljava/util/concurrent/FutureTask;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public declared-synchronized awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    monitor-enter p0

    .line 91
    :try_start_0
    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mActive:Ljava/util/concurrent/FutureTask;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 92
    monitor-exit p0

    return v1

    .line 94
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mActive:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 98
    :catch_0
    monitor-exit p0

    return v1

    :catch_1
    const/4 p1, 0x0

    .line 96
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized execute(Ljava/lang/Runnable;)V
    .locals 3

    monitor-enter p0

    .line 39
    :try_start_0
    iget-boolean v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->isShutdown:Z

    if-nez v0, :cond_1

    .line 43
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lcom/topjohnwu/superuser/internal/-$$Lambda$SerialExecutorService$iJLBl5x5Wvr93ScpxhmaJKqN0bc;

    invoke-direct {v1, p0, p1}, Lcom/topjohnwu/superuser/internal/-$$Lambda$SerialExecutorService$iJLBl5x5Wvr93ScpxhmaJKqN0bc;-><init>(Lcom/topjohnwu/superuser/internal/SerialExecutorService;Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    invoke-direct {v0, v1, p1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/lang/Runnable;Ljava/lang/Object;)V

    .line 47
    iget-object p1, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mActive:Ljava/util/concurrent/FutureTask;

    if-nez p1, :cond_0

    .line 48
    iput-object v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mActive:Ljava/util/concurrent/FutureTask;

    .line 49
    sget-object p1, Lcom/topjohnwu/superuser/Shell;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 51
    :cond_0
    iget-object p1, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mTasks:Ljava/util/ArrayDeque;

    invoke-virtual {p1, v0}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    :goto_0
    monitor-exit p0

    return-void

    .line 40
    :cond_1
    :try_start_1
    new-instance v0, Ljava/util/concurrent/RejectedExecutionException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Task "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " rejected from "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/concurrent/RejectedExecutionException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized isShutdown()Z
    .locals 1

    monitor-enter p0

    .line 80
    :try_start_0
    iget-boolean v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->isShutdown:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isTerminated()Z
    .locals 1

    monitor-enter p0

    .line 85
    :try_start_0
    iget-boolean v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->isShutdown:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mTasks:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public synthetic lambda$execute$0$SerialExecutorService(Ljava/lang/Runnable;)V
    .locals 0

    .line 44
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 45
    invoke-direct {p0}, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->scheduleNext()V

    return-void
.end method

.method public declared-synchronized shutdown()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    .line 63
    :try_start_0
    iput-boolean v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->isShutdown:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized shutdownNow()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x1

    .line 68
    :try_start_0
    iput-boolean v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->isShutdown:Z

    .line 69
    iget-object v1, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mActive:Ljava/util/concurrent/FutureTask;

    if-eqz v1, :cond_0

    .line 70
    iget-object v1, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mActive:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 72
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mTasks:Ljava/util/ArrayDeque;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 74
    :try_start_2
    iget-object v1, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mTasks:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 72
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 74
    :try_start_3
    iget-object v1, p0, Lcom/topjohnwu/superuser/internal/SerialExecutorService;->mTasks:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    .line 75
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method
