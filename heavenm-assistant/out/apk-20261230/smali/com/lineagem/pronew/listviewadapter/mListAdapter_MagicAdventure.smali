.class public Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;
.super Landroid/widget/BaseAdapter;
.source "mListAdapter_MagicAdventure.java"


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

.field public thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;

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
    iput v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->nowPos:I

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->nowView:Landroid/view/View;

    .line 158
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$1;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$1;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->myViewClickListener:Landroid/view/View$OnFocusChangeListener;

    .line 170
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$2;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$2;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->myButtonClickListener:Landroid/view/View$OnClickListener;

    .line 186
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$3;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$3;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->myTextChangeListener:Landroid/text/TextWatcher;

    .line 210
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$4;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$4;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->myCheckBoxClickListener:Landroid/view/View$OnClickListener;

    .line 234
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$5;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$5;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->myCheckBoxClickListener3:Landroid/view/View$OnClickListener;

    .line 255
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$6;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure$6;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;)V

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->myCheckBoxClickListener2:Landroid/view/View$OnClickListener;

    const-string v0, "ICwuBxQACwELIhkCHwwc"

    .line 38
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mLayInf:Landroid/view/LayoutInflater;

    .line 39
    iput-object p2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    .line 40
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->Thiscontext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public GetStr(I)Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->Thiscontext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getCount()I
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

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
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p3

    .line 72
    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mLayInf:Landroid/view/LayoutInflater;

    const v4, 0x7f0a002f

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v2, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    .line 73
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mLayInf:Landroid/view/LayoutInflater;

    const v6, 0x7f0a0030

    invoke-virtual {v4, v6, v2, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    const v2, 0x7f080040

    .line 76
    invoke-virtual {v3, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    const v4, 0x7f080041

    .line 77
    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    const v6, 0x7f08004d

    .line 79
    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Button;

    const v7, 0x7f080042

    .line 80
    invoke-virtual {v3, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    const v8, 0x7f080043

    .line 81
    invoke-virtual {v3, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/CheckBox;

    const v9, 0x7f080044

    .line 82
    invoke-virtual {v3, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/CheckBox;

    .line 87
    iget-object v10, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v10, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map;

    const-string v11, "BTkyBSIbOB0IKkU="

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v10, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    const/4 v13, 0x1

    const-string v14, "YXw="

    const-string v15, "fQ=="

    if-eqz v10, :cond_2

    .line 89
    iget-object v10, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v10, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map;

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v10, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 90
    invoke-virtual {v2, v13}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 91
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_0

    .line 92
    :cond_0
    iget-object v10, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v10, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map;

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v14}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    const/4 v10, 0x4

    .line 93
    invoke-virtual {v2, v10}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_0

    .line 95
    :cond_1
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 96
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_0

    .line 99
    :cond_2
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 100
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 104
    :goto_0
    iget-object v10, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v10, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map;

    const-string v11, "BTkyBSIbOB0IKkQ="

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v10, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_3

    .line 105
    iget-object v10, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v10, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map;

    invoke-static {v11}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    :cond_3
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    const-string v10, "BTkyBSIbOB0IKkc="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v4, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 108
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    :cond_4
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    const-string v10, "BTkyBSIbOB0IKkY="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v4, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 111
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v4, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 112
    invoke-virtual {v8, v13}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 113
    invoke-virtual {v8, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_1

    .line 114
    :cond_5
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v14}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const/4 v4, 0x4

    .line 115
    invoke-virtual {v8, v4}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_1

    .line 117
    :cond_6
    invoke-virtual {v8, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 118
    invoke-virtual {v8, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_1

    .line 121
    :cond_7
    invoke-virtual {v8, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 122
    invoke-virtual {v8, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 125
    :goto_1
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    const-string v10, "BTkyBSIbOB0IKkE="

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v4, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_a

    .line 126
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v4, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 127
    invoke-virtual {v9, v13}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 128
    invoke-virtual {v9, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_2

    .line 129
    :cond_8
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-static {v10}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v14}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    const/4 v4, 0x4

    .line 130
    invoke-virtual {v9, v4}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_2

    .line 132
    :cond_9
    invoke-virtual {v9, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 133
    invoke-virtual {v9, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_2

    .line 136
    :cond_a
    invoke-virtual {v9, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 137
    invoke-virtual {v9, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 141
    :goto_2
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 142
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 143
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 144
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 145
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 149
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->myButtonClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v6, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 150
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->myCheckBoxClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v8, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->myCheckBoxClickListener3:Landroid/view/View$OnClickListener;

    invoke-virtual {v9, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_MagicAdventure;->myCheckBoxClickListener2:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v3
.end method
