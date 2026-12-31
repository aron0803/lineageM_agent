.class Lcom/framework/starlib/view/NewToastEx$ToastTimer;
.super Ljava/util/TimerTask;
.source "NewToastEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/NewToastEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ToastTimer"
.end annotation


# instance fields
.field private ThisTimerIndex:I

.field private mToastEx:Lcom/framework/starlib/view/NewToastEx;

.field final synthetic this$0:Lcom/framework/starlib/view/NewToastEx;


# direct methods
.method private constructor <init>(Lcom/framework/starlib/view/NewToastEx;Lcom/framework/starlib/view/NewToastEx;)V
    .locals 0

    .line 342
    iput-object p1, p0, Lcom/framework/starlib/view/NewToastEx$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastEx;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    const/4 p1, 0x0

    .line 340
    iput p1, p0, Lcom/framework/starlib/view/NewToastEx$ToastTimer;->ThisTimerIndex:I

    .line 346
    iput-object p2, p0, Lcom/framework/starlib/view/NewToastEx$ToastTimer;->mToastEx:Lcom/framework/starlib/view/NewToastEx;

    return-void
.end method

.method synthetic constructor <init>(Lcom/framework/starlib/view/NewToastEx;Lcom/framework/starlib/view/NewToastEx;Lcom/framework/starlib/view/NewToastEx$1;)V
    .locals 0

    .line 338
    invoke-direct {p0, p1, p2}, Lcom/framework/starlib/view/NewToastEx$ToastTimer;-><init>(Lcom/framework/starlib/view/NewToastEx;Lcom/framework/starlib/view/NewToastEx;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 351
    iget v0, p0, Lcom/framework/starlib/view/NewToastEx$ToastTimer;->ThisTimerIndex:I

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastEx;

    iget v1, v1, Lcom/framework/starlib/view/NewToastEx;->TimerNowIndex:I

    if-eq v0, v1, :cond_0

    .line 352
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastEx;

    invoke-virtual {v0}, Lcom/framework/starlib/view/NewToastEx;->TickCount()J

    move-result-wide v0

    iget-object v2, p0, Lcom/framework/starlib/view/NewToastEx$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastEx;

    iget-wide v2, v2, Lcom/framework/starlib/view/NewToastEx;->StopShowTime:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    .line 353
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx$ToastTimer;->mToastEx:Lcom/framework/starlib/view/NewToastEx;

    invoke-virtual {v0}, Lcom/framework/starlib/view/NewToastEx;->hide()V

    .line 359
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastEx;

    iget v0, v0, Lcom/framework/starlib/view/NewToastEx;->TimerNowIndex:I

    iput v0, p0, Lcom/framework/starlib/view/NewToastEx$ToastTimer;->ThisTimerIndex:I

    :cond_0
    return-void
.end method
