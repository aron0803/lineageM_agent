.class Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$19;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "OpenMagicAdventureSettingTaskThread"
.end annotation


# instance fields
.field CalledElementID:I

.field GamePID:I

.field TmpBagList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation
.end field

.field TmpBagList2:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$ItemClass;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$19;I)V
    .locals 0

    .line 4338
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 4335
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->TmpBagList:Ljava/util/List;

    .line 4336
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->TmpBagList2:Ljava/util/List;

    .line 4339
    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->CalledElementID:I

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$FloatingViewService$19$OpenMagicAdventureSettingTaskThread()V
    .locals 17

    move-object/from16 v0, p0

    .line 4362
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "F2YKBw8kOxsRAQ0GCBwaAg=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4363
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "ICwuBxQACwELIhkCHwwc"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/LayoutInflater;

    .line 4364
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v3, 0x7f0a004c

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iput-object v1, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    .line 4367
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v2, 0x7f0801d8

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    .line 4369
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v2, 0x7f080008

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    .line 4370
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v3, 0x7f080009

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    .line 4372
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 4374
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 4378
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v6, 0x7f08035b

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    .line 4379
    iget v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->CalledElementID:I

    const-string v6, "ACQkHCIbOB0IKkE="

    const-string v8, "ACQkHCIbOB0IKkY="

    const-string v9, "ACQkHCIbOB0IKkc="

    const-string v10, "ACQkHCIbOB0IKkQ="

    const v11, 0x7f08059f

    if-eq v5, v11, :cond_0

    goto :goto_0

    .line 4381
    :cond_0
    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v12, "peDDjtLhscDmod3g"

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v5, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4382
    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v12, "qcDXjf7r"

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v5, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4383
    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v12, "BB18WlFE"

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v5, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4384
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v12, "qdbJjd/dHDhKdUCG4++H96o="

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v5, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4385
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4390
    :goto_0
    iget v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->CalledElementID:I

    if-eq v3, v11, :cond_1

    goto :goto_1

    .line 4393
    :cond_1
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v12, 0x7f080051

    invoke-virtual {v5, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    iput-object v5, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    .line 4399
    :goto_1
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    invoke-virtual {v5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ReFormMagicAdventureList(Ljava/lang/String;)V

    const/4 v3, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x1

    .line 4402
    :try_start_0
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v15, v5, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v5, Landroid/widget/SimpleAdapter;

    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v4}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const v16, 0x7f0a0030

    const/4 v11, 0x4

    new-array v12, v11, [Ljava/lang/String;

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v12, v13

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v12, v14

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v12, v3

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x3

    aput-object v6, v12, v8

    new-array v10, v11, [I

    const v6, 0x7f080048

    aput v6, v10, v13

    const v6, 0x7f080049

    aput v6, v10, v14

    const v6, 0x7f08004a

    aput v6, v10, v3

    const v6, 0x7f08004b

    const/4 v8, 0x3

    aput v6, v10, v8

    move-object v11, v5

    move-object v5, v11

    move-object v6, v4

    move/from16 v8, v16

    move-object v9, v12

    invoke-direct/range {v5 .. v10}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    iput-object v11, v15, Lcom/lineagem/pronew/service/FloatingViewService;->adapter_title:Landroid/widget/ListAdapter;

    .line 4405
    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->adapter_title:Landroid/widget/ListAdapter;

    invoke-virtual {v2, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    nop

    .line 4410
    :goto_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 4411
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 4412
    iget v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->CalledElementID:I

    const v6, 0x7f08059f

    if-eq v5, v6, :cond_2

    goto/16 :goto_6

    .line 4416
    :cond_2
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->BuffCardData:Ljava/util/List;

    if-eqz v5, :cond_7

    .line 4417
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->BuffCardData:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_7

    const/4 v5, 0x0

    .line 4419
    :goto_3
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->BuffCardData:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_6

    const/4 v6, 0x0

    const/4 v7, 0x1

    .line 4421
    :goto_4
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_4

    .line 4422
    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    iget-object v8, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService;->BuffCardData:Ljava/util/List;

    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;

    iget-object v8, v8, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->Name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4425
    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService;->BuffCardData:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;

    iget v7, v7, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->GradeID:I

    const/4 v8, 0x3

    if-lt v7, v8, :cond_3

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService;->BuffCardData:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;

    iget v7, v7, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->SpellClassID:I

    if-nez v7, :cond_3

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService;->BuffCardData:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;

    iget v7, v7, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->BuffCardDeckID:I

    if-ne v7, v3, :cond_3

    const/4 v7, 0x1

    goto :goto_5

    :cond_3
    const/4 v7, 0x0

    :goto_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_4
    const/4 v8, 0x3

    if-ne v7, v14, :cond_5

    .line 4432
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->BuffCardData:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;

    iget-object v6, v6, Lcom/lineagem/pronew/script/DThreadClass$sBuffCardClass;->Name:Ljava/lang/String;

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4433
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 4436
    :cond_6
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, [Ljava/lang/String;

    goto :goto_7

    :cond_7
    :goto_6
    const/4 v4, 0x0

    .line 4445
    :goto_7
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v3, 0x7f08059d

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    .line 4446
    iget v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->CalledElementID:I

    const v5, 0x7f08059f

    if-eq v3, v5, :cond_8

    goto :goto_8

    .line 4450
    :cond_8
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v5, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v6}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService;->adv_mylist:Ljava/util/ArrayList;

    invoke-direct {v5, v6, v7}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v5, v3, Lcom/lineagem/pronew/service/FloatingViewService;->adv_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    .line 4455
    :goto_8
    iget v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->CalledElementID:I

    const v5, 0x7f08059f

    if-eq v3, v5, :cond_9

    goto :goto_9

    :cond_9
    const-string v3, "F2YK"

    if-nez v4, :cond_a

    .line 4459
    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "F2YKCRMGNRE2NBwNBQwcRw8QXEQgIQ=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, ""

    .line 4460
    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    :cond_a
    if-eqz v4, :cond_b

    .line 4463
    new-instance v5, Landroid/widget/ArrayAdapter;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v6}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const v7, 0x7f0a0055

    invoke-direct {v5, v6, v7, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 4464
    invoke-virtual {v5, v7}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 4465
    invoke-virtual {v2, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 4466
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "F2YKGxEdOgYANlsQDh0vA1NARlQ+"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4472
    :cond_b
    :goto_9
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->adv_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    iput-object v3, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->thisJson:Landroid/widget/EditText;

    .line 4473
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->adv_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    iput-object v3, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->ListViewPage:Landroid/view/View;

    .line 4474
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->adv_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->adv_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iput-object v3, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    .line 4475
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->adv_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 4476
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->adv_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    invoke-virtual {v1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 4478
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    .line 4483
    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v2}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const/16 v3, 0x1f4

    .line 4485
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v3, 0x2d0

    .line 4486
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v3, -0x3

    .line 4487
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 4488
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-lt v3, v4, :cond_c

    const/16 v3, 0x7f6

    .line 4489
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_a

    :cond_c
    const/16 v3, 0x7d2

    .line 4491
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->type:I

    :goto_a
    const/16 v3, 0x11

    .line 4493
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 4494
    iput v14, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 4495
    iput v14, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 4498
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    invoke-interface {v1, v3, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4501
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v3, 0x7f080282

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 4502
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->AddListViewHandler_Adv:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4526
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v3, 0x7f080271

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 4527
    new-instance v3, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread$1;

    invoke-direct {v3, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread$1;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;Landroid/view/WindowManager;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public run()V
    .locals 4

    .line 4344
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->ResetPackageName()V

    .line 4345
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->GamePID:I

    .line 4346
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    const-string v1, "fWFvRFRYYERQ"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetEncryptKey(Ljava/lang/String;)V

    .line 4350
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "F2YKLwAZMTgsAA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "F2YKLwAZMTgsAEQ="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4352
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->GamePID:I

    invoke-virtual {v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetPort(I)V

    .line 4353
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4354
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->GamePID:I

    if-eqz v0, :cond_0

    .line 4355
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$19;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$19;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "F2YKJxEROiUEIxwAKg0YAlxER0MpHjIcFR06DzElBgg/ARwCU1Q="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4359
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 4361
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$19$OpenMagicAdventureSettingTaskThread$w4XkQNumVlC1Z_4ngX838QKyXWY;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$19$OpenMagicAdventureSettingTaskThread$w4XkQNumVlC1Z_4ngX838QKyXWY;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$19$OpenMagicAdventureSettingTaskThread;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
