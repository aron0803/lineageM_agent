.class public Lcom/topjohnwu/superuser/internal/UiThreadHandler;
.super Ljava/lang/Object;
.source "UiThreadHandler.java"


# static fields
.field public static handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 25
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/topjohnwu/superuser/internal/UiThreadHandler;->handler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$runWithLock$0(Ljava/lang/Object;Ljava/lang/Runnable;)V
    .locals 0

    .line 37
    monitor-enter p0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public static run(Ljava/lang/Runnable;)V
    .locals 1

    .line 27
    invoke-static {}, Lcom/topjohnwu/superuser/ShellUtils;->onMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 28
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 30
    :cond_0
    sget-object v0, Lcom/topjohnwu/superuser/internal/UiThreadHandler;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public static runAndWait(Ljava/lang/Runnable;)V
    .locals 1

    .line 41
    invoke-static {}, Lcom/topjohnwu/superuser/ShellUtils;->onMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 42
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 44
    :cond_0
    new-instance v0, Lcom/topjohnwu/superuser/internal/WaitRunnable;

    invoke-direct {v0, p0}, Lcom/topjohnwu/superuser/internal/WaitRunnable;-><init>(Ljava/lang/Runnable;)V

    .line 45
    sget-object p0, Lcom/topjohnwu/superuser/internal/UiThreadHandler;->handler:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 46
    invoke-virtual {v0}, Lcom/topjohnwu/superuser/internal/WaitRunnable;->waitUntilDone()V

    :goto_0
    return-void
.end method

.method public static runWithLock(Ljava/lang/Object;Ljava/lang/Runnable;)V
    .locals 2

    .line 34
    invoke-static {}, Lcom/topjohnwu/superuser/ShellUtils;->onMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 35
    monitor-enter p0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 37
    :cond_0
    sget-object v0, Lcom/topjohnwu/superuser/internal/UiThreadHandler;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/topjohnwu/superuser/internal/-$$Lambda$UiThreadHandler$ai06ZXJ0k0RoVAXjfN3LP6eQ9Ow;

    invoke-direct {v1, p0, p1}, Lcom/topjohnwu/superuser/internal/-$$Lambda$UiThreadHandler$ai06ZXJ0k0RoVAXjfN3LP6eQ9Ow;-><init>(Ljava/lang/Object;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method
