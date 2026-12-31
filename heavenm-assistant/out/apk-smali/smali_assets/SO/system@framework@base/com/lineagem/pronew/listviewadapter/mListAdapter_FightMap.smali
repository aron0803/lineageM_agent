.class public Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;
.super Landroid/widget/BaseAdapter;
.source "mListAdapter_FightMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$YesNoDialogBoxTask;,
        Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$DoubleClickListener;,
        Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;
    }
.end annotation


# instance fields
.field public BagItemList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public IsFirstSet:Z

.field public IsFirstSet2:Z

.field public IsFirstSet3:Z

.field public IsFirstSet5:Z

.field public IsShowSettingPopUp:Z

.field public ListViewPage:Landroid/view/View;

.field public NowFightViewJson:Landroid/widget/EditText;

.field public NowShowingViewJson:Landroid/widget/EditText;

.field public Page_FightMapSetting:Landroid/view/View;

.field public Page_FightMapSettingheader:Landroid/view/View;

.field public RecordPos:I

.field public RecordWindowManager:Landroid/view/WindowManager;

.field public ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

.field private Thiscontext:Landroid/content/Context;

.field public TmpSettingJson:Ljava/lang/String;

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

.field private myCheckBoxClickListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private myDeleteClickListener:Landroid/view/View$OnClickListener;

.field private myDoubleClickListener:Landroid/view/View$OnClickListener;

.field public nowPos:I

.field public nowView:Landroid/view/View;

.field public thisAdapter:Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;

.field public thisJson:Ljava/lang/String;

