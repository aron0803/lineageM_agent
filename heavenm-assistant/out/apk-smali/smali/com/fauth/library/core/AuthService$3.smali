.class Lcom/fauth/library/core/AuthService$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fauth/library/core/AuthService;->startHeartbeat(Lcom/fauth/library/core/AuthService$AuthHeartbeatCallBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fauth/library/core/AuthService;


# direct methods
.method constructor <init>(Lcom/fauth/library/core/AuthService;)V
    .locals 0

    iput-object p1, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v0}, Lcom/fauth/library/core/AuthService;->access$1200(Lcom/fauth/library/core/AuthService;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-wide/16 v0, 0x3e8

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    iget-object v0, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v0}, Lcom/fauth/library/core/AuthService;->access$204(Lcom/fauth/library/core/AuthService;)I

    move-result v0

    iget-object v1, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v1}, Lcom/fauth/library/core/AuthService;->access$300(Lcom/fauth/library/core/AuthService;)I

    move-result v1

    div-int/lit8 v1, v1, 0x3

    if-ge v0, v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/fauth/library/core/AuthService;->access$202(Lcom/fauth/library/core/AuthService;I)I

    invoke-static {}, Lcom/fauth/library/core/AuthService;->getInstance()Lcom/fauth/library/core/AuthService;

    move-result-object v0

    iget-object v2, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v2}, Lcom/fauth/library/core/AuthService;->access$1300(Lcom/fauth/library/core/AuthService;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/fauth/library/core/AuthService$3$1;

    invoke-direct {v3, p0}, Lcom/fauth/library/core/AuthService$3$1;-><init>(Lcom/fauth/library/core/AuthService$3;)V

    invoke-virtual {v0, v2, v3}, Lcom/fauth/library/core/AuthService;->sendAuth(Ljava/lang/String;Lcom/fauth/library/core/AuthService$AuthCallBack;)V

    const-wide/16 v2, 0x1388

    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_2
    invoke-static {}, Lcom/fauth/library/utils/Utils;->getTime()I

    move-result v0

    iget-object v2, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v2}, Lcom/fauth/library/core/AuthService;->access$800(Lcom/fauth/library/core/AuthService;)I

    move-result v3

    sub-int/2addr v0, v3

    invoke-static {v2, v0}, Lcom/fauth/library/core/AuthService;->access$1402(Lcom/fauth/library/core/AuthService;I)I

    iget-object v0, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v0}, Lcom/fauth/library/core/AuthService;->access$1500(Lcom/fauth/library/core/AuthService;)Lcom/fauth/library/core/AuthService$AuthHeartbeatCallBack;

    move-result-object v0

    iget-object v2, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-virtual {v2}, Lcom/fauth/library/core/AuthService;->getCardMinutesOfTwo()J

    move-result-wide v2

    invoke-interface {v0, v2, v3}, Lcom/fauth/library/core/AuthService$AuthHeartbeatCallBack;->onPoll(J)V

    iget-object v0, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-virtual {v0}, Lcom/fauth/library/core/AuthService;->isAuth()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    const-string v2, ""

    invoke-static {v0, v2}, Lcom/fauth/library/core/AuthService;->access$902(Lcom/fauth/library/core/AuthService;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v0, v1}, Lcom/fauth/library/core/AuthService;->access$1202(Lcom/fauth/library/core/AuthService;Z)Z

    iget-object v0, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v0}, Lcom/fauth/library/core/AuthService;->access$1500(Lcom/fauth/library/core/AuthService;)Lcom/fauth/library/core/AuthService$AuthHeartbeatCallBack;

    move-result-object v0

    iget-object v1, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v1}, Lcom/fauth/library/core/AuthService;->access$1300(Lcom/fauth/library/core/AuthService;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v2}, Lcom/fauth/library/core/AuthService;->access$700(Lcom/fauth/library/core/AuthService;)Lcom/fauth/library/entity/AuthResult;

    move-result-object v2

    iget-object v3, p0, Lcom/fauth/library/core/AuthService$3;->this$0:Lcom/fauth/library/core/AuthService;

    invoke-static {v3}, Lcom/fauth/library/core/AuthService;->access$1400(Lcom/fauth/library/core/AuthService;)I

    move-result v3

    invoke-interface {v0, v1, v2, v3}, Lcom/fauth/library/core/AuthService$AuthHeartbeatCallBack;->onExpire(Ljava/lang/String;Lcom/fauth/library/entity/AuthResult;I)V

    goto/16 :goto_0

    :cond_2
    return-void
.end method
