.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$2;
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

    .line 353
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$2;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 356
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 357
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$2;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    iput p1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    .line 358
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$2;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

    invoke-virtual {v0, p1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->DoSetting(I)V

    return-void
.end method
