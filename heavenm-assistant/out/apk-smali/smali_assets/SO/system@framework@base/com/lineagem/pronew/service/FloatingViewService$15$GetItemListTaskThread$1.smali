.class Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$1;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->lambda$run$0(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

.field final synthetic val$ItemCheckList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;Ljava/util/List;)V
    .locals 0

    .line 3553
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$1;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$1;->val$ItemCheckList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 3557
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$1;->val$ItemCheckList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 3558
    :goto_0
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$1;->val$ItemCheckList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 3559
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$1;->val$ItemCheckList:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 3562
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$1;->val$ItemCheckList:Ljava/util/List;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
