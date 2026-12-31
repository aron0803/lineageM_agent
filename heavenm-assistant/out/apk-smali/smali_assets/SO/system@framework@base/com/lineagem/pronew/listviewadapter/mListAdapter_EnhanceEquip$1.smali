.class Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$1;
.super Ljava/lang/Object;
.source "mListAdapter_EnhanceEquip.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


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

    .line 140
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$1;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 145
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 146
    iget-object p2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$1;->this$0:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

    iput p1, p2, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->nowPos:I

    :cond_0
    return-void
.end method
