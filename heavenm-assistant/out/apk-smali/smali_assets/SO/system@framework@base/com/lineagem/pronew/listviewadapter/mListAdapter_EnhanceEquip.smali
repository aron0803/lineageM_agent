.class public Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;
.super Landroid/widget/BaseAdapter;
.source "mListAdapter_EnhanceEquip.java"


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

.field private myTextChangeListener:Landroid/text/TextWatcher;

.field private myViewClickListener:Landroid/view/View$OnFocusChangeListener;

.field public nowPos:I

.field public nowView:Landroid/view/View;

.field public thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;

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

    .line 36
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, -0x1

    .line 33
    iput v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->nowPos:I

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->nowView:Landroid/view/View;

    .line 140
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$1;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$1;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->myViewClickListener:Landroid/view/View$OnFocusChangeListener;

    .line 152
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$2;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$2;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->myButtonClickListener:Landroid/view/View$OnClickListener;

    .line 168
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$3;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$3;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->myTextChangeListener:Landroid/text/TextWatcher;

    .line 192
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$4;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$4;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->myCheckBoxClickListener:Landroid/view/View$OnClickListener;

    .line 214
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$5;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip$5;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->myCheckBoxClickListener2:Landroid/view/View$OnClickListener;

    const-string v0, "ICwuBxQACwELIhkCHwwc"

    .line 38
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mLayInf:Landroid/view/LayoutInflater;

    .line 39
    iput-object p2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    .line 40
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->Thiscontext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public GetStr(I)Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->Thiscontext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getCount()I
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 54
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
    .locals 12

    .line 72
    iget-object p2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mLayInf:Landroid/view/LayoutInflater;

    const v0, 0x7f0a0023

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 73
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mLayInf:Landroid/view/LayoutInflater;

    const v2, 0x7f0a0024

    invoke-virtual {v0, v2, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    const p3, 0x7f080040

    .line 76
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/CheckBox;

    const v0, 0x7f080041

    .line 77
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v2, 0x7f08004d

    .line 79
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    const v3, 0x7f080042

    .line 80
    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    const v4, 0x7f080043

    .line 81
    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    .line 87
    iget-object v5, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    const-string v6, "BTkyBSIbOB0IKkU="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const/4 v7, 0x4

    const/4 v8, 0x1

    const-string v9, "YXw="

    const-string v10, "fQ=="

    if-eqz v5, :cond_2

    .line 89
    iget-object v5, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v5, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 90
    invoke-virtual {p3, v8}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 91
    invoke-virtual {p3, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_0

    .line 92
    :cond_0
    iget-object v5, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 93
    invoke-virtual {p3, v7}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_0

    .line 95
    :cond_1
    invoke-virtual {p3, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 96
    invoke-virtual {p3, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_0

    .line 99
    :cond_2
    invoke-virtual {p3, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 100
    invoke-virtual {p3, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 104
    :goto_0
    iget-object v5, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    const-string v6, "BTkyBSIbOB0IKkQ="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v5, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 105
    iget-object v5, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    :cond_3
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const-string v5, "BTkyBSIbOB0IKkc="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 108
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 110
    :cond_4
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const-string v5, "BTkyBSIbOB0IKkY="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 111
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 112
    invoke-virtual {v4, v8}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 113
    invoke-virtual {v4, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_1

    .line 114
    :cond_5
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->mItemList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 115
    invoke-virtual {v4, v7}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_1

    .line 117
    :cond_6
    invoke-virtual {v4, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 118
    invoke-virtual {v4, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 123
    :cond_7
    :goto_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 124
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setTag(Ljava/lang/Object;)V

    .line 125
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 126
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 130
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->myButtonClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->myViewClickListener:Landroid/view/View$OnFocusChangeListener;

    invoke-virtual {v3, p1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 132
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->myTextChangeListener:Landroid/text/TextWatcher;

    invoke-virtual {v3, p1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 133
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->myCheckBoxClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v4, p1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_EnhanceEquip;->myCheckBoxClickListener2:Landroid/view/View$OnClickListener;

    invoke-virtual {p3, p1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method
