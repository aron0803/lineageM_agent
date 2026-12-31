.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$2;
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

    .line 170
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$2;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 174
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 177
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$2;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 178
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$2;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 180
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$2;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->thisJson:Landroid/widget/EditText;

    .line 181
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$2;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
