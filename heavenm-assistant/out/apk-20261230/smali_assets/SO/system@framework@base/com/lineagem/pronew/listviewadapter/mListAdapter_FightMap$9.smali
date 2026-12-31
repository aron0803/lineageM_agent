.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;
.super Ljava/lang/Object;
.source "mListAdapter_FightMap.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;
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

    .line 1305
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onCheckedChanged$0$mListAdapter_FightMap$9()V
    .locals 3

    .line 1327
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->thisJson:Ljava/lang/String;

    .line 1328
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->thisJson:Ljava/lang/String;

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    .line 1329
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 1311
    iget-object p2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    const-string v0, "ITQUAAQXPyoKPDYPAgoFK1tDRlQiKCU="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    .line 1313
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 1315
    check-cast p1, Landroid/widget/CheckBox;

    .line 1316
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const-string v0, "BTkyBSIbOB0IKkQ="

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 1317
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "fQ=="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1319
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "fA=="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1323
    :goto_0
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1324
    new-instance p2, Lcom/lineagem/pronew/listviewadapter/-$$Lambda$mListAdapter_FightMap$9$KRZHQAwB-L7Zei4JOq7ZDSe0ZPs;

    invoke-direct {p2, p0}, Lcom/lineagem/pronew/listviewadapter/-$$Lambda$mListAdapter_FightMap$9$KRZHQAwB-L7Zei4JOq7ZDSe0ZPs;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;)V

    const-wide/16 v0, 0x64

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1336
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->CheckFightMapSetting()V

    .line 1338
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-virtual {p2, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    return-void
.end method
