.class Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$18;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "OpenMakeItemSettingTaskThread"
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

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$18;I)V
    .locals 0

    .line 4012
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 4009
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->TmpBagList:Ljava/util/List;

    .line 4010
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->TmpBagList2:Ljava/util/List;

    .line 4013
    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->CalledElementID:I

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$FloatingViewService$18$OpenMakeItemSettingTaskThread()V
    .locals 17

    move-object/from16 v0, p0

    .line 4036
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "F2YKBw8kOxsRAQ0GCBwaAg=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4037
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "ICwuBxQACwELIhkCHwwc"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/LayoutInflater;

    .line 4038
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v3, 0x7f0a004d

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iput-object v1, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Makeitem:Landroid/view/View;

    .line 4042
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Makeitem:Landroid/view/View;

    const v2, 0x7f080054

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    .line 4043
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Makeitem:Landroid/view/View;

    const v3, 0x7f080055

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    .line 4045
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 4047
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 4051
    iget v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->CalledElementID:I

    const-string v6, "pczEjeTDsfjo"

    const-string v7, "q+X5gcDqZg=="

    const-string v8, "q+X5gcDqZQ=="

    const-string v9, "ACQkHCIbOB0IKkE="

    const-string v10, "ACQkHCIbOB0IKkY="

    const-string v11, "ACQkHCIbOB0IKkc="

    const-string v12, "ACQkHCIbOB0IKkQ="

    const v13, 0x7f08046d

    const v14, 0x7f080462

    if-eq v4, v14, :cond_1

    if-eq v4, v13, :cond_0

    goto :goto_0

    .line 4053
    :cond_0
    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v4, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4054
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4055
    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4056
    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "q9b5jsntsv3drfLs"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4057
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4060
    :cond_1
    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v4, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4061
    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4062
    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4063
    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "qtjvgeb7"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4064
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4071
    :goto_0
    iget v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->CalledElementID:I

    if-eq v3, v14, :cond_3

    if-eq v3, v13, :cond_2

    goto :goto_1

    .line 4074
    :cond_2
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v6, 0x7f080053

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    iput-object v4, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    goto :goto_1

    .line 4077
    :cond_3
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->Page1:Landroid/view/View;

    const v6, 0x7f080015

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    iput-object v4, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    .line 4084
    :goto_1
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/lineagem/pronew/service/FloatingViewService;->ReFormMakeItemList(Ljava/lang/String;)V

    const/4 v15, 0x1

    .line 4087
    :try_start_0
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v8, v3, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v7, Landroid/widget/SimpleAdapter;

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v3}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const v6, 0x7f0a0032

    const/4 v3, 0x4

    new-array v13, v3, [Ljava/lang/String;

    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/16 v16, 0x0

    aput-object v12, v13, v16

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v13, v15

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x2

    aput-object v10, v13, v11

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x3

    aput-object v9, v13, v10

    new-array v9, v3, [I

    const v3, 0x7f080048

    aput v3, v9, v16

    const v3, 0x7f080049

    aput v3, v9, v15

    const v3, 0x7f08004a

    aput v3, v9, v11

    const v3, 0x7f08004b

    aput v3, v9, v10

    move-object v3, v7

    move-object v10, v7

    move-object v7, v13

    move-object v11, v8

    move-object v8, v9

    invoke-direct/range {v3 .. v8}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    iput-object v10, v11, Lcom/lineagem/pronew/service/FloatingViewService;->adapter_title:Landroid/widget/ListAdapter;

    .line 4090
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->adapter_title:Landroid/widget/ListAdapter;

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4095
    :catch_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 4096
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 4100
    iget v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->CalledElementID:I

    if-eq v2, v14, :cond_4

    const v3, 0x7f08046d

    if-eq v2, v3, :cond_4

    goto :goto_2

    .line 4104
    :cond_4
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v3, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v4}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Make_mylist:Ljava/util/ArrayList;

    invoke-direct {v3, v4, v5}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v3, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Make_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

    .line 4111
    :goto_2
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Makeitem:Landroid/view/View;

    const v3, 0x7f0804aa

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    .line 4113
    new-instance v3, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$1;

    invoke-direct {v3, v0}, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$1;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;)V

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 4165
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Makeitem:Landroid/view/View;

    const v3, 0x7f0804ac

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    .line 4166
    new-instance v3, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$2;

    invoke-direct {v3, v0}, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$2;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;)V

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 4218
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Makeitem:Landroid/view/View;

    const v3, 0x7f0804a8

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/SpinnerEx;

    .line 4219
    new-instance v3, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$3;

    invoke-direct {v3, v0}, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$3;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;)V

    invoke-virtual {v2, v3}, Lcom/framework/starlib/control/SpinnerEx;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 4236
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Make_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    iput-object v3, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->thisJson:Landroid/widget/EditText;

    .line 4237
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Make_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    iput-object v3, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->ListViewPage:Landroid/view/View;

    .line 4238
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Make_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Make_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

    iput-object v3, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

    .line 4239
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Make_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 4240
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Make_adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

    invoke-virtual {v1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 4242
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    .line 4247
    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v2}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const/16 v3, 0x1f4

    .line 4249
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v3, 0x2d0

    .line 4250
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v3, -0x3

    .line 4251
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 4252
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-lt v3, v4, :cond_5

    const/16 v3, 0x7f6

    .line 4253
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_3

    :cond_5
    const/16 v3, 0x7d2

    .line 4255
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->type:I

    :goto_3
    const/16 v3, 0x11

    .line 4257
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 4258
    iput v15, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 4259
    iput v15, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 4262
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Makeitem:Landroid/view/View;

    invoke-interface {v1, v3, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4265
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Makeitem:Landroid/view/View;

    const v3, 0x7f0804ae

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 4266
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->AddListViewHandler_MakeItem:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4290
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_Makeitem:Landroid/view/View;

    const v3, 0x7f080275

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 4291
    new-instance v3, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$4;

    invoke-direct {v3, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread$4;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;Landroid/view/WindowManager;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public run()V
    .locals 4

    .line 4018
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->ResetPackageName()V

    .line 4019
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->GamePID:I

    .line 4020
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    const-string v1, "fWFvRFRYYERQ"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetEncryptKey(Ljava/lang/String;)V

    .line 4024
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "F2YKLwAZMTgsAA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "F2YKLwAZMTgsAEQ="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4026
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->GamePID:I

    invoke-virtual {v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetPort(I)V

    .line 4027
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4028
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->GamePID:I

    if-eqz v0, :cond_0

    .line 4029
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$18;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$18;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "F2YKJS4EMQYoJR4GIh0LCmFVRkUlIzA8AAc/PA02EAIP"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4033
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 4035
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$18$OpenMakeItemSettingTaskThread$zwYAUAS_qsSp3b-5XGOHR6nbLyE;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$18$OpenMakeItemSettingTaskThread$zwYAUAS_qsSp3b-5XGOHR6nbLyE;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$18$OpenMakeItemSettingTaskThread;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
