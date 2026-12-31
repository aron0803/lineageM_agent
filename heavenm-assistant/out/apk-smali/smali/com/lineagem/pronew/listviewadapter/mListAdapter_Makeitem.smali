.class public Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;
.super Landroid/widget/BaseAdapter;
.source "mListAdapter_Makeitem.java"


# instance fields
.field public ListViewPage:Landroid/view/View;

.field private Thiscontext:Landroid/content/Context;

.field public mItemList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private mLayInf:Landroid/view/LayoutInflater;

.field private myButtonClickListener:Landroid/view/View$OnClickListener;

.field private myCheckBoxClickListener:Landroid/view/View$OnClickListener;

.field private myCheckBoxClickListener2:Landroid/view/View$OnClickListener;

.field private myCheckBoxClickListener3:Landroid/view/View$OnClickListener;

.field private myTextChangeListener:Landroid/text/TextWatcher;

.field private myViewClickListener:Landroid/view/View$OnFocusChangeListener;

.field public nowPos:I

.field public nowView:Landroid/view/View;

.field public thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;

.field public thisJson:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, -0x1

    .line 30
    iput v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->nowPos:I

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->nowView:Landroid/view/View;

    .line 132
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem$1;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem$1;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->myViewClickListener:Landroid/view/View$OnFocusChangeListener;

    .line 144
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem$2;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem$2;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->myButtonClickListener:Landroid/view/View$OnClickListener;

    .line 160
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem$3;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem$3;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->myTextChangeListener:Landroid/text/TextWatcher;

    .line 186
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem$4;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem$4;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->myCheckBoxClickListener:Landroid/view/View$OnClickListener;

    .line 210
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem$5;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem$5;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->myCheckBoxClickListener3:Landroid/view/View$OnClickListener;

    .line 231
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem$6;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem$6;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->myCheckBoxClickListener2:Landroid/view/View$OnClickListener;

    const-string v0, "ICwuBxQACwELIhkCHwwc"

    .line 35
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mLayInf:Landroid/view/LayoutInflater;

    .line 36
    iput-object p2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mItemList:Ljava/util/List;

    .line 37
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->Thiscontext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public GetStr(I)Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->Thiscontext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getCount()I
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mItemList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 9

    .line 69
    iget-object p2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mLayInf:Landroid/view/LayoutInflater;

    const v0, 0x7f0a0031

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 70
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mLayInf:Landroid/view/LayoutInflater;

    const v2, 0x7f0a0032

    invoke-virtual {v0, v2, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    const p3, 0x7f080040

    .line 73
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/CheckBox;

    const v0, 0x7f080041

    .line 74
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v2, 0x7f08004d

    .line 76
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    const v3, 0x7f080042

    .line 77
    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const v4, 0x7f080043

    .line 78
    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    const v5, 0x7f080044

    .line 79
    invoke-virtual {p2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    .line 84
    iget-object v6, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mItemList:Ljava/util/List;

    invoke-interface {v6, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    const-string v7, "BTkyBSIbOB0IKkU="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 86
    iget-object v6, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mItemList:Ljava/util/List;

    invoke-interface {v6, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v8, "fQ=="

    invoke-static {v8}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x1

    .line 87
    invoke-virtual {p3, v6}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 88
    invoke-virtual {p3, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_0

    .line 89
    :cond_0
    iget-object v6, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mItemList:Ljava/util/List;

    invoke-interface {v6, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "YXw="

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v1, 0x4

    .line 90
    invoke-virtual {p3, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_0

    .line 92
    :cond_1
    invoke-virtual {p3, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 93
    invoke-virtual {p3, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_0

    .line 96
    :cond_2
    invoke-virtual {p3, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 97
    invoke-virtual {p3, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 101
    :goto_0
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mItemList:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    const-string v6, "BTkyBSIbOB0IKkQ="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 102
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mItemList:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    :cond_3
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mItemList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const-string v1, "BTkyBSIbOB0IKkc="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 105
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mItemList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    :cond_4
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mItemList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const-string v1, "BTkyBSIbOB0IKkY="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 108
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mItemList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    :cond_5
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mItemList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const-string v1, "BTkyBSIbOB0IKkE="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 111
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->mItemList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 114
    :cond_6
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 115
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 116
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 117
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/EditText;->setTag(Ljava/lang/Object;)V

    .line 118
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 123
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->myButtonClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 124
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->myTextChangeListener:Landroid/text/TextWatcher;

    invoke-virtual {v5, p1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 125
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->myViewClickListener:Landroid/view/View$OnFocusChangeListener;

    invoke-virtual {v5, p1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 126
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_Makeitem;->myCheckBoxClickListener2:Landroid/view/View$OnClickListener;

    invoke-virtual {p3, p1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method
