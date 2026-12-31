.class Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;
.super Ljava/util/TimerTask;
.source "NewBoardToastEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ToastTimer"
.end annotation


# instance fields
.field private ThisTimerIndex:I

.field private mToastEx:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;

.field final synthetic this$0:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;


# direct methods
.method private constructor <init>(Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;)V
    .locals 1

    .line 219
    iput-object p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;->this$0:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    const/4 v0, 0x0

    .line 218
    iput v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;->ThisTimerIndex:I

    .line 220
    invoke-static {p1}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->access$100(Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;)I

    move-result p1

    iput p1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;->ThisTimerIndex:I

    .line 222
    iput-object p2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;->mToastEx:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;

    return-void
.end method

.method synthetic constructor <init>(Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$1;)V
    .locals 0

    .line 216
    invoke-direct {p0, p1, p2}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;-><init>(Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 227
    iget v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;->ThisTimerIndex:I

    iget-object v1, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;->this$0:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;

    invoke-static {v1}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->access$100(Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;)I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 228
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;->this$0:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->TickCount()J

    move-result-wide v0

    iget-object v2, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;->this$0:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;

    iget-wide v2, v2, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->StopShowTime:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    .line 229
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;->mToastEx:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->hide()V

    .line 235
    iget-object v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;->this$0:Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;

    invoke-static {v0}, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;->access$100(Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx;)I

    move-result v0

    iput v0, p0, Lcom/lineagem/pronew/script/ContainerPlugin/NewBoardToastEx$ToastTimer;->ThisTimerIndex:I

    :cond_0
    return-void
.end method
