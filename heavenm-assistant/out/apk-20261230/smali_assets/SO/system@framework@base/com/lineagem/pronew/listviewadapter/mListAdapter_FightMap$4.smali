.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$4;
.super Ljava/lang/Object;
.source "mListAdapter_FightMap.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->PreReadSettingAfterFixedms(Landroid/view/View;I)V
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

    .line 843
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 846
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    const-string v1, "HD8yOgQVMDsAMAEKBQ4vAUZVQHclNTIMDAdp"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    .line 847
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-boolean v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet5:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 848
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual {v0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Reset掛機地圖List()V

    .line 849
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual {v0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Reset限時地監掛機地圖List()V

    .line 850
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const/16 v2, 0xc8

    invoke-virtual {v0, v1, v2}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ReadSettingAfterFixedms(Landroid/view/View;I)V

    .line 851
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet5:Z

    .line 852
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    const-string v1, "BT4RARMHIDsAMEBeDQgCFFc="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
