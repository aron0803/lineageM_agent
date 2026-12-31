.class Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$15;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GetItemListTaskThread"
.end annotation


# instance fields
.field CalledElementID:I

.field GamePID:I

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$15;I)V
    .locals 0

    .line 3377
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3378
    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->CalledElementID:I

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$FloatingViewService$15$GetItemListTaskThread(Ljava/util/List;)V
    .locals 8

    .line 3430
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->CalledElementID:I

    sparse-switch v0, :sswitch_data_0

    const/4 v0, 0x0

    goto/16 :goto_0

    .line 3468
    :sswitch_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f08058e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3471
    :sswitch_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f08058c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3465
    :sswitch_2
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Defense:Landroid/view/View;

    const v1, 0x7f08058a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3489
    :sswitch_3
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f08037a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3457
    :sswitch_4
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08041f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3454
    :sswitch_5
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08041d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3461
    :sswitch_6
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f08036a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3441
    :sswitch_7
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f080365

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3438
    :sswitch_8
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f0802ea

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3432
    :sswitch_9
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f0802b0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3450
    :sswitch_a
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f080291

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3447
    :sswitch_b
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_other:Landroid/view/View;

    const v1, 0x7f08028b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3435
    :sswitch_c
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v1, 0x7f080280

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3495
    :sswitch_d
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f080260

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto/16 :goto_0

    .line 3492
    :sswitch_e
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v1, 0x7f08036c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3444
    :sswitch_f
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page3:Landroid/view/View;

    const v1, 0x7f08021d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3477
    :sswitch_10
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f0801a5

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3480
    :sswitch_11
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f0801a3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3474
    :sswitch_12
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f0801a1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3486
    :sswitch_13
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080172

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3483
    :sswitch_14
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080170

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    .line 3498
    :sswitch_15
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f08011f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    :goto_0
    const/4 v1, 0x1

    if-eqz v0, :cond_6

    if-eqz p1, :cond_6

    .line 3503
    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object v0, v2, Lcom/lineagem/pronew/service/FloatingViewService;->NowChooseingEditText:Landroid/widget/EditText;

    .line 3504
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_7

    .line 3506
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3507
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 3509
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_4

    .line 3513
    iget v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->CalledElementID:I

    const v6, 0x7f080120

    if-ne v5, v6, :cond_0

    .line 3514
    iget-object v5, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-object v6, v6, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    const-string v7, "pO7LjeTx"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v1, v6, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->InStr(ILjava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_0

    const/4 v5, 0x0

    goto :goto_2

    :cond_0
    const/4 v5, 0x1

    .line 3522
    :goto_2
    iget v6, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->CalledElementID:I

    const v7, 0x7f08028d

    if-eq v6, v7, :cond_1

    const v7, 0x7f080293

    if-ne v6, v7, :cond_2

    .line 3523
    :cond_1
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget v6, v6, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->equipinedx:I

    if-nez v6, :cond_2

    const/4 v5, 0x0

    :cond_2
    if-ne v5, v1, :cond_3

    .line 3530
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-object v5, v5, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3531
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 3534
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 3536
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    invoke-direct {p1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3540
    iget v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->CalledElementID:I

    sparse-switch v3, :sswitch_data_1

    .line 3573
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Z

    new-instance v5, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$2;

    invoke-direct {v5, p0, v2}, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$2;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;Ljava/util/List;)V

    invoke-virtual {p1, v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_3

    .line 3553
    :sswitch_16
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/CharSequence;

    const/4 v4, -0x1

    new-instance v5, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$1;

    invoke-direct {v5, p0, v2}, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$1;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;Ljava/util/List;)V

    invoke-virtual {p1, v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3584
    :goto_3
    iget v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->CalledElementID:I

    const-string v4, "pczvjvLzvMv4off6"

    sparse-switch v3, :sswitch_data_2

    const-string v1, "pczvjvLzven2ofDU"

    .line 3609
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_4

    .line 3606
    :sswitch_17
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_4

    .line 3600
    :sswitch_18
    iget-object v3, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-boolean v1, v3, Lcom/lineagem/pronew/service/FloatingViewService;->IsEquipNow:Z

    .line 3601
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    :goto_4
    const-string v1, "q+/tjc/u"

    .line 3614
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;

    invoke-direct {v3, p0, v0, v2}, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread$3;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {p1, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3646
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 3647
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_5

    .line 3648
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7f6

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    goto :goto_5

    .line 3650
    :cond_5
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7d3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    .line 3652
    :goto_5
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    goto :goto_6

    :cond_6
    if-nez p1, :cond_7

    .line 3656
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->ThisFloatingView:Landroid/content/Context;

    const-string v0, "pczdjunGsvTPrePojvzx"

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_7
    :goto_6
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f080120 -> :sswitch_15
        0x7f080171 -> :sswitch_14
        0x7f080173 -> :sswitch_13
        0x7f0801a2 -> :sswitch_12
        0x7f0801a4 -> :sswitch_11
        0x7f0801a6 -> :sswitch_10
        0x7f08021f -> :sswitch_f
        0x7f080263 -> :sswitch_e
        0x7f080264 -> :sswitch_d
        0x7f080281 -> :sswitch_c
        0x7f08028d -> :sswitch_b
        0x7f080293 -> :sswitch_a
        0x7f0802b1 -> :sswitch_9
        0x7f0802ec -> :sswitch_8
        0x7f080367 -> :sswitch_7
        0x7f08036b -> :sswitch_6
        0x7f08041e -> :sswitch_5
        0x7f080420 -> :sswitch_4
        0x7f080553 -> :sswitch_3
        0x7f08058b -> :sswitch_2
        0x7f08058d -> :sswitch_1
        0x7f08058f -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x7f080171 -> :sswitch_16
        0x7f080173 -> :sswitch_16
        0x7f0801a2 -> :sswitch_16
        0x7f0801a4 -> :sswitch_16
        0x7f0801a6 -> :sswitch_16
        0x7f08041e -> :sswitch_16
        0x7f080420 -> :sswitch_16
        0x7f08058b -> :sswitch_16
        0x7f08058d -> :sswitch_16
        0x7f08058f -> :sswitch_16
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0x7f080171 -> :sswitch_18
        0x7f080173 -> :sswitch_18
        0x7f0801a2 -> :sswitch_18
        0x7f0801a4 -> :sswitch_18
        0x7f0801a6 -> :sswitch_18
        0x7f080263 -> :sswitch_18
        0x7f08028d -> :sswitch_17
        0x7f080293 -> :sswitch_17
        0x7f08041e -> :sswitch_18
        0x7f080420 -> :sswitch_18
        0x7f080553 -> :sswitch_17
        0x7f08058b -> :sswitch_18
        0x7f08058d -> :sswitch_18
        0x7f08058f -> :sswitch_18
    .end sparse-switch
.end method

.method public run()V
    .locals 3

    .line 3383
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->GamePID:I

    .line 3387
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    const-string v1, "fWFvRFRYYERQ"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetEncryptKey(Ljava/lang/String;)V

    .line 3388
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->GamePID:I

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetPort(I)V

    .line 3390
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->CalledElementID:I

    sparse-switch v0, :sswitch_data_0

    .line 3420
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadBagFromUI()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 3417
    :sswitch_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$15;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$15;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadBagFromUI()Ljava/util/List;

    move-result-object v0

    .line 3425
    :goto_0
    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;->GamePID:I

    if-eqz v1, :cond_0

    .line 3427
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 3428
    new-instance v2, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$15$GetItemListTaskThread$Of41EvY4eiCpTnlh4YmMbOpuHHA;

    invoke-direct {v2, p0, v0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$15$GetItemListTaskThread$Of41EvY4eiCpTnlh4YmMbOpuHHA;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$15$GetItemListTaskThread;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f080120 -> :sswitch_0
        0x7f080171 -> :sswitch_0
        0x7f080173 -> :sswitch_0
        0x7f0801a2 -> :sswitch_0
        0x7f0801a4 -> :sswitch_0
        0x7f0801a6 -> :sswitch_0
        0x7f08021f -> :sswitch_0
        0x7f080263 -> :sswitch_0
        0x7f080264 -> :sswitch_0
        0x7f080281 -> :sswitch_0
        0x7f0802b1 -> :sswitch_0
        0x7f0802ec -> :sswitch_0
        0x7f080367 -> :sswitch_0
        0x7f08036b -> :sswitch_0
        0x7f08041e -> :sswitch_0
        0x7f080420 -> :sswitch_0
        0x7f080553 -> :sswitch_0
        0x7f08058b -> :sswitch_0
        0x7f08058d -> :sswitch_0
        0x7f08058f -> :sswitch_0
    .end sparse-switch
.end method
