.class Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;
.super Ljava/util/TimerTask;
.source "NewToastEx_old.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/NewToastEx_old;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ToastTimer"
.end annotation


# instance fields
.field private ThisTimerIndex:I

.field private mToastEx:Lcom/framework/starlib/view/NewToastEx_old;

.field final synthetic this$0:Lcom/framework/starlib/view/NewToastEx_old;


# direct methods
.method private constructor <init>(Lcom/framework/starlib/view/NewToastEx_old;Lcom/framework/starlib/view/NewToastEx_old;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastEx_old;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    const/4 p1, 0x0

    .line 212
    iput p1, p0, Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;->ThisTimerIndex:I

    .line 216
    iput-object p2, p0, Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;->mToastEx:Lcom/framework/starlib/view/NewToastEx_old;

    return-void
.end method

.method synthetic constructor <init>(Lcom/framework/starlib/view/NewToastEx_old;Lcom/framework/starlib/view/NewToastEx_old;Lcom/framework/starlib/view/NewToastEx_old$1;)V
    .locals 0

    .line 210
    invoke-direct {p0, p1, p2}, Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;-><init>(Lcom/framework/starlib/view/NewToastEx_old;Lcom/framework/starlib/view/NewToastEx_old;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 221
    iget v0, p0, Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;->ThisTimerIndex:I

    iget-object v1, p0, Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastEx_old;

    iget v1, v1, Lcom/framework/starlib/view/NewToastEx_old;->TimerNowIndex:I

    if-eq v0, v1, :cond_0

    .line 222
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastEx_old;

    invoke-virtual {v0}, Lcom/framework/starlib/view/NewToastEx_old;->TickCount()J

    move-result-wide v0

    iget-object v2, p0, Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastEx_old;

    iget-wide v2, v2, Lcom/framework/starlib/view/NewToastEx_old;->StopShowTime:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    .line 223
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;->mToastEx:Lcom/framework/starlib/view/NewToastEx_old;

    invoke-virtual {v0}, Lcom/framework/starlib/view/NewToastEx_old;->hide()V

    .line 229
    iget-object v0, p0, Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;->this$0:Lcom/framework/starlib/view/NewToastEx_old;

    iget v0, v0, Lcom/framework/starlib/view/NewToastEx_old;->TimerNowIndex:I

    iput v0, p0, Lcom/framework/starlib/view/NewToastEx_old$ToastTimer;->ThisTimerIndex:I

    :cond_0
    return-void
.end method
