.class Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$17;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "OpenEnhanceItemSettingTaskThread"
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

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$17;I)V
    .locals 0

    .line 3772
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 3769
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->TmpBagList:Ljava/util/List;

    .line 3770
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->TmpBagList2:Ljava/util/List;

    .line 3773
    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->CalledElementID:I

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$FloatingViewService$17$OpenEnhanceItemSettingTaskThread()V
    .locals 16

    move-object/from16 v0, p0

    .line 3804
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "F2YKBw8kOxsRAQ0GCBwaAg=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 3805
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "ICwuBxQACwELIhkCHwwc"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/LayoutInflater;

    .line 3806
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v3, 0x7f0a004a

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iput-object v1, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Enhanceitem:Landroid/view/View;

    .line 3810
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Enhanceitem:Landroid/view/View;

    const v2, 0x7f08001a

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    .line 3811
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Enhanceitem:Landroid/view/View;

    const v3, 0x7f08001b

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    .line 3813
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 3815
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 3819
    iget v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->CalledElementID:I

    const-string v6, "ACQkHCIbOB0IKkY="

    const-string v8, "ACQkHCIbOB0IKkc="

    const-string v9, "ACQkHCIbOB0IKkQ="

    const v11, 0x7f080460

    if-eq v5, v11, :cond_0

    goto :goto_0

    .line 3822
    :cond_0
    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v10, "pczEjeTDsfjo"

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v5, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3823
    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v10, "qfHgje3is8Xso8H5"

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v5, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3824
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v10, "qePejc/usejZ"

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v5, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3825
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3830
    :goto_0
    iget v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->CalledElementID:I

    if-eq v3, v11, :cond_1

    goto :goto_1

    .line 3833
    :cond_1
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v10, 0x7f080019

    invoke-virtual {v5, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    iput-object v5, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    .line 3841
    :goto_1
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    invoke-virtual {v5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ReFormEnhanceItemList(Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v12, 0x1

    .line 3844
    :try_start_0
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v13, v5, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v14, Landroid/widget/SimpleAdapter;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v5}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v10

    const v15, 0x7f0a0024

    const/4 v5, 0x3

    new-array v4, v5, [Ljava/lang/String;

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v4, v3

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v4, v12

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x2

    aput-object v6, v4, v8

    new-array v9, v5, [I

    const v5, 0x7f080048

    aput v5, v9, v3

    const v5, 0x7f080049

    aput v5, v9, v12

    const v5, 0x7f08004a

    aput v5, v9, v8

    move-object v5, v14

    move-object v6, v10

    move v8, v15

    move-object v10, v9

    move-object v9, v4

    invoke-direct/range {v5 .. v10}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    iput-object v14, v13, Lcom/lineagem/pronew/service/FloatingViewService;->adapter_title:Landroid/widget/ListAdapter;

    .line 3847
    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->adapter_title:Landroid/widget/ListAdapter;

    invoke-virtual {v2, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    nop

    .line 3852
    :goto_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 3853
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 3856
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Enhanceitem:Landroid/view/View;

    const v6, 0x7f080349

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Spinner;

    .line 3857
    iget v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->CalledElementID:I

    if-eq v6, v11, :cond_2

    goto :goto_3

    .line 3862
    :cond_2
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v7, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iget-object v8, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v8}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v9, v9, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_mylist:Ljava/util/ArrayList;

    invoke-direct {v7, v8, v9}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v7, v6, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    .line 3867
    :goto_3
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->TmpBagList:Ljava/util/List;

    const-string v7, "pczdjunGsvTPrePojvzxS9qbudTJxbD8yZzR24PY2Yrq4obGvtmkuqnYyIzZ9LLExK306Y3h3A=="

    const-string v8, "qv/Fjv39ven2ofDUjuH5j5OY"

    if-eqz v6, :cond_9

    .line 3868
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_7

    const/4 v6, 0x0

    .line 3870
    :goto_4
    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->TmpBagList:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_6

    const/4 v7, 0x0

    const/4 v8, 0x1

    .line 3872
    :goto_5
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    if-ge v7, v9, :cond_4

    .line 3873
    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    iget-object v10, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->TmpBagList:Ljava/util/List;

    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-object v10, v10, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 3876
    iget-object v9, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->TmpBagList:Ljava/util/List;

    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-wide v9, v9, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->num:J

    const-wide/16 v13, 0x0

    cmp-long v11, v9, v13

    if-nez v11, :cond_3

    const/4 v8, 0x0

    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_4
    if-ne v8, v12, :cond_5

    .line 3888
    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->TmpBagList:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-object v7, v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3889
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 3892
    :cond_6
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, [Ljava/lang/String;

    goto :goto_7

    .line 3894
    :cond_7
    iget v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->GamePID:I

    if-nez v2, :cond_8

    .line 3895
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v12}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    goto :goto_6

    .line 3897
    :cond_8
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v12}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    goto :goto_6

    .line 3902
    :cond_9
    iget v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->GamePID:I

    if-nez v2, :cond_a

    .line 3903
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v12}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    goto :goto_6

    .line 3905
    :cond_a
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v12}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    :goto_6
    const/4 v4, 0x0

    :goto_7
    const-string v2, "F2YK"

    if-nez v4, :cond_b

    .line 3910
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "F2YKCRMGNRE2NBwNBQwcRw8QXEQgIQ=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, ""

    .line 3911
    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v4

    :cond_b
    if-eqz v4, :cond_c

    .line 3914
    new-instance v3, Landroid/widget/ArrayAdapter;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v6}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const v7, 0x7f0a0055

    invoke-direct {v3, v6, v7, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 3915
    invoke-virtual {v3, v7}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 3916
    invoke-virtual {v5, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 3917
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "F2YKGxEdOgYANlsQDh0vA1NARlQ+"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 3921
    :cond_c
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    iput-object v6, v3, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->thisJson:Landroid/widget/EditText;

    .line 3922
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    iput-object v6, v3, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->ListViewPage:Landroid/view/View;

    .line 3923
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iput-object v6, v3, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    .line 3924
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 3925
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Enhance_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    invoke-virtual {v1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 3927
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    .line 3932
    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v3}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const/16 v6, 0x1f4

    .line 3934
    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v6, 0x2d0

    .line 3935
    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v6, -0x3

    .line 3936
    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 3937
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1a

    if-lt v6, v7, :cond_d

    const/16 v6, 0x7f6

    .line 3938
    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_8

    :cond_d
    const/16 v6, 0x7d2

    .line 3940
    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->type:I

    :goto_8
    const/16 v6, 0x11

    .line 3942
    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 3943
    iput v12, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3944
    iput v12, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 3947
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Enhanceitem:Landroid/view/View;

    invoke-interface {v1, v6, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3950
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Enhanceitem:Landroid/view/View;

    const v6, 0x7f08034e

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 3951
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService;->AddListViewHandler_EnhanceItem:Landroid/view/View$OnClickListener;

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3953
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "F2YKGxEdOgYANlsQDh0vA1NARlQ+fw=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v4, :cond_e

    .line 3955
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "F2YKGxEdOgYANlsQDh0vA1NARlQ+fg=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 3956
    new-instance v2, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$1;

    invoke-direct {v2, v0, v5}, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$1;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;Landroid/widget/Spinner;)V

    invoke-virtual {v5, v2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 3974
    :cond_e
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Enhanceitem:Landroid/view/View;

    const v3, 0x7f080273

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 3975
    new-instance v3, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$2;

    invoke-direct {v3, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread$2;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;Landroid/view/WindowManager;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public run()V
    .locals 3

    .line 3778
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->ResetPackageName()V

    .line 3779
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->GamePID:I

    .line 3780
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    const-string v1, "fWFvRFRYYERQ"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetEncryptKey(Ljava/lang/String;)V

    .line 3785
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->GamePID:I

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetPort(I)V

    .line 3786
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "F2YKLwAZMTgsAA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 3787
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->GamePID:I

    if-eqz v0, :cond_1

    .line 3788
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "F2YKJxEROi0LLBQNCAwnE1ddYVQ4OT4GBiA1Gw4QHREOCAo="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 3789
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->CalledElementID:I

    const v1, 0x7f080460

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 3794
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$17;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$17;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadBagFromUI()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;->TmpBagList:Ljava/util/List;

    .line 3801
    :cond_1
    :goto_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 3803
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$17$OpenEnhanceItemSettingTaskThread$cq8p_6yyvg835DvrQhbzfHF8-KQ;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$17$OpenEnhanceItemSettingTaskThread$cq8p_6yyvg835DvrQhbzfHF8-KQ;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$17$OpenEnhanceItemSettingTaskThread;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
