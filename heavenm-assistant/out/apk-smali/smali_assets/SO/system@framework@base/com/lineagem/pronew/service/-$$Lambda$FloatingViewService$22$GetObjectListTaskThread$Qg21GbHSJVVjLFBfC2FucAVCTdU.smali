.class public final synthetic Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$22$GetObjectListTaskThread$Qg21GbHSJVVjLFBfC2FucAVCTdU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$22$GetObjectListTaskThread$Qg21GbHSJVVjLFBfC2FucAVCTdU;->f$0:Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;

    iput-object p2, p0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$22$GetObjectListTaskThread$Qg21GbHSJVVjLFBfC2FucAVCTdU;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$22$GetObjectListTaskThread$Qg21GbHSJVVjLFBfC2FucAVCTdU;->f$0:Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;

    iget-object v1, p0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$22$GetObjectListTaskThread$Qg21GbHSJVVjLFBfC2FucAVCTdU;->f$1:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->lambda$run$0$FloatingViewService$22$GetObjectListTaskThread(Ljava/util/List;)V

    return-void
.end method
