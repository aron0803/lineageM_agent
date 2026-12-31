.class Lcom/lineagem/pronew/service/FloatingViewService$35$1;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService$35;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$35;

.field final synthetic val$ItemCheckList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$35;Ljava/util/List;)V
    .locals 0

    .line 6287
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$35$1;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$35;

    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$35$1;->val$ItemCheckList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 6291
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$35$1;->val$ItemCheckList:Ljava/util/List;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
