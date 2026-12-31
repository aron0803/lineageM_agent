.class Lcom/framework/starlib/view/ToastEx$ToastTimer;
.super Ljava/util/TimerTask;
.source "ToastEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/ToastEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ToastTimer"
.end annotation


# instance fields
.field private mToastEx:Lcom/framework/starlib/view/ToastEx;

.field final synthetic this$0:Lcom/framework/starlib/view/ToastEx;


# direct methods
.method private constructor <init>(Lcom/framework/starlib/view/ToastEx;Lcom/framework/starlib/view/ToastEx;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/framework/starlib/view/ToastEx$ToastTimer;->this$0:Lcom/framework/starlib/view/ToastEx;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    .line 115
    iput-object p2, p0, Lcom/framework/starlib/view/ToastEx$ToastTimer;->mToastEx:Lcom/framework/starlib/view/ToastEx;

    return-void
.end method

.method synthetic constructor <init>(Lcom/framework/starlib/view/ToastEx;Lcom/framework/starlib/view/ToastEx;Lcom/framework/starlib/view/ToastEx$1;)V
    .locals 0

    .line 111
    invoke-direct {p0, p1, p2}, Lcom/framework/starlib/view/ToastEx$ToastTimer;-><init>(Lcom/framework/starlib/view/ToastEx;Lcom/framework/starlib/view/ToastEx;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/framework/starlib/view/ToastEx$ToastTimer;->mToastEx:Lcom/framework/starlib/view/ToastEx;

    invoke-virtual {v0}, Lcom/framework/starlib/view/ToastEx;->hide()V

    return-void
.end method
