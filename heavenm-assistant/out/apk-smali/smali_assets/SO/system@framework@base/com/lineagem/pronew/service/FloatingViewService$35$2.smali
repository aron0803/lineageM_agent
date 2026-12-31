.class Lcom/lineagem/pronew/service/FloatingViewService$35$2;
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

.field final synthetic val$ItemList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$35;Ljava/util/List;Ljava/util/List;)V
    .locals 0

    .line 6304
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$35$2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$35;

    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$35$2;->val$ItemList:Ljava/util/List;

    iput-object p3, p0, Lcom/lineagem/pronew/service/FloatingViewService$35$2;->val$ItemCheckList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 6311
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$35$2;->val$ItemList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_2

    const/4 p2, 0x0

    .line 6312
    :goto_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35$2;->val$ItemList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_1

    .line 6313
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35$2;->val$ItemCheckList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 6314
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35$2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$35;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$35$2;->val$ItemList:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 6318
    :cond_1
    :goto_1
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$35$2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$35;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$35$2;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$35;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$35;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 6320
    :cond_2
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
