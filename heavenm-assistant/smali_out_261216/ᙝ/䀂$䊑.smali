.class public Lᙝ/䀂$䊑;
.super Lᤑ/Ⴉ;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lᙝ/䀂;->㐬(Lॷ/ܟ$ᝠ;)Lॷ/ܟ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic ᝠ:Lᙝ/䀂;


# direct methods
.method public constructor <init>(Lᙝ/䀂;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lᙝ/䀂$䊑;->ᝠ:Lᙝ/䀂;

    .line 2
    .line 3
    invoke-direct {p0}, Lᤑ/Ⴉ;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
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
    .line 44
.end method


# virtual methods
.method public ܟ(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object p1, p0, Lᙝ/䀂$䊑;->ᝠ:Lᙝ/䀂;

    .line 2
    .line 3
    iget-object p1, p1, Lᙝ/䀂;->ᢟ:Landroidx/appcompat/widget/ActionBarContextView;

    .line 4
    .line 5
    const/high16 v0, 0x3f800000    # 1.0f

    .line 6
    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 8
    .line 9
    .line 10
    iget-object p1, p0, Lᙝ/䀂$䊑;->ᝠ:Lᙝ/䀂;

    .line 11
    .line 12
    iget-object p1, p1, Lᙝ/䀂;->ي:Lᤑ/㩳;

    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    invoke-virtual {p1, v0}, Lᤑ/㩳;->ҝ(Lᤑ/ᯤ;)Lᤑ/㩳;

    .line 16
    .line 17
    .line 18
    iget-object p1, p0, Lᙝ/䀂$䊑;->ᝠ:Lᙝ/䀂;

    .line 19
    .line 20
    iput-object v0, p1, Lᙝ/䀂;->ي:Lᤑ/㩳;

    .line 21
    .line 22
    return-void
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

.method public ⵢ(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object p1, p0, Lᙝ/䀂$䊑;->ᝠ:Lᙝ/䀂;

    .line 2
    .line 3
    iget-object p1, p1, Lᙝ/䀂;->ᢟ:Landroidx/appcompat/widget/ActionBarContextView;

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    .line 7
    .line 8
    .line 9
    iget-object p1, p0, Lᙝ/䀂$䊑;->ᝠ:Lᙝ/䀂;

    .line 10
    .line 11
    iget-object p1, p1, Lᙝ/䀂;->ᢟ:Landroidx/appcompat/widget/ActionBarContextView;

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    instance-of p1, p1, Landroid/view/View;

    .line 18
    .line 19
    if-eqz p1, :cond_21

    .line 20
    .line 21
    iget-object p1, p0, Lᙝ/䀂$䊑;->ᝠ:Lᙝ/䀂;

    .line 22
    .line 23
    iget-object p1, p1, Lᙝ/䀂;->ᢟ:Landroidx/appcompat/widget/ActionBarContextView;

    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    check-cast p1, Landroid/view/View;

    .line 30
    .line 31
    invoke-static {p1}, Lᤑ/ᇥ;->ᬉ(Landroid/view/View;)V

    .line 32
    .line 33
    .line 34
    :cond_21
    return-void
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
