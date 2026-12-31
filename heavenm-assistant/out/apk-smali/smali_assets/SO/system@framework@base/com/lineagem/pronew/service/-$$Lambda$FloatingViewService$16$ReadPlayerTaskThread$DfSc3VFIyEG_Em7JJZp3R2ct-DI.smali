.class public final synthetic Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$16$ReadPlayerTaskThread$DfSc3VFIyEG_Em7JJZp3R2ct-DI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;

.field public final synthetic f$1:Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$16$ReadPlayerTaskThread$DfSc3VFIyEG_Em7JJZp3R2ct-DI;->f$0:Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;

    iput-object p2, p0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$16$ReadPlayerTaskThread$DfSc3VFIyEG_Em7JJZp3R2ct-DI;->f$1:Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$16$ReadPlayerTaskThread$DfSc3VFIyEG_Em7JJZp3R2ct-DI;->f$0:Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;

    iget-object v1, p0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$16$ReadPlayerTaskThread$DfSc3VFIyEG_Em7JJZp3R2ct-DI;->f$1:Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService$16$ReadPlayerTaskThread;->lambda$run$0$FloatingViewService$16$ReadPlayerTaskThread(Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;)V

    return-void
.end method
