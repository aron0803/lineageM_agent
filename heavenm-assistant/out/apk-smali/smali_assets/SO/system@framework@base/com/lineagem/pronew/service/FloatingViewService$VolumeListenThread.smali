.class public Lcom/lineagem/pronew/service/FloatingViewService$VolumeListenThread;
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
    name = "VolumeListenThread"
.end annotation


# instance fields
.field BotService:Lcom/lineagem/pronew/service/FloatingViewService;

.field ExecuteLib:Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;

.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 2159
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$VolumeListenThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2157
    new-instance p1, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;

    invoke-direct {p1}, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$VolumeListenThread;->ExecuteLib:Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;

    .line 2160
    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$VolumeListenThread;->BotService:Lcom/lineagem/pronew/service/FloatingViewService;

    .line 2161
    iput-object p2, p1, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->BotService:Lcom/lineagem/pronew/service/FloatingViewService;

    return-void
.end method


# virtual methods
.method public SetBotService(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 2165
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$VolumeListenThread;->BotService:Lcom/lineagem/pronew/service/FloatingViewService;

    return-void
.end method

.method public run()V
    .locals 9

    .line 2169
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$VolumeListenThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "q9b0gODJvffWrfLsguTbgIWq1ZnH"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "F2YKj/rXvOnYrerQgu7hjr+F1YbWqv/j"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "KygjDRcROhxFaQU="

    .line 2177
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    .line 2179
    invoke-static {v2}, Lcom/topjohnwu/superuser/Shell;->su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object v0

    invoke-virtual {v0}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object v0

    invoke-virtual {v0}, Lcom/topjohnwu/superuser/Shell$Result;->getOut()Ljava/util/List;

    move-result-object v0

    .line 2181
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, ""

    if-lez v2, :cond_2

    .line 2182
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v2, v3

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 2183
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$VolumeListenThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v6, "F2YKGxQXNw0WNzgQDA=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "F2YKGxQXNw0WNzgQDFQ="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "YykyHk4dOhgQMFoGHQwAEw=="

    .line 2184
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_1

    .line 2185
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 2186
    array-length v7, v6

    if-le v7, v1, :cond_1

    .line 2187
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, v6, v1

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_1
    const-string v5, "bionAQ4="

    .line 2190
    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_0

    goto :goto_0

    :cond_2
    move-object v2, v3

    .line 2198
    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 2199
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$VolumeListenThread;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "F2YKjujKseDVDRszHh2I6ZfVvZI="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "F2YKDwQAMR4AKgFDRgpOUxI="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 2200
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$VolumeListenThread;->ExecuteLib:Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "KygjDRcROhxFaRZDX0k="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil;->ListenVolumeKeyDown(Ljava/lang/String;)Lcom/lineagem/pronew/script/ContainerPlugin/ListenVolUtil$CommandResultList;

    :cond_3
    return-void
.end method
