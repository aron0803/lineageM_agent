.class Lcom/lineagem/pronew/service/FloatingViewService$43;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService;->ShowMessageAfterms(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;

.field final synthetic val$Message:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;Ljava/lang/String;)V
    .locals 0

    .line 6575
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$43;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$43;->val$Message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 6578
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$43;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$43;->val$Message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->NewShowToast(Ljava/lang/String;)V

    return-void
.end method
