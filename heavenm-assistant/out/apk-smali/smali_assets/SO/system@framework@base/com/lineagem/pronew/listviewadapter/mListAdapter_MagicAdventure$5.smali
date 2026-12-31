.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$5;
.super Ljava/lang/Object;
.source "mListAdapter_MagicAdventure.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 234
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 238
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 240
    check-cast p1, Landroid/widget/CheckBox;

    .line 241
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const-string v1, "BTkyBSIbOB0IKkE="

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    .line 242
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "fQ=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 244
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "fA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    :goto_0
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 249
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->thisJson:Landroid/widget/EditText;

    .line 250
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$5;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
