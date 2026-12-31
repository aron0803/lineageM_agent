.class Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread$1;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;->lambda$run$0(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;

.field final synthetic val$ItemCheckList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;Ljava/util/List;)V
    .locals 0

    .line 5383
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread$1;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread;

    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread$1;->val$ItemCheckList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .locals 0

    .line 5387
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$22$GetObjectListTaskThread$1;->val$ItemCheckList:Ljava/util/List;

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
