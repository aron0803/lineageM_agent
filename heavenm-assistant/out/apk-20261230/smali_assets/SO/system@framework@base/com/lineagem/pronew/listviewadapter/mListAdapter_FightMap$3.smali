.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;
.super Ljava/lang/Object;
.source "mListAdapter_FightMap.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->DoSetting(I)V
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

    .line 406
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 10

    .line 408
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual {p1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->GetSaveFightMapSetting()Ljava/lang/String;

    move-result-object p1

    .line 410
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const-string v1, "BTkyBSIbOB0IKkI="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 413
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->thisJson:Ljava/lang/String;

    .line 415
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v0, 0x7f08013f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    .line 416
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const-string v1, "BTkyBSIbOB0IKkc="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 418
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f08013e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/SpinnerEx;

    .line 419
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    const-string v2, "BTkyBSIbOB0IKkY="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 421
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pdTHjvj2sfTVo+7A"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "BTkyBSIbOB0IKkRS"

    const-string v3, ""

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "qdLZjcHVsfTVo+7A"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 425
    :cond_0
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v4, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v4, v4, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 422
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f08019f

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/framework/starlib/control/SpinnerEx;

    .line 423
    iget-object v4, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v4, v4, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v5, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v5, v5, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    :goto_1
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080156

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 430
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v4, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v4, v4, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v4, "BTkyBSIbOB0IKkRR"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 432
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f080155

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/CheckBoxEx;

    .line 433
    invoke-virtual {v2}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v2

    const-string v4, "ZUc="

    const-string v5, "ZA=="

    const-string v6, "BTkyBSIbOB0IKkw="

    const-string v7, "BTkyBSIbOB0IKkRQ"

    const/4 v8, 0x1

    if-ne v2, v8, :cond_2

    .line 434
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v9, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v9, v9, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "fQ=="

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v7, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 435
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v7, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v7, v7, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "RqXgx4TKxVI="

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, v6, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 437
    :cond_2
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v7, "fA=="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    :goto_2
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f080140

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v0}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v0

    const-string v1, "qPXX"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v3, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->GenerateWeekDayStr(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 447
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080141

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v1}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v1

    const-string v2, "qPfb"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, p1, v2}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->GenerateWeekDayStr(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 448
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080142

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v1}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v1

    const-string v2, "qPXe"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, p1, v2}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->GenerateWeekDayStr(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 449
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080143

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v1}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v1

    const-string v2, "qdbM"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, p1, v2}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->GenerateWeekDayStr(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 450
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080144

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v1}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v1

    const-string v2, "qPfD"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, p1, v2}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->GenerateWeekDayStr(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 451
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080145

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v1}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v1

    const-string v2, "qcj6"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, p1, v2}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->GenerateWeekDayStr(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 452
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080146

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v1}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v1

    const-string v2, "qtry"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, p1, v2}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->GenerateWeekDayStr(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 453
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const-string v1, "BTkyBSIbOB0IKkRT"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 456
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v0, 0x7f08015a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/CheckBoxEx;

    .line 457
    invoke-virtual {p1}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result p1

    const-string v0, "BTkyBSIbOB0IKk0="

    const-string v1, "BTkyBSIbOB0IKkA="

    const-string v2, "BTkyBSIbOB0IKkE="

    if-ne p1, v8, :cond_3

    .line 458
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v3, 0x7f080159

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    .line 459
    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v3, v3, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f080158

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 460
    iget-object v4, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v4, v4, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v5, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v5, v5, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "dg=="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 462
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f080154

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/SpinnerEx;

    .line 463
    iget-object v4, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v4, v4, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v5, 0x7f080153

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/framework/starlib/control/SpinnerEx;

    .line 464
    iget-object v5, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v5, v5, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v7, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v7, v7, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 466
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v5, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v5, v5, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "YQ=="

    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 469
    :cond_3
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v4, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v4, v4, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 470
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 471
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 474
    :goto_3
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-boolean p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsShowSettingPopUp:Z

    if-ne p1, v8, :cond_4

    .line 475
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSettingheader:Landroid/view/View;

    invoke-interface {p1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 476
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsShowSettingPopUp:Z

    .line 479
    :cond_4
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->fadapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 480
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    return-void
.end method
