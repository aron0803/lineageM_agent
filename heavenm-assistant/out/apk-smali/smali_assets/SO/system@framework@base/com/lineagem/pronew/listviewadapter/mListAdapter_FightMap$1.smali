.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$1;
.super Ljava/lang/Object;
.source "mListAdapter_FightMap.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 332
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$1;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 335
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-lez p1, :cond_0

    .line 338
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$1;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    add-int/lit8 v1, p1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 339
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$1;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v2, v2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$1;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v3, v3, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 340
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$1;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v1, p1, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 343
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$1;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 347
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$1;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$1;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v1, v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->thisJson:Ljava/lang/String;

    .line 348
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$1;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object p1, p1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$1;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->thisJson:Ljava/lang/String;

    iput-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NowFightViewJson:Ljava/lang/String;

    return-void
.end method