.field private upButtonClickListener:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Landroid/view/WindowManager;Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;",
            "Landroid/view/WindowManager;",
            "Lcom/lineagem/pronew/service/FloatingViewService;",
            ")V"
        }
    .end annotation

    .line 94
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 71
    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSettingheader:Landroid/view/View;

    const-string v1, ""

    .line 72
    iput-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TmpSettingJson:Ljava/lang/String;

    const/4 v1, 0x0

    .line 76
    iput-boolean v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsShowSettingPopUp:Z

    const/4 v2, -0x1

    .line 80
    iput v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    iput v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->RecordPos:I

    .line 81
    iput-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowView:Landroid/view/View;

    .line 82
    iput-boolean v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet:Z

    iput-boolean v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet2:Z

    iput-boolean v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet3:Z

    iput-boolean v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet5:Z

    .line 332
    new-instance v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$1;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$1;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;)V

    iput-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->upButtonClickListener:Landroid/view/View$OnClickListener;

    .line 353
    new-instance v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$2;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$2;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;)V

    iput-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->myButtonClickListener:Landroid/view/View$OnClickListener;

    .line 1231
    new-instance v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$7;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$7;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;)V

    iput-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->myDeleteClickListener:Landroid/view/View$OnClickListener;

    .line 1252
    new-instance v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$8;

    const-wide/16 v2, 0x12c

    invoke-direct {v1, p0, v2, v3}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$8;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;J)V

    iput-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->myDoubleClickListener:Landroid/view/View$OnClickListener;

    .line 1305
    new-instance v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$9;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;)V

    iput-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->myCheckBoxClickListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    const-string v1, "ICwuBxQACwELIhkCHwwc"

    .line 95
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/LayoutInflater;

    iput-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mLayInf:Landroid/view/LayoutInflater;

    .line 96
    iput-object p2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    .line 97
    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    .line 98
    iput-object p3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->RecordWindowManager:Landroid/view/WindowManager;

    .line 99
    iput-object p4, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    .line 101
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSettingheader:Landroid/view/View;

    if-nez p1, :cond_0

    const p1, 0x7f0a0020

    .line 102
    invoke-virtual {v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    .line 103
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mLayInf:Landroid/view/LayoutInflater;

    const p2, 0x7f0a0021

    invoke-virtual {p1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSettingheader:Landroid/view/View;

    const p2, 0x7f080027

    .line 104
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    .line 105
    iget-object p2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private ReadSetting(Landroid/view/View;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_5

    .line 1174
    instance-of v0, p1, Lcom/framework/starlib/control/CheckBoxEx;

    if-eqz v0, :cond_1

    .line 1175
    check-cast p1, Lcom/framework/starlib/control/CheckBoxEx;

    .line 1177
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;

    .line 1178
    invoke-virtual {p1}, Lcom/framework/starlib/control/CheckBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1179
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Type:Ljava/lang/String;

    const-string v2, "DyUyCwo2OxA="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1180
    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Value:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    goto :goto_0

    .line 1187
    :cond_1
    instance-of v0, p1, Lcom/framework/starlib/control/EditTextEx;

    if-eqz v0, :cond_3

    .line 1188
    check-cast p1, Lcom/framework/starlib/control/EditTextEx;

    .line 1191
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;

    .line 1192
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Name:Ljava/lang/String;

    const-string v2, "qenQjNrJvMbbodv5jvnjgJWA"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1193
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1194
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Type:Ljava/lang/String;

    const-string v2, "CSk+HDURLBw="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1195
    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Value:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 1202
    :cond_3
    instance-of v0, p1, Lcom/framework/starlib/control/SpinnerEx;

    if-eqz v0, :cond_5

    .line 1203
    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    .line 1205
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;

    .line 1206
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Name:Ljava/lang/String;

    const-string v2, "qsz1jcX5sczioM7ej9TjgI+e"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Name:Ljava/lang/String;

    const-string v2, "pMr9jerhseDiovr4js3pg4mN16HB"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 1207
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1208
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Type:Ljava/lang/String;

    const-string v2, "DyI6Cg42OxA="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1209
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Value:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->CLng(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 1210
    iget-object v0, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Value:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->CLng(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/framework/starlib/control/SpinnerEx;->setSelection(I)V

    goto :goto_2

    :cond_5
    return-void
.end method

.method private getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    .line 1068
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    .line 1069
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1070
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 1073
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1075
    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    .line 1077
    :goto_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 1079
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1081
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1083
    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1084
    invoke-direct {p0, v3}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1086
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getSaveAllChildren(Landroid/view/View;)Ljava/util/ArrayList;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    .line 1092
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    .line 1093
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1094
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 1097
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1099
    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1101
    :goto_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 1103
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 1105
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1108
    instance-of v6, v4, Landroid/widget/LinearLayout;

    const/4 v7, 0x1

    if-eqz v6, :cond_1

    .line 1109
    move-object v6, v4

    check-cast v6, Landroid/widget/LinearLayout;

    .line 1110
    invoke-virtual {v4}, Landroid/view/View;->getId()I

    move-result v8

    const v9, 0x7f08003f

    if-ne v8, v9, :cond_1

    .line 1111
    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 1112
    iget v6, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-nez v6, :cond_1

    const-string v6, "qtHeJAANGx0RDBAKDAEaRw8QAg=="

    .line 1113
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    const/4 v6, 0x0

    goto :goto_1

    :cond_1
    const/4 v6, 0x1

    :goto_1
    if-ne v6, v7, :cond_2

    .line 1120
    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1121
    invoke-direct {p0, v4}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->getSaveAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1122
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static largeLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1379
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "F2YK"

    const/16 v2, 0x1f4

    if-le v0, v2, :cond_0

    .line 1380
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1381
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->largeLog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1383
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public CLng(Ljava/lang/String;)I
    .locals 0

    .line 1223
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public ControlToElementClass(Landroid/view/View;)Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;
    .locals 2

    .line 1131
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;)V

    .line 1132
    instance-of v1, p1, Lcom/framework/starlib/control/CheckBoxEx;

    if-eqz v1, :cond_0

    .line 1133
    check-cast p1, Lcom/framework/starlib/control/CheckBoxEx;

    .line 1134
    invoke-virtual {p1}, Lcom/framework/starlib/control/CheckBoxEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Name:Ljava/lang/String;

    const-string v1, "DyUyCwo2OxA="

    .line 1135
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Type:Ljava/lang/String;

    .line 1136
    invoke-virtual {p1}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Value:Ljava/lang/String;

    goto :goto_0

    .line 1137
    :cond_0
    instance-of v1, p1, Lcom/framework/starlib/control/EditTextEx;

    if-eqz v1, :cond_1

    .line 1138
    check-cast p1, Lcom/framework/starlib/control/EditTextEx;

    .line 1139
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Name:Ljava/lang/String;

    const-string v1, "CSk+HDURLBw="

    .line 1140
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Type:Ljava/lang/String;

    .line 1141
    invoke-virtual {p1}, Lcom/framework/starlib/control/EditTextEx;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Value:Ljava/lang/String;

    goto :goto_0

    .line 1142
    :cond_1
    instance-of v1, p1, Lcom/framework/starlib/control/SpinnerEx;

    if-eqz v1, :cond_2

    .line 1143
    check-cast p1, Lcom/framework/starlib/control/SpinnerEx;

    .line 1144
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getUniqueKey()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Name:Ljava/lang/String;

    const-string v1, "DyI6Cg42OxA="

    .line 1145
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Type:Ljava/lang/String;

    .line 1146
    invoke-virtual {p1}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Value:Ljava/lang/String;

    :cond_2
    :goto_0
    return-object v0
.end method

.method public DoSetting(I)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 368
    iget-boolean v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsShowSettingPopUp:Z

    if-nez v2, :cond_13

    const/4 v2, 0x1

    .line 369
    iput-boolean v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsShowSettingPopUp:Z

    .line 375
    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    const-string v4, "BTkyBSIbOB0IKkI="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TmpSettingJson:Ljava/lang/String;

    .line 379
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    const-string v5, "BTkyBSIbOB0IKkc="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "bGB3"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    const-string v6, "BTkyBSIbOB0IKkY="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 380
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSettingheader:Landroid/view/View;

    const v6, 0x7f080024

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 381
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 384
    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v3}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    .line 385
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->RecordWindowManager:Landroid/view/WindowManager;

    invoke-virtual {v0, v4}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->GetDisplayXY(Landroid/view/WindowManager;)Landroid/graphics/Point;

    move-result-object v4

    .line 386
    iget v6, v4, Landroid/graphics/Point;->y:I

    add-int/lit8 v6, v6, -0x64

    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 387
    iget v6, v4, Landroid/graphics/Point;->x:I

    const/16 v7, 0x3e8

    const/4 v8, -0x2

    if-ge v6, v7, :cond_0

    .line 388
    iput v8, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    goto :goto_0

    .line 390
    :cond_0
    iget v4, v4, Landroid/graphics/Point;->x:I

    add-int/lit8 v4, v4, -0x64

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    :goto_0
    const/4 v4, -0x3

    .line 392
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 393
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1a

    if-lt v4, v6, :cond_1

    const/16 v4, 0x7f6

    .line 394
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->type:I

    goto :goto_1

    :cond_1
    const/16 v4, 0x7d2

    .line 396
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->type:I

    :goto_1
    const/16 v4, 0x11

    .line 398
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 399
    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 400
    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 402
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->RecordWindowManager:Landroid/view/WindowManager;

    iget-object v6, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSettingheader:Landroid/view/View;

    invoke-interface {v4, v6, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 405
    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSettingheader:Landroid/view/View;

    const v4, 0x7f080025

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 406
    new-instance v4, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;

    invoke-direct {v4, v0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$3;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 489
    iput-boolean v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet5:Z

    .line 490
    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const/16 v4, 0xc8

    invoke-virtual {v0, v3, v4}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->PreReadSettingAfterFixedms(Landroid/view/View;I)V

    .line 496
    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    const-string v4, "BTkyBSIbOB0IKkE="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 497
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    const-string v6, "BTkyBSIbOB0IKkA="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, ""

    .line 499
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const v9, 0x7f08015a

    const/4 v10, 0x0

    if-nez v7, :cond_4

    const-string v7, "dg=="

    .line 500
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v3, v11}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 501
    array-length v11, v3

    if-lez v11, :cond_2

    .line 502
    iget-object v11, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v12, 0x7f080159

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/Spinner;

    .line 503
    aget-object v12, v3, v10

    invoke-virtual {v0, v12}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->CLng(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/widget/Spinner;->setSelection(I)V

    .line 504
    iget-object v11, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v12, 0x7f080158

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/Spinner;

    .line 505
    aget-object v3, v3, v2

    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->CLng(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v11, v3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 507
    :cond_2
    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 508
    array-length v4, v3

    if-lez v4, :cond_3

    .line 509
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v7, 0x7f080154

    invoke-virtual {v4, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Spinner;

    .line 510
    aget-object v7, v3, v10

    invoke-virtual {v0, v7}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->CLng(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/Spinner;->setSelection(I)V

    .line 511
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v7, 0x7f080153

    invoke-virtual {v4, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Spinner;

    .line 512
    aget-object v3, v3, v2

    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->CLng(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 514
    :cond_3
    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {v3, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/CheckBoxEx;

    .line 515
    invoke-virtual {v3, v2}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    goto :goto_2

    .line 517
    :cond_4
    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {v3, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/CheckBoxEx;

    .line 518
    invoke-virtual {v3, v10}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 522
    :goto_2
    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    const-string v4, "BTkyBSIbOB0IKkRT"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 523
    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_5
    move-object v3, v6

    .line 527
    :goto_3
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v7, 0x7f080140

    invoke-virtual {v4, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v4, v10}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 528
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v9, 0x7f080141

    invoke-virtual {v4, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v4, v10}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 529
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v11, 0x7f080142

    invoke-virtual {v4, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v4, v10}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 530
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v12, 0x7f080143

    invoke-virtual {v4, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v4, v10}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 531
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v13, 0x7f080144

    invoke-virtual {v4, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v4, v10}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 532
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v14, 0x7f080145

    invoke-virtual {v4, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v4, v10}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 533
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v15, 0x7f080146

    invoke-virtual {v4, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v4, v10}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 535
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e

    const-string v4, "YA=="

    .line 536
    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 537
    array-length v4, v3

    const/4 v6, 0x0

    :goto_4
    if-ge v6, v4, :cond_e

    aget-object v8, v3, v6

    .line 538
    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v10

    const/16 v7, 0x4e00

    if-eq v10, v7, :cond_c

    const/16 v7, 0x4e09

    if-eq v10, v7, :cond_b

    const/16 v7, 0x4e8c

    if-eq v10, v7, :cond_a

    const/16 v7, 0x4e94

    if-eq v10, v7, :cond_9

    const/16 v7, 0x516d

    if-eq v10, v7, :cond_8

    const/16 v7, 0x56db

    if-eq v10, v7, :cond_7

    const/16 v7, 0x65e5

    if-eq v10, v7, :cond_6

    goto :goto_5

    :cond_6
    const-string v7, "qtry"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    const/4 v7, 0x6

    goto :goto_6

    :cond_7
    const-string v7, "qdbM"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    const/4 v7, 0x3

    goto :goto_6

    :cond_8
    const-string v7, "qcj6"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    const/4 v7, 0x5

    goto :goto_6

    :cond_9
    const-string v7, "qPfD"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    const/4 v7, 0x4

    goto :goto_6

    :cond_a
    const-string v7, "qPfb"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    const/4 v7, 0x1

    goto :goto_6

    :cond_b
    const-string v7, "qPXe"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    const/4 v7, 0x2

    goto :goto_6

    :cond_c
    const-string v7, "qPXX"

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    const/4 v7, 0x0

    goto :goto_6

    :cond_d
    :goto_5
    const/4 v7, -0x1

    :goto_6
    packed-switch v7, :pswitch_data_0

    :goto_7
    const v8, 0x7f080140

    goto :goto_8

    .line 558
    :pswitch_0
    iget-object v7, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {v7, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v7, v2}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    goto :goto_7

    .line 555
    :pswitch_1
    iget-object v7, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {v7, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v7, v2}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    goto :goto_7

    .line 552
    :pswitch_2
    iget-object v7, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {v7, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v7, v2}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    goto :goto_7

    .line 549
    :pswitch_3
    iget-object v7, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {v7, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v7, v2}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    goto :goto_7

    .line 546
    :pswitch_4
    iget-object v7, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {v7, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v7, v2}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    goto :goto_7

    .line 543
    :pswitch_5
    iget-object v7, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {v7, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v7, v2}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    goto :goto_7

    .line 540
    :pswitch_6
    iget-object v7, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v8, 0x7f080140

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/framework/starlib/control/CheckBoxEx;

    invoke-virtual {v7, v2}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    :goto_8
    add-int/lit8 v6, v6, 0x1

    const v7, 0x7f080140

    const/4 v8, -0x2

    const/4 v10, 0x0

    goto/16 :goto_4

    .line 571
    :cond_e
    iput-boolean v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet:Z

    const-string v3, "AQQkLggGJxw2IQFRVg=="

    .line 577
    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    .line 580
    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 581
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ASwnPBgEMVU="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    .line 583
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f020011

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    .line 584
    :goto_9
    array-length v6, v4

    if-ge v5, v6, :cond_10

    .line 586
    aget-object v6, v4, v5

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_f

    .line 587
    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f08013f

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    .line 588
    invoke-virtual {v3, v5}, Landroid/widget/Spinner;->setSelection(I)V

    .line 589
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PygjOwQYMQsRLRoNVg=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    goto :goto_a

    :cond_f
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    .line 595
    :cond_10
    :goto_a
    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f080155

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/CheckBoxEx;

    .line 596
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    const-string v5, "BTkyBSIbOB0IKkRQ"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_12

    .line 597
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "fQ=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 598
    invoke-virtual {v3, v2}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    goto :goto_b

    :cond_11
    const/4 v1, 0x0

    .line 600
    invoke-virtual {v3, v1}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    .line 605
    :cond_12
    :goto_b
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080157

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 606
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/lineagem/pronew/service/FloatingViewService;->AddPathSettingList(Landroid/widget/Spinner;)V

    .line 607
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->OnComboBoxClick2:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 645
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080026

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    .line 646
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 647
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 654
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    iput-object v2, v1, Lcom/lineagem/pronew/service/FloatingViewService;->Page_FightMapSetting:Landroid/view/View;

    .line 661
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f08054d

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 662
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 663
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f0801a2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 664
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 665
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f0801a6

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 666
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 667
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f0801a4

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 668
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 669
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080120

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 670
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 673
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080171

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 674
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 675
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080173

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 676
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadItemListHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 679
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f0803dc

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 680
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->OpenItemSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 681
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080122

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 682
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->OpenItemSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 683
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f08011c

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 684
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->OpenItemSettingHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 687
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f0800da

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 688
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 690
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f08017d

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 691
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 692
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080189

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 693
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 694
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080183

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 695
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 696
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080178

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 697
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 699
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080164

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 700
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 702
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080129

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 703
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 704
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f08012a

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 705
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 708
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f08015d

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 709
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 710
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080106

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 711
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 712
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080104

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 713
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 714
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080112

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 715
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 716
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080197

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 717
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 719
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f08010f

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 720
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 721
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f08019d

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 722
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 725
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080167

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 726
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadOnOffSkillHandlerHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 728
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f08034e

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 729
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->OnSetMutiPathClick:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 733
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080370

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 734
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->AddTextToTextBoxHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 738
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f080373

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 739
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->ReadObjectHandler:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_13
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public GenerateWeekDayStr(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    const-string p1, ""

    .line 828
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 829
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "YA=="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 831
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    return-object p2
.end method

.method GetDisplayXY(Landroid/view/WindowManager;)Landroid/graphics/Point;
    .locals 1

    .line 321
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 323
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    .line 324
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 325
    invoke-virtual {p1, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    return-object v0
.end method

.method public GetMapListFromMapType(I)[Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 1024
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020015

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1021
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020012

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1018
    :cond_2
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020059

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1015
    :cond_3
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020058

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1012
    :cond_4
    iget-object p1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f02000a

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public GetSaveFightMapSetting()Ljava/lang/String;
    .locals 6

    .line 1152
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1155
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->getSaveAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v1

    .line 1156
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1158
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1160
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 1161
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 1162
    invoke-virtual {p0, v3}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ControlToElementClass(Landroid/view/View;)Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;

    move-result-object v3

    .line 1163
    iget-object v4, v3, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$ElementClass;->Name:Ljava/lang/String;

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 1164
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1169
    :cond_2
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public GetStr(I)Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public PreReadSettingAfterFixedms(Landroid/view/View;I)V
    .locals 3

    .line 842
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    .line 843
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$4;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$4;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;)V

    int-to-long v1, p2

    .line 865
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public ReadFightMapSetting(Ljava/lang/String;)V
    .locals 3

    .line 1041
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1043
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1045
    new-instance v1, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$6;

    invoke-direct {v1, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$6;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;)V

    invoke-virtual {v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$6;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 1047
    :try_start_0
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v2, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 1052
    :goto_0
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->getAllChildren(Landroid/view/View;)Ljava/util/ArrayList;

    move-result-object v1

    .line 1053
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p1, :cond_1

    .line 1057
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 1058
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 1059
    invoke-direct {p0, v2, p1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ReadSetting(Landroid/view/View;Ljava/util/List;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public ReadSettingAfterFixedms(Landroid/view/View;I)V
    .locals 3

    .line 930
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    .line 931
    new-instance v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap$5;-><init>(Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;)V

    int-to-long v1, p2

    .line 1005
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public Reset掛機地圖List()V
    .locals 7

    .line 788
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f08013f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 790
    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->GetMapListFromMapType(I)[Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f08013e

    if-eqz v1, :cond_0

    .line 792
    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    invoke-virtual {p0, v3, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->SetArrayToSpinner(Landroid/widget/Spinner;[Ljava/lang/String;)V

    .line 797
    :cond_0
    iget-boolean v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet:Z

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 798
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget v4, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    const-string v4, "BTkyBSIbOB0IKkY="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 799
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ASwnJgAZMVlUeQ=="

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    .line 800
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ASwnJAgHICsKKRcMKQYWSVVVRmIpITILFREwIREhGDMEGgcTW19cGWVw"

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    .line 801
    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->GetMapListFromMapType(I)[Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2

    const/4 v5, 0x0

    .line 803
    :goto_0
    array-length v6, v4

    if-ge v5, v6, :cond_2

    .line 805
    aget-object v6, v4, v5

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 806
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ASwnJgAZMVpY"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    .line 807
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    .line 808
    invoke-virtual {v1, v5}, Landroid/widget/Spinner;->setSelection(I)V

    .line 810
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Pz0+Bg8RJkYCIQEwDgULBEZVVng4KDpASFogBzYwBwoFDkZODw=="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 818
    :cond_2
    :goto_1
    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pdTHjvj2sfTVo+7A"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v2, 0x7f08019f

    if-nez v1, :cond_4

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "qdLZjcHVsfTVo+7A"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_2

    .line 821
    :cond_3
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    .line 819
    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_3
    return-void
.end method

.method public Reset限時地監掛機地圖List()V
    .locals 7

    .line 750
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f08013e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/SpinnerEx;

    const-string v1, "HigkDRWdzfiD3feG99mJ/JHWvKqq5MiN/cSx9PMIHBAf"

    .line 751
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    .line 753
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ASwnJAgHICsKKRcMKQYWSVVVRmIpITILFREwIREhGEtCRxoIYURAWCIqf0Fc"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    .line 755
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->GetArrayListByDungeonName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 759
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v2, 0x7f08019f

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    invoke-virtual {p0, v1, v0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->SetArrayToSpinner(Landroid/widget/Spinner;[Ljava/lang/String;)V

    .line 762
    iget-boolean v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet2:Z

    if-eqz v1, :cond_2

    const-string v1, "ASwnJgAZMVU="

    .line 763
    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    .line 764
    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget v4, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    const-string v4, "BTkyBSIbOB0IKkRS"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    .line 765
    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    iget v6, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->nowPos:I

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 766
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 768
    :goto_0
    array-length v4, v0

    if-ge v1, v4, :cond_1

    .line 769
    aget-object v4, v0, v1

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 770
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ASwnJgAZMVtY"

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    .line 771
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    .line 772
    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 773
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ASwnJgAZMVxY"

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->TracePrint(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 782
    :cond_1
    :goto_1
    iput-boolean v5, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->IsFirstSet2:Z

    :cond_2
    return-void
.end method

.method public SetArrayToSpinner(Landroid/widget/Spinner;[Ljava/lang/String;)V
    .locals 3

    .line 1033
    new-instance v0, Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    const v2, 0x7f0a0055

    invoke-direct {v0, v1, v2, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 1034
    invoke-virtual {v0, v2}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 1036
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method public Split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 309
    invoke-static {p1, p2}, Lorg/apache/commons/lang3/StringUtils;->splitByWholeSeparatorPreserveAllTokens(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public TracePrint(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public TransferSetting()V
    .locals 5

    .line 872
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v1, 0x7f08013d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/framework/starlib/control/CheckBoxEx;

    .line 873
    invoke-virtual {v0}, Lcom/framework/starlib/control/CheckBoxEx;->isChecked()Z

    move-result v1

    if-nez v1, :cond_0

    .line 875
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020013

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 877
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v3, 0x7f08017c

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 878
    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f08017f

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 879
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 881
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v3, 0x7f080188

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 882
    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f08018b

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 883
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 885
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v3, 0x7f080182

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 886
    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f080185

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 887
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 891
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020029

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 892
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v3, 0x7f080177

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 893
    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f080179

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 894
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 897
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f02002c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 899
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v3, 0x7f080163

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 900
    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f080162

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 901
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 904
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f02000c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 905
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v3, 0x7f08015c

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 906
    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f08015b

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 907
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 909
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v3, 0x7f080105

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 910
    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f080107

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 911
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 913
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v3, 0x7f080103

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 914
    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f080108

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 915
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    .line 917
    iget-object v1, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Thiscontext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f02000b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 918
    iget-object v2, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v3, 0x7f080111

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/framework/starlib/control/EditTextEx;

    .line 919
    iget-object v3, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->Page_FightMapSetting:Landroid/view/View;

    const v4, 0x7f080110

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/framework/starlib/control/SpinnerEx;

    .line 920
    invoke-virtual {v3}, Lcom/framework/starlib/control/SpinnerEx;->getSelectedItemPosition()I

    move-result v3

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Lcom/framework/starlib/control/EditTextEx;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    .line 922
    invoke-virtual {v0, v1}, Lcom/framework/starlib/control/CheckBoxEx;->setChecked(Z)V

    :cond_0
    return-void
.end method

.method public UBOUND([Ljava/lang/Object;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 316
    :cond_0
    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public WaitYesNoMsgBox(Ljava/lang/String;Z)Z
    .locals 1

    .line 1391
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->ThisFloating:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {v0, p1, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->WaitYesNoMsgBox(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public getCount()I
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 120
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
    .locals 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 140
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mLayInf:Landroid/view/LayoutInflater;

    const v3, 0x7f0a0025

    const/4 v4, 0x0

    move-object/from16 v5, p3

    invoke-virtual {v2, v3, v5, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0800f5

    .line 142
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    const v5, 0x7f0800f4

    .line 143
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Button;

    const v6, 0x7f0800f6

    .line 144
    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Button;

    const v7, 0x7f0800df

    .line 146
    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/CheckBox;

    const v8, 0x7f0800e4

    .line 147
    invoke-virtual {v2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    const v9, 0x7f0800e5

    .line 148
    invoke-virtual {v2, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    const v10, 0x7f0800e6

    .line 149
    invoke-virtual {v2, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    const v11, 0x7f0800e7

    .line 150
    invoke-virtual {v2, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    const v12, 0x7f0800e8

    .line 151
    invoke-virtual {v2, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/EditText;

    const v13, 0x7f0800e9

    .line 152
    invoke-virtual {v2, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    const v14, 0x7f0800ea

    .line 153
    invoke-virtual {v2, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/TextView;

    const v15, 0x7f0800e0

    .line 154
    invoke-virtual {v2, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v15

    check-cast v15, Landroid/widget/TextView;

    const v15, 0x7f0800e1

    .line 155
    invoke-virtual {v2, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v15

    check-cast v15, Landroid/widget/TextView;

    const v15, 0x7f0800e2

    .line 156
    invoke-virtual {v2, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v15

    check-cast v15, Landroid/widget/TextView;

    const v4, 0x7f0800e3

    .line 157
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    move-object/from16 p3, v2

    .line 162
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v16, "BTkyBSIbOB0IKkQ="

    move-object/from16 v17, v6

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v6, "fQ=="

    if-eqz v2, :cond_2

    .line 163
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    move-object/from16 v18, v3

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    .line 164
    invoke-virtual {v7, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_0

    .line 165
    :cond_0
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static/range {v16 .. v16}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "YXw="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x4

    .line 166
    invoke-virtual {v7, v2}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 168
    invoke-virtual {v7, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_0

    :cond_2
    move-object/from16 v18, v3

    .line 172
    :goto_0
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v3, "BTkyBSIbOB0IKkc="

    move-object/from16 p2, v5

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 173
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    :cond_3
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v5, "BTkyBSIbOB0IKkY="

    move-object/from16 v16, v8

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 176
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    const-string v2, "fA=="

    .line 179
    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 182
    iget-object v8, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map;

    const-string v19, "BTkyBSIbOB0IKkRR"

    move-object/from16 v20, v2

    invoke-static/range {v19 .. v19}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v8, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v8, ""

    if-eqz v2, :cond_5

    .line 183
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    move-object/from16 v21, v9

    invoke-static/range {v19 .. v19}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 184
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static/range {v19 .. v19}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_5
    move-object/from16 v21, v9

    move-object v2, v8

    .line 188
    :goto_1
    iget-object v9, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v9, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map;

    const-string v15, "BTkyBSIbOB0IKkRQ"

    move-object/from16 v19, v7

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v9, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_6

    .line 189
    iget-object v7, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 190
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-static {v15}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_6
    move-object/from16 v4, v20

    .line 193
    :goto_2
    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 194
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "RqXgx4TKxVI="

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_7
    move-object v2, v8

    .line 199
    :goto_3
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_a

    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_a

    .line 200
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    const-string v6, "BTkyBSIbOB0IKkRS"

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const-string v7, "ZUc="

    const-string v9, "ZA=="

    if-eqz v4, :cond_9

    .line 201
    iget-object v4, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v4, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    .line 202
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v8, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "YQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_4

    .line 204
    :cond_8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 207
    :cond_9
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v9}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    :cond_a
    :goto_4
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v3, "BTkyBSIbOB0IKkE="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_b

    .line 215
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    :cond_b
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v4, "BTkyBSIbOB0IKkA="

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_c

    .line 220
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 223
    :cond_c
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v5, "BTkyBSIbOB0IKkRT"

    if-eqz v2, :cond_e

    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_e

    .line 224
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v6, "bGB3"

    if-eqz v2, :cond_d

    .line 225
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v7, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "RmWx8P6SyPdf"

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "ZQ=="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 227
    :cond_d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v7, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-static {v4}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 235
    :cond_e
    :goto_5
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const-string v3, "BTkyBSIbOB0IKkI="

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_f

    .line 236
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 239
    :cond_f
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_10

    .line 240
    iget-object v2, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->mItemList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v5}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 245
    :cond_10
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v7, v19

    invoke-virtual {v7, v2}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 246
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v5, p2

    invoke-virtual {v5, v2}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 247
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v8, v16

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 248
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v9, v21

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 249
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 250
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 251
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 252
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 253
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v3, v18

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 254
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v6, v17

    invoke-virtual {v6, v1}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 256
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->upButtonClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v3, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 257
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->myButtonClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v5, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 259
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->myCheckBoxClickListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v7, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 260
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->myDoubleClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->myDoubleClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 262
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->myDoubleClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 263
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->myDoubleClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 264
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->myDoubleClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 265
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->myDoubleClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 267
    iget-object v1, v0, Lcom/lineagem/pronew/listviewadapter/mListAdapter_FightMap;->myDeleteClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v6, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p3
.end method
