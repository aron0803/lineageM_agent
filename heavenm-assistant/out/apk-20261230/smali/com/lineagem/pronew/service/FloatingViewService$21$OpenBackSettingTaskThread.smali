.class Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService$21;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "OpenBackSettingTaskThread"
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

.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$21;I)V
    .locals 0

    .line 4788
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 4785
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList:Ljava/util/List;

    .line 4786
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList2:Ljava/util/List;

    .line 4789
    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->CalledElementID:I

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$FloatingViewService$21$OpenBackSettingTaskThread()V
    .locals 23

    move-object/from16 v0, p0

    .line 4842
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "F2YKBw8kOxsRAQ0GCBwaAg=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4843
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "ICwuBxQACwELIhkCHwwc"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/LayoutInflater;

    .line 4844
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v3, 0x7f0a0048

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iput-object v1, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    .line 4847
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v2, 0x7f0801d8

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    .line 4849
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v2, 0x7f080008

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    .line 4850
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v3, 0x7f080009

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    .line 4852
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 4854
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 4858
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v6, 0x7f08035b

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    .line 4859
    iget v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->CalledElementID:I

    const-string v8, "pP7rgNPDs+HMoebig8HDgpyq"

    const-string v9, "q9b5jsntsv3drfLs"

    const-string v10, "qcLBjeH9s+HMoebig8HDgpyq"

    const-string v12, "pczEjeTDbg=="

    const v14, 0x7f0802f8

    const v15, 0x7f0802f3

    const-string v16, "pczEjeTDsfjo"

    const-string v17, "qtjvgeb7"

    const-string v18, "ACQkHCIbOB0IKkE="

    const-string v20, "ACQkHCIbOB0IKkQ="

    const-string v21, "ACQkHCIbOB0IKkY="

    const-string v22, "ACQkHCIbOB0IKkc="

    const-string v11, ""

    const/4 v4, 0x0

    .line 5046
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    sparse-switch v6, :sswitch_data_0

    goto/16 :goto_5

    .line 4861
    :sswitch_0
    invoke-static/range {v20 .. v20}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v6, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4862
    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v6, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4863
    invoke-static/range {v21 .. v21}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "quf1jv7R"

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v6, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4864
    invoke-static/range {v18 .. v18}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4865
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4866
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    invoke-virtual {v3, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4867
    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4868
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    invoke-virtual {v3, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4869
    invoke-static/range {v17 .. v17}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4870
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v6, 0x7f0802f6

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4871
    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x4

    .line 4872
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 4873
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_5

    .line 4876
    :sswitch_1
    invoke-static/range {v20 .. v20}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v6, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4877
    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v6, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4878
    invoke-static/range {v21 .. v21}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4879
    invoke-static/range {v18 .. v18}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4880
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4881
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    invoke-virtual {v3, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4882
    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4883
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    invoke-virtual {v3, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4884
    invoke-static/range {v17 .. v17}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4885
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v6, 0x7f0802f6

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4886
    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x4

    .line 4887
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 4888
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_5

    .line 4952
    :sswitch_2
    invoke-static/range {v20 .. v20}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4953
    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "qcLBjebOsv3drfLs"

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4954
    invoke-static/range {v21 .. v21}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4955
    invoke-static/range {v18 .. v18}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4956
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4957
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    invoke-virtual {v3, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4958
    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4959
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    invoke-virtual {v3, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4960
    invoke-static/range {v17 .. v17}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4961
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v6, 0x7f0802f6

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4962
    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x4

    .line 4963
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 4964
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_5

    .line 4900
    :sswitch_3
    invoke-static/range {v20 .. v20}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4901
    iget v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->CalledElementID:I

    const v8, 0x7f08036e

    if-ne v6, v8, :cond_0

    .line 4902
    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "qtjvgeb7sdj0ouPfQ1VTTg=="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 4904
    :cond_0
    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "qPLKj/Ttsv3drfLs"

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4907
    :goto_0
    iget v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->CalledElementID:I

    const v8, 0x7f08036e

    if-ne v6, v8, :cond_1

    .line 4908
    invoke-static/range {v21 .. v21}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "qdbJjf76"

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 4910
    :cond_1
    invoke-static/range {v21 .. v21}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4913
    :goto_1
    invoke-static/range {v18 .. v18}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4914
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4915
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    invoke-virtual {v3, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4916
    iget v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->CalledElementID:I

    const v8, 0x7f080300

    if-eq v6, v8, :cond_7

    const v8, 0x7f080122

    if-ne v6, v8, :cond_2

    goto :goto_2

    :cond_2
    const v8, 0x7f08011c

    if-ne v6, v8, :cond_3

    .line 4921
    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    :cond_3
    const v8, 0x7f080451

    if-ne v6, v8, :cond_4

    const-string v6, "qPDoj/Xcs+HMoebig8HDgpyq"

    .line 4923
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    :cond_4
    const v8, 0x7f080455

    if-ne v6, v8, :cond_5

    const-string v6, "pMr9jerhseDPrezHjODHgqGx2pnhqPny"

    .line 4925
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    :cond_5
    const v8, 0x7f08027f

    if-ne v6, v8, :cond_6

    const-string v6, "qdn5gNLXs+HMoebig8HDgpyq"

    .line 4927
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    :cond_6
    const v8, 0x7f08036e

    if-ne v6, v8, :cond_8

    const-string v6, "quf1jtnYs+HMoebi"

    .line 4929
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    :cond_7
    :goto_2
    const-string v6, "qeDPjeH9s+HMoebig8HDgpyq"

    .line 4917
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4936
    :cond_8
    :goto_3
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    invoke-virtual {v3, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4938
    iget v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->CalledElementID:I

    const v8, 0x7f08036e

    if-ne v6, v8, :cond_9

    .line 4939
    invoke-static/range {v17 .. v17}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 4941
    :cond_9
    invoke-static/range {v17 .. v17}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4944
    :goto_4
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v6, 0x7f0802f6

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4945
    invoke-static {v12}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4946
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v6, 0x7f080546

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/EditTextEx;

    const-string v6, "fA=="

    .line 4947
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x4

    .line 4948
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 4949
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4971
    :goto_5
    iget v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->CalledElementID:I

    sparse-switch v3, :sswitch_data_1

    goto/16 :goto_6

    .line 4985
    :sswitch_4
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v6, 0x7f080007

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    iput-object v5, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    goto/16 :goto_6

    .line 4997
    :sswitch_5
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v6, 0x7f080016

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    iput-object v5, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    goto/16 :goto_6

    .line 4994
    :sswitch_6
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v6, 0x7f08006d

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    iput-object v5, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    goto/16 :goto_6

    .line 4974
    :sswitch_7
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v6, 0x7f08003d

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    iput-object v5, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    goto/16 :goto_6

    .line 5005
    :sswitch_8
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v6, 0x7f080006

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    iput-object v5, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    goto :goto_6

    .line 4988
    :sswitch_9
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v6, 0x7f08000a

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    iput-object v5, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    goto :goto_6

    .line 4991
    :sswitch_a
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v6, 0x7f080005

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    iput-object v5, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    goto :goto_6

    .line 5001
    :sswitch_b
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcity:Landroid/view/View;

    const v6, 0x7f080064

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    iput-object v5, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    goto :goto_6

    .line 4977
    :sswitch_c
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v6, 0x7f08003e

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    iput-object v5, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    goto :goto_6

    .line 4981
    :sswitch_d
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    const v6, 0x7f08003c

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    iput-object v5, v3, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    .line 5011
    :goto_6
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    invoke-virtual {v5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->ReFormItemList(Ljava/lang/String;)V

    const/4 v3, 0x1

    .line 5014
    :try_start_0
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v12, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v14, Landroid/widget/SimpleAdapter;

    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v5}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const v8, 0x7f0a001e

    const/4 v5, 0x4

    new-array v9, v5, [Ljava/lang/String;

    invoke-static/range {v20 .. v20}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v9, v4

    invoke-static/range {v22 .. v22}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v9, v3

    const/4 v5, 0x2

    invoke-static/range {v21 .. v21}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v5

    const/4 v5, 0x3

    invoke-static/range {v18 .. v18}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v5

    const/4 v5, 0x4

    new-array v10, v5, [I

    const v5, 0x7f080048

    aput v5, v10, v4

    const v5, 0x7f080049

    aput v5, v10, v3

    const/4 v5, 0x2

    const v15, 0x7f08004a

    aput v15, v10, v5

    const/4 v5, 0x3

    const v15, 0x7f08004b

    aput v15, v10, v5

    move-object v5, v14

    invoke-direct/range {v5 .. v10}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    iput-object v14, v12, Lcom/lineagem/pronew/service/FloatingViewService;->adapter_title:Landroid/widget/ListAdapter;

    .line 5017
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->adapter_title:Landroid/widget/ListAdapter;

    invoke-virtual {v2, v5}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_7

    :catch_0
    nop

    .line 5022
    :goto_7
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 5023
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 5024
    iget v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->CalledElementID:I

    sparse-switch v6, :sswitch_data_2

    const/4 v4, 0x0

    goto/16 :goto_14

    .line 5030
    :sswitch_e
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f020049

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_14

    .line 5027
    :sswitch_f
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v2}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f020030

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_14

    :sswitch_10
    const v7, 0x7f08036e

    if-ne v6, v7, :cond_b

    .line 5043
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v6}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f020030

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    .line 5044
    :goto_8
    iget-object v8, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v8, v6}, Lcom/lineagem/pronew/service/FloatingViewService;->UBOUND([Ljava/lang/Object;)I

    move-result v8

    if-gt v7, v8, :cond_a

    .line 5045
    aget-object v8, v6, v7

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5046
    invoke-interface {v5, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_8

    :cond_a
    move-object/from16 v19, v6

    goto :goto_9

    :cond_b
    const/16 v19, 0x0

    .line 5050
    :goto_9
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList:Ljava/util/List;

    if-eqz v6, :cond_14

    .line 5051
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_12

    const/4 v6, 0x0

    .line 5053
    :goto_a
    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_11

    .line 5055
    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-wide v7, v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->num:J

    const-wide/16 v9, 0x0

    cmp-long v12, v7, v9

    if-eqz v12, :cond_d

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-object v7, v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    if-eqz v7, :cond_d

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-object v7, v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    goto :goto_b

    :cond_c
    const/4 v7, 0x1

    goto :goto_c

    :cond_d
    :goto_b
    const/4 v7, 0x0

    :goto_c
    const/4 v8, 0x0

    .line 5058
    :goto_d
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_f

    .line 5059
    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    iget-object v10, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList:Ljava/util/List;

    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-object v10, v10, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e

    const/4 v7, 0x0

    :cond_e
    add-int/lit8 v8, v8, 0x1

    goto :goto_d

    :cond_f
    if-ne v7, v3, :cond_10

    .line 5064
    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-object v7, v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5065
    invoke-interface {v5, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_10
    add-int/lit8 v6, v6, 0x1

    goto :goto_a

    .line 5068
    :cond_11
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    new-array v6, v6, [Ljava/lang/String;

    invoke-interface {v2, v6}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    move-object/from16 v19, v6

    goto :goto_e

    .line 5070
    :cond_12
    iget v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->GamePID:I

    if-nez v6, :cond_13

    .line 5071
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v6}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "pczdjunGsvTPrePojvzxS9qbudTJxbD8yZzR24PY2Yrq4obGvtmkuqnYyIzZ9LLExK306Y3h3A=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    goto :goto_e

    .line 5073
    :cond_13
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v6}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "qv/Fjv39ven2ofDUjuH5j5OY"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    goto :goto_e

    .line 5078
    :cond_14
    iget v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->GamePID:I

    if-nez v6, :cond_15

    .line 5079
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v6}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "pczdjunGsvTPrePojvzxS9qbudTJxbD8yZzR24PY2Yrq4obGvtmkuqnYyIzZ9LLExK306Y3h3A=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    goto :goto_e

    .line 5081
    :cond_15
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v6, v6, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v6}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "qv/Fjv39ven2ofDUjuH5j5OY"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    .line 5084
    :goto_e
    iget v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->CalledElementID:I

    sparse-switch v6, :sswitch_data_3

    goto/16 :goto_13

    .line 5090
    :sswitch_11
    iget-object v6, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList2:Ljava/util/List;

    if-eqz v6, :cond_1c

    .line 5091
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_1c

    const/4 v6, 0x0

    .line 5093
    :goto_f
    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList2:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_1b

    .line 5095
    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList2:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-wide v7, v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->num:J

    const-wide/16 v9, 0x0

    cmp-long v12, v7, v9

    if-eqz v12, :cond_17

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList2:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-object v7, v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    if-eqz v7, :cond_17

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList2:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-object v7, v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_16

    goto :goto_10

    :cond_16
    const/4 v7, 0x1

    goto :goto_11

    :cond_17
    :goto_10
    const/4 v7, 0x0

    :goto_11
    const/4 v8, 0x0

    .line 5098
    :goto_12
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_19

    .line 5099
    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    iget-object v10, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList2:Ljava/util/List;

    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-object v10, v10, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_18

    const/4 v7, 0x0

    :cond_18
    add-int/lit8 v8, v8, 0x1

    goto :goto_12

    :cond_19
    if-ne v7, v3, :cond_1a

    .line 5104
    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList2:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;

    iget-object v7, v7, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5105
    invoke-interface {v5, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1a
    add-int/lit8 v6, v6, 0x1

    goto :goto_f

    .line 5108
    :cond_1b
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, [Ljava/lang/String;

    goto :goto_14

    :cond_1c
    :goto_13
    move-object/from16 v4, v19

    .line 5122
    :goto_14
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v5, 0x7f080545

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    .line 5123
    iget v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->CalledElementID:I

    sparse-switch v5, :sswitch_data_4

    goto :goto_15

    .line 5138
    :sswitch_12
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v6, Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v7}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    iget-object v8, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v8, v8, Lcom/lineagem/pronew/service/FloatingViewService;->mylist:Ljava/util/ArrayList;

    invoke-direct {v6, v7, v8}, Lcom/lineagem/pronew/listviewadapter/mListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v6, v5, Lcom/lineagem/pronew/service/FloatingViewService;->adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    .line 5143
    :goto_15
    iget v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->CalledElementID:I

    const-string v6, "F2YK"

    sparse-switch v5, :sswitch_data_5

    goto :goto_16

    :sswitch_13
    if-nez v4, :cond_1d

    .line 5159
    iget-object v4, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v4, v4, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "F2YKCRMGNRE2NBwNBQwcRw8QXEQgIQ=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 5160
    filled-new-array {v11}, [Ljava/lang/String;

    move-result-object v4

    :cond_1d
    if-eqz v4, :cond_1e

    .line 5163
    new-instance v5, Landroid/widget/ArrayAdapter;

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v7}, Lcom/lineagem/pronew/service/FloatingViewService;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    const v8, 0x7f0a0055

    invoke-direct {v5, v7, v8, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v7, 0x7f0a0055

    .line 5164
    invoke-virtual {v5, v7}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 5165
    invoke-virtual {v2, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 5166
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "F2YKGxEdOgYANlsQDh0vA1NARlQ+"

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 5172
    :cond_1e
    :goto_16
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    iput-object v7, v5, Lcom/lineagem/pronew/listviewadapter/mListAdapter;->thisJson:Landroid/widget/EditText;

    .line 5173
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService;->Page2:Landroid/view/View;

    iput-object v7, v5, Lcom/lineagem/pronew/listviewadapter/mListAdapter;->ListViewPage:Landroid/view/View;

    .line 5174
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    iget-object v7, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v7, v7, Lcom/lineagem/pronew/service/FloatingViewService;->adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    iput-object v7, v5, Lcom/lineagem/pronew/listviewadapter/mListAdapter;->thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    .line 5175
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    invoke-virtual {v1, v5}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 5176
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->adapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter;

    invoke-virtual {v1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 5178
    iget-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->RecordWindowManager:Landroid/view/WindowManager;

    .line 5183
    new-instance v5, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v5}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const/16 v7, 0x1f4

    .line 5185
    iput v7, v5, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v7, 0x2d0

    .line 5186
    iput v7, v5, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v7, -0x3

    .line 5187
    iput v7, v5, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 5188
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1a

    if-lt v7, v8, :cond_1f

    const/16 v7, 0x7f6

    .line 5189
    iput v7, v5, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_17

    :cond_1f
    const/16 v7, 0x7d2

    .line 5191
    iput v7, v5, Landroid/view/WindowManager$LayoutParams;->type:I

    :goto_17
    const/16 v7, 0x11

    .line 5193
    iput v7, v5, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 5194
    iput v3, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 5195
    iput v3, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 5198
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    invoke-interface {v1, v3, v5}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 5202
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v5, 0x7f0802f5

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 5203
    iget-object v5, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v5, v5, Lcom/lineagem/pronew/service/FloatingViewService;->AddListViewHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5204
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "F2YKGxEdOgYANlsQDh0vA1NARlQ+fw=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v5, v7}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v4, :cond_20

    .line 5206
    iget-object v3, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v3, v3, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "F2YKGxEdOgYANlsQDh0vA1NARlQ+fg=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 5207
    new-instance v3, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread$1;

    invoke-direct {v3, v0, v2}, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread$1;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;Landroid/widget/Spinner;)V

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 5224
    :cond_20
    iget-object v2, v0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->Page_backcityitem:Landroid/view/View;

    const v3, 0x7f080272

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 5225
    new-instance v3, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread$2;

    invoke-direct {v3, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread$2;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;Landroid/view/WindowManager;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f08011c -> :sswitch_3
        0x7f080122 -> :sswitch_3
        0x7f08027f -> :sswitch_3
        0x7f0802e5 -> :sswitch_2
        0x7f080300 -> :sswitch_3
        0x7f08036e -> :sswitch_3
        0x7f0803e0 -> :sswitch_1
        0x7f080451 -> :sswitch_3
        0x7f080455 -> :sswitch_3
        0x7f0804c0 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x7f08011c -> :sswitch_d
        0x7f080122 -> :sswitch_c
        0x7f08027f -> :sswitch_b
        0x7f0802e5 -> :sswitch_a
        0x7f080300 -> :sswitch_9
        0x7f08036e -> :sswitch_8
        0x7f0803e0 -> :sswitch_7
        0x7f080451 -> :sswitch_6
        0x7f080455 -> :sswitch_5
        0x7f0804c0 -> :sswitch_4
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0x7f08011c -> :sswitch_10
        0x7f080122 -> :sswitch_10
        0x7f08027f -> :sswitch_10
        0x7f0802e5 -> :sswitch_10
        0x7f080300 -> :sswitch_10
        0x7f08036e -> :sswitch_10
        0x7f0803e0 -> :sswitch_f
        0x7f080451 -> :sswitch_10
        0x7f080455 -> :sswitch_10
        0x7f0804c0 -> :sswitch_e
    .end sparse-switch

    :sswitch_data_3
    .sparse-switch
        0x7f08011c -> :sswitch_11
        0x7f080122 -> :sswitch_11
        0x7f0802e5 -> :sswitch_11
        0x7f080300 -> :sswitch_11
    .end sparse-switch

    :sswitch_data_4
    .sparse-switch
        0x7f08011c -> :sswitch_12
        0x7f080122 -> :sswitch_12
        0x7f08027f -> :sswitch_12
        0x7f0802e5 -> :sswitch_12
        0x7f080300 -> :sswitch_12
        0x7f08036e -> :sswitch_12
        0x7f0803e0 -> :sswitch_12
        0x7f080451 -> :sswitch_12
        0x7f080455 -> :sswitch_12
        0x7f0804c0 -> :sswitch_12
    .end sparse-switch

    :sswitch_data_5
    .sparse-switch
        0x7f08011c -> :sswitch_13
        0x7f080122 -> :sswitch_13
        0x7f08027f -> :sswitch_13
        0x7f0802e5 -> :sswitch_13
        0x7f080300 -> :sswitch_13
        0x7f08036e -> :sswitch_13
        0x7f0803e0 -> :sswitch_13
        0x7f080451 -> :sswitch_13
        0x7f080455 -> :sswitch_13
        0x7f0804c0 -> :sswitch_13
    .end sparse-switch
.end method

.method public run()V
    .locals 4

    .line 4799
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->ResetPackageName()V

    .line 4800
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget-object v0, v0, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->GameName:Ljava/lang/String;

    invoke-static {v0}, Lcom/framework/starlib/util/ProcessUtils;->getProcessID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->GamePID:I

    .line 4801
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    const-string v1, "fWFvRFRYYERQ"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetEncryptKey(Ljava/lang/String;)V

    .line 4805
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "F2YKLwAZMTgsAA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "F2YKLwAZMTgsAEQ="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4807
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    iget v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->GamePID:I

    invoke-virtual {v0, v2}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->SetPort(I)V

    .line 4808
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4809
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->GamePID:I

    if-eqz v0, :cond_0

    .line 4810
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v1, "F2YKJxEROioEJx4wDh0aDlxXZlA/Jg=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    .line 4811
    iget v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->CalledElementID:I

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 4832
    :sswitch_0
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadBagFromUI()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList2:Ljava/util/List;

    goto :goto_0

    .line 4828
    :sswitch_1
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadBagFromUI()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList:Ljava/util/List;

    goto :goto_0

    .line 4815
    :sswitch_2
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$21;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$21;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->UIPluginLib:Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;

    invoke-virtual {v0}, Lcom/lineagem/pronew/script/ScriptGamePlugin/PluginLib;->ReadBagFromUI()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;->TmpBagList:Ljava/util/List;

    .line 4839
    :cond_0
    :goto_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 4841
    new-instance v1, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$21$OpenBackSettingTaskThread$T3nE10dHQoTBfMWBZo4nAZVtujk;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$21$OpenBackSettingTaskThread$T3nE10dHQoTBfMWBZo4nAZVtujk;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$21$OpenBackSettingTaskThread;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f08011c -> :sswitch_2
        0x7f080122 -> :sswitch_2
        0x7f08027f -> :sswitch_1
        0x7f0802e5 -> :sswitch_0
        0x7f080300 -> :sswitch_2
        0x7f08036e -> :sswitch_1
        0x7f080451 -> :sswitch_1
        0x7f080455 -> :sswitch_1
    .end sparse-switch
.end method
