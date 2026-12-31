.class Lcom/lineagem/pronew/service/FloatingViewService$53;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 8305
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public AddItemNameToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 4

    .line 8419
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService$53;->Right(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "YA=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, ""

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 8422
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 8420
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 8424
    :goto_1
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

.method public AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 2

    .line 8413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 8414
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

.method public ClearTextBox(Landroid/widget/EditText;)V
    .locals 1

    const-string v0, ""

    .line 8409
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public Right(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 8429
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 8431
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 10

    .line 8310
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f080492

    const v1, 0x7f0803d2

    const v2, 0x7f080365

    const v3, 0x7f0802ea

    const v4, 0x7f080291

    const v5, 0x7f08028b

    const v6, 0x7f08026e

    const v7, 0x7f080222

    const v8, 0x7f08021d

    const-string v9, "MA=="

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_0

    .line 8355
    :sswitch_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v0, 0x7f0805a8

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8365
    :sswitch_1
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$53;->ClearTextBox(Landroid/widget/EditText;)V

    goto/16 :goto_0

    .line 8319
    :sswitch_2
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8361
    :sswitch_3
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v0, 0x7f0803e3

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8368
    :sswitch_4
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$53;->ClearTextBox(Landroid/widget/EditText;)V

    goto/16 :goto_0

    .line 8322
    :sswitch_5
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8358
    :sswitch_6
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v0, 0x7f0803ad

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8387
    :sswitch_7
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v0, 0x7f080375

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8378
    :sswitch_8
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$53;->ClearTextBox(Landroid/widget/EditText;)V

    goto/16 :goto_0

    .line 8335
    :sswitch_9
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8381
    :sswitch_a
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$53;->ClearTextBox(Landroid/widget/EditText;)V

    goto/16 :goto_0

    .line 8338
    :sswitch_b
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8344
    :sswitch_c
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v0, 0x7f0802e1

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8390
    :sswitch_d
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v0, 0x7f0802ba

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8403
    :sswitch_e
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$53;->ClearTextBox(Landroid/widget/EditText;)V

    goto/16 :goto_0

    .line 8397
    :sswitch_f
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8400
    :sswitch_10
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$53;->ClearTextBox(Landroid/widget/EditText;)V

    goto/16 :goto_0

    .line 8394
    :sswitch_11
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8371
    :sswitch_12
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    invoke-virtual {p1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$53;->ClearTextBox(Landroid/widget/EditText;)V

    goto/16 :goto_0

    .line 8329
    :sswitch_13
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    invoke-virtual {p1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8351
    :sswitch_14
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v0, 0x7f080239

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 8347
    :sswitch_15
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v0, 0x7f08023b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto :goto_0

    .line 8313
    :sswitch_16
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v0, 0x7f08022b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto :goto_0

    .line 8316
    :sswitch_17
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v0, 0x7f080228

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto :goto_0

    .line 8374
    :sswitch_18
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$53;->ClearTextBox(Landroid/widget/EditText;)V

    goto :goto_0

    .line 8332
    :sswitch_19
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    goto :goto_0

    .line 8384
    :sswitch_1a
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    invoke-virtual {p1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p0, p1}, Lcom/lineagem/pronew/service/FloatingViewService$53;->ClearTextBox(Landroid/widget/EditText;)V

    goto :goto_0

    .line 8341
    :sswitch_1b
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$53;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    invoke-virtual {p1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/lineagem/pronew/service/FloatingViewService$53;->AddStrToTextBox(Landroid/widget/EditText;Ljava/lang/String;)V

    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f08021c -> :sswitch_1b
        0x7f08021e -> :sswitch_1a
        0x7f080221 -> :sswitch_19
        0x7f080223 -> :sswitch_18
        0x7f080227 -> :sswitch_17
        0x7f08022a -> :sswitch_16
        0x7f080234 -> :sswitch_15
        0x7f080236 -> :sswitch_14
        0x7f08026d -> :sswitch_13
        0x7f08026f -> :sswitch_12
        0x7f08028a -> :sswitch_11
        0x7f08028c -> :sswitch_10
        0x7f080290 -> :sswitch_f
        0x7f080292 -> :sswitch_e
        0x7f0802b9 -> :sswitch_d
        0x7f0802e3 -> :sswitch_c
        0x7f0802e9 -> :sswitch_b
        0x7f0802eb -> :sswitch_a
        0x7f080364 -> :sswitch_9
        0x7f080366 -> :sswitch_8
        0x7f080374 -> :sswitch_7
        0x7f0803ae -> :sswitch_6
        0x7f0803d3 -> :sswitch_5
        0x7f0803d4 -> :sswitch_4
        0x7f0803e4 -> :sswitch_3
        0x7f080493 -> :sswitch_2
        0x7f080494 -> :sswitch_1
        0x7f0805a7 -> :sswitch_0
    .end sparse-switch
.end method
