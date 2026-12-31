.class public Lcom/lineagem/pronew/service/FloatingViewService$RestartScriptThread;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RestartScriptThread"
.end annotation


# instance fields
.field BotService:Lcom/lineagem/pronew/service/FloatingViewService;

.field ExecuteLib:Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;

.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 2214
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$RestartScriptThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2211
    new-instance p1, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;

    invoke-direct {p1}, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$RestartScriptThread;->ExecuteLib:Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;

    .line 2215
    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$RestartScriptThread;->BotService:Lcom/lineagem/pronew/service/FloatingViewService;

    .line 2216
    iput-object p2, p1, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->BotService:Lcom/lineagem/pronew/service/FloatingViewService;

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$FloatingViewService$RestartScriptThread()V
    .locals 1

    .line 2224
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$RestartScriptThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->OnScriptStop()V

    return-void
.end method

.method public synthetic lambda$run$1$FloatingViewService$RestartScriptThread()V
    .locals 1

    .line 2234
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$RestartScriptThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->OnScriptRun()V

    return-void
.end method

.method public run()V
    .locals 3

    .line 2221
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$RestartScriptThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "F2YKJw8nNxoMNAEwHwYe"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 2222
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2223
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$RestartScriptThread$kOrE3YfHCjBIncjGX4smnC3T0T8;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$RestartScriptThread$kOrE3YfHCjBIncjGX4smnC3T0T8;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$RestartScriptThread;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const-wide/16 v0, 0xdac

    .line 2228
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2232
    :catch_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2233
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$RestartScriptThread$EsOZa3ozmOutEjrzW8evjY3GXe4;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$RestartScriptThread$EsOZa3ozmOutEjrzW8evjY3GXe4;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$RestartScriptThread;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2237
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$RestartScriptThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "F2YKJw8nNxoMNAExHgc="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
