.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$3;
.super Ljava/lang/Object;
.source "mListAdapter_MagicAdventure.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3

    .line 199
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->nowView:Landroid/view/View;

    check-cast v0, Landroid/widget/EditText;

    .line 201
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->nowPos:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const-string v1, "BTkyBSIbOB0IKkc="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->thisJson:Landroid/widget/EditText;

    .line 203
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string p1, "F2YK"

    .line 204
    invoke-static {p1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "F2YKPDVF"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$3;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
