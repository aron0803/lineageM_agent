.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$2;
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

    .line 152
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$2;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 156
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 159
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$2;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 160
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$2;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 162
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$2;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->thisJson:Landroid/widget/EditText;

    .line 163
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$2;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
