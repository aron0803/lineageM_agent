.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$8;
.super Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;
.source "mListAdapter_FightMap.java"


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
.method constructor <init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;J)V
    .locals 0

    .line 1252
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$8;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-direct {p0, p1, p2, p3}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;J)V

    return-void
.end method


# virtual methods
.method public onDoubleClick(Landroid/view/View;)V
    .locals 1

    .line 1255
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1256
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$8;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iput p1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    .line 1257
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$8;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->DoSetting(I)V

    return-void
.end method
