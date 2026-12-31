.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;
.super Ljava/lang/Object;
.source "mListAdapter_FightMap.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ReadSettingAfterFixedms(Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;)V
    .locals 0

    .line 931
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 934
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    const-string v1, "Hig2DDIRIBwMKhIiDR0LFXRZSlQoICRZUEk="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    .line 935
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-boolean v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 936
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TmpSettingJson:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 938
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    const-string v1, "Hig2DCcdMwARCRQTOAwaE1teVQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    .line 939
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TmpSettingJson:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ReadFightMapSetting(Ljava/lang/String;)V

    .line 940
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual {v0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TransferSetting()V

    goto :goto_0

    .line 944
    :cond_0
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual {v0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Reset掛機地圖List()V

    .line 946
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iput-boolean v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet2:Z

    .line 948
    :goto_0
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->IndividualDefenseSettingHandle()V

    .line 949
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/lineagem/pronew/service/FloatingViewService;->RefreshShowIndividualDefenseSetting()V

    .line 952
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f08013e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 953
    new-instance v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5$1;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5$1;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 969
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f08013f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 970
    new-instance v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5$2;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5$2;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 991
    :cond_1
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet:Z

    .line 993
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    const-string v1, "BT4RARMHIDsAMEdeDQgCFFc="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    return-void
.end method
