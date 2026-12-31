.class public Lcom/lineagem/botv3/view/ExpandableSkillRangeView;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# instance fields
.field public ࠀ:Landroid/database/DataSetObserver;

.field public 㟽:L㫙/䅈;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1, p2}, Lcom/lineagem/botv3/view/ExpandableSkillRangeView;->㟽(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 5
    .line 6
    .line 7
    return-void
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method

.method public static bridge synthetic え(Lcom/lineagem/botv3/view/ExpandableSkillRangeView;)L㫙/䅈;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/lineagem/botv3/view/ExpandableSkillRangeView;->㟽:L㫙/䅈;

    return-object p0
.end method


# virtual methods
.method public getAdapter()Landroid/widget/Adapter;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/lineagem/botv3/view/ExpandableSkillRangeView;->㟽:L㫙/䅈;

    .line 2
    .line 3
    return-object v0
    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method

.method public setAdapter(L㫙/䅈;)V
    .registers 3

    .line 1
    iput-object p1, p0, Lcom/lineagem/botv3/view/ExpandableSkillRangeView;->㟽:L㫙/䅈;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/lineagem/botv3/view/ExpandableSkillRangeView;->ࠀ:Landroid/database/DataSetObserver;

    .line 4
    .line 5
    invoke-virtual {p1, v0}, Landroid/widget/BaseAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 6
    .line 7
    .line 8
    iget-object p1, p0, Lcom/lineagem/botv3/view/ExpandableSkillRangeView;->ࠀ:Landroid/database/DataSetObserver;

    .line 9
    .line 10
    invoke-virtual {p1}, Landroid/database/DataSetObserver;->onChanged()V

    .line 11
    .line 12
    .line 13
    return-void
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method

.method public final 㟽(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 1
    const/4 p1, 0x1

    .line 2
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3
    .line 4
    .line 5
    new-instance p1, Lcom/lineagem/botv3/view/ExpandableSkillRangeView$え;

    .line 6
    .line 7
    invoke-direct {p1, p0}, Lcom/lineagem/botv3/view/ExpandableSkillRangeView$え;-><init>(Lcom/lineagem/botv3/view/ExpandableSkillRangeView;)V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lcom/lineagem/botv3/view/ExpandableSkillRangeView;->ࠀ:Landroid/database/DataSetObserver;

    .line 11
    .line 12
    return-void
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method
