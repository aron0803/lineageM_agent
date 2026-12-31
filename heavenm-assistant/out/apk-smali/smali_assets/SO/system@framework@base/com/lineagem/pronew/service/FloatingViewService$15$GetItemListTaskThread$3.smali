.class Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;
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

.field final synthetic val$ItemList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;Ljava/util/List;Ljava/util/List;)V
    .locals 0

    .line 3614
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->val$ItemList:Ljava/util/List;

    iput-object p3, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->val$ItemCheckList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 3621
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->val$ItemList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_5

    const/4 p2, 0x0

    .line 3622
    :goto_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->val$ItemList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_4

    .line 3623
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->val$ItemCheckList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 3624
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-boolean v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->IsEquipNow:Z

    if-nez v0, :cond_2

    .line 3625
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 3626
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iget v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->CalledElementID:I

    const v1, 0x7f080262

    if-ne v0, v1, :cond_0

    .line 3627
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "YA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 3629
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "MA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3633
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->val$ItemList:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 3635
    :cond_2
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->val$ItemList:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    :goto_2
    add-int/lit8 p2, p2, 0x1

    goto/16 :goto_0

    .line 3640
    :cond_4
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p2, p2, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;->this$2:Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 3642
    :cond_5
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
