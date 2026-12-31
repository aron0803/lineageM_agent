.class Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;
.super Ljava/util/TimerTask;
.source "NewToastInitEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/NewToastInitEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ToastTimer"
.end annotation


# instance fields
.field private ThisTimerIndex:I

.field private mToastEx:Lcom/framework/starlib/view/NewToastInitEx;

.field final synthetic this$0:Lcom/framework/starlib/view/NewToastInitEx;


# direct methods
.method private constructor <init>(Lcom/framework/starlib/view/NewToastInitEx;Lcom/framework/starlib/view/NewToastInitEx;)V
    .locals 1

    .line 217
    iput-object p1, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastInitEx;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    const/4 v0, 0x0

    .line 216
    iput v0, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->ThisTimerIndex:I

    .line 218
    iget p1, p1, Lcom/framework/starlib/view/NewToastInitEx;->TimerNowIndex:I

    iput p1, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->ThisTimerIndex:I

    .line 220
    iput-object p2, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->mToastEx:Lcom/framework/starlib/view/NewToastInitEx;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 225
    iget v0, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->ThisTimerIndex:I

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastInitEx;

    iget v1, v1, Lcom/framework/starlib/view/NewToastInitEx;->TimerNowIndex:I

    if-eq v0, v1, :cond_0

    .line 226
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastInitEx;

    invoke-virtual {v0}, Lcom/framework/starlib/view/NewToastInitEx;->TickCount()J

    move-result-wide v0

    iget-object v2, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastInitEx;

    iget-wide v2, v2, Lcom/framework/starlib/view/NewToastInitEx;->StopShowTime:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    .line 227
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->mToastEx:Lcom/framework/starlib/view/NewToastInitEx;

    invoke-virtual {v0}, Lcom/framework/starlib/view/NewToastInitEx;->hide()V

    .line 228
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastInitEx;

    iget v0, v0, Lcom/framework/starlib/view/NewToastInitEx;->TimerNowIndex:I

    iput v0, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->ThisTimerIndex:I

    goto :goto_0

    .line 231
    :cond_0
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastInitEx;

    invoke-virtual {v0}, Lcom/framework/starlib/view/NewToastInitEx;->TickCount()J

    move-result-wide v0

    iget-object v2, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastInitEx;

    iget-wide v2, v2, Lcom/framework/starlib/view/NewToastInitEx;->StopShowTime:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    .line 232
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->mToastEx:Lcom/framework/starlib/view/NewToastInitEx;

    invoke-virtual {v0}, Lcom/framework/starlib/view/NewToastInitEx;->hide()V

    .line 233
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastInitEx;

    iget v0, v0, Lcom/framework/starlib/view/NewToastInitEx;->TimerNowIndex:I

    iput v0, p0, Lcom/framework/starlib/view/NewToastInitEx$ToastTimer;->ThisTimerIndex:I

    :cond_1
    :goto_0
    return-void
.end method
