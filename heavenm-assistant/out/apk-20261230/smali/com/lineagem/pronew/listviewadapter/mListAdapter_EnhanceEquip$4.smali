.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$4;
.super Ljava/lang/Object;
.source "mListAdapter_EnhanceEquip.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 196
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 198
    check-cast p1, Landroid/widget/CheckBox;

    .line 199
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const-string v1, "BTkyBSIbOB0IKkY="

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    .line 200
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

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

    .line 202
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "fA=="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    :goto_0
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 207
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->thisJson:Landroid/widget/EditText;

    .line 208
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$4;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
