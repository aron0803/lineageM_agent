.class public Landroidx/fragment/app/ڃ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/LayoutInflater$Factory2;


# instance fields
.field public final ܟ:Landroidx/fragment/app/ү;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/ү;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Landroidx/fragment/app/ڃ;->ܟ:Landroidx/fragment/app/ү;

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
.method public onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .registers 11

    .line 2
    const-class v0, Landroidx/fragment/app/ढ;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 3
    new-instance p1, Landroidx/fragment/app/ढ;

    iget-object p2, p0, Landroidx/fragment/app/ڃ;->ܟ:Landroidx/fragment/app/ү;

    invoke-direct {p1, p3, p4, p2}, Landroidx/fragment/app/ढ;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Landroidx/fragment/app/ү;)V

    return-object p1

    .line 4
    :cond_14
    const-string v0, "fragment"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_1e

    return-object v0

    .line 5
    :cond_1e
    const-string p2, "class"

    invoke-interface {p4, v0, p2}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 6
    sget-object v1, LⰙ/ⵢ;->䀂:[I

    invoke-virtual {p3, p4, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v1

    if-nez p2, :cond_32

    .line 7
    sget p2, LⰙ/ⵢ;->䊑:I

    invoke-virtual {v1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 8
    :cond_32
    sget v2, LⰙ/ⵢ;->ҝ:I

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    .line 9
    sget v4, LⰙ/ⵢ;->ᙝ:I

    invoke-virtual {v1, v4}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 10
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz p2, :cond_19e

    .line 11
    invoke-virtual {p3}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-static {v1, p2}, Landroidx/fragment/app/ⵁ;->ܟ(Ljava/lang/ClassLoader;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_50

    goto/16 :goto_19e

    :cond_50
    if-eqz p1, :cond_57

    .line 12
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    goto :goto_58

    :cond_57
    const/4 v1, 0x0

    :goto_58
    if-ne v1, v3, :cond_7d

    if-ne v2, v3, :cond_7d

    if-eqz v4, :cond_5f

    goto :goto_7d

    .line 13
    :cond_5f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p4}, Landroid/util/AttributeSet;->getPositionDescription()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ": Must specify unique android:id, android:tag, or have a parent with an id for "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7d
    :goto_7d
    if-eq v2, v3, :cond_85

    .line 14
    iget-object v0, p0, Landroidx/fragment/app/ڃ;->ܟ:Landroidx/fragment/app/ү;

    invoke-virtual {v0, v2}, Landroidx/fragment/app/ү;->㸞(I)Landroidx/fragment/app/Fragment;

    move-result-object v0

    :cond_85
    if-nez v0, :cond_8f

    if-eqz v4, :cond_8f

    .line 15
    iget-object v0, p0, Landroidx/fragment/app/ڃ;->ܟ:Landroidx/fragment/app/ү;

    invoke-virtual {v0, v4}, Landroidx/fragment/app/ү;->ᬉ(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    :cond_8f
    if-nez v0, :cond_99

    if-eq v1, v3, :cond_99

    .line 16
    iget-object v0, p0, Landroidx/fragment/app/ڃ;->ܟ:Landroidx/fragment/app/ү;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/ү;->㸞(I)Landroidx/fragment/app/Fragment;

    move-result-object v0

    :cond_99
    const/4 v3, 0x2

    const/4 v5, 0x1

    if-nez v0, :cond_e6

    .line 17
    iget-object v0, p0, Landroidx/fragment/app/ڃ;->ܟ:Landroidx/fragment/app/ү;

    invoke-virtual {v0}, Landroidx/fragment/app/ү;->ⶮ()Landroidx/fragment/app/ⵁ;

    move-result-object v0

    .line 18
    invoke-virtual {p3}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p3

    .line 19
    invoke-virtual {v0, p3, p2}, Landroidx/fragment/app/ⵁ;->ᝠ(Ljava/lang/ClassLoader;Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    .line 20
    iput-boolean v5, v0, Landroidx/fragment/app/Fragment;->㣕:Z

    if-eqz v2, :cond_b1

    move p3, v2

    goto :goto_b2

    :cond_b1
    move p3, v1

    .line 21
    :goto_b2
    iput p3, v0, Landroidx/fragment/app/Fragment;->ᮄ:I

    .line 22
    iput v1, v0, Landroidx/fragment/app/Fragment;->ძ:I

    .line 23
    iput-object v4, v0, Landroidx/fragment/app/Fragment;->㣛:Ljava/lang/String;

    .line 24
    iput-boolean v5, v0, Landroidx/fragment/app/Fragment;->㰚:Z

    .line 25
    iget-object p3, p0, Landroidx/fragment/app/ڃ;->ܟ:Landroidx/fragment/app/ү;

    iput-object p3, v0, Landroidx/fragment/app/Fragment;->ي:Landroidx/fragment/app/ү;

    .line 26
    invoke-virtual {p3}, Landroidx/fragment/app/ү;->ᛁ()Landroidx/fragment/app/ॷ;

    move-result-object p3

    iput-object p3, v0, Landroidx/fragment/app/Fragment;->₼:Landroidx/fragment/app/ॷ;

    .line 27
    iget-object p3, p0, Landroidx/fragment/app/ڃ;->ܟ:Landroidx/fragment/app/ү;

    invoke-virtual {p3}, Landroidx/fragment/app/ү;->ᛁ()Landroidx/fragment/app/ॷ;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/fragment/app/ॷ;->ॷ()Landroid/content/Context;

    move-result-object p3

    iget-object v1, v0, Landroidx/fragment/app/Fragment;->ⵢ:Landroid/os/Bundle;

    invoke-virtual {v0, p3, p4, v1}, Landroidx/fragment/app/Fragment;->Ӽ(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/os/Bundle;)V

    .line 28
    iget-object p3, p0, Landroidx/fragment/app/ڃ;->ܟ:Landroidx/fragment/app/ү;

    invoke-virtual {p3, v0}, Landroidx/fragment/app/ү;->ᙝ(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/ي;

    move-result-object p3

    .line 29
    invoke-static {v3}, Landroidx/fragment/app/ү;->ଲ(I)Z

    move-result p4

    if-eqz p4, :cond_117

    .line 30
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 31
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    goto :goto_117

    .line 32
    :cond_e6
    iget-boolean p3, v0, Landroidx/fragment/app/Fragment;->㰚:Z

    if-nez p3, :cond_160

    .line 33
    iput-boolean v5, v0, Landroidx/fragment/app/Fragment;->㰚:Z

    .line 34
    iget-object p3, p0, Landroidx/fragment/app/ڃ;->ܟ:Landroidx/fragment/app/ү;

    iput-object p3, v0, Landroidx/fragment/app/Fragment;->ي:Landroidx/fragment/app/ү;

    .line 35
    invoke-virtual {p3}, Landroidx/fragment/app/ү;->ᛁ()Landroidx/fragment/app/ॷ;

    move-result-object p3

    iput-object p3, v0, Landroidx/fragment/app/Fragment;->₼:Landroidx/fragment/app/ॷ;

    .line 36
    iget-object p3, p0, Landroidx/fragment/app/ڃ;->ܟ:Landroidx/fragment/app/ү;

    invoke-virtual {p3}, Landroidx/fragment/app/ү;->ᛁ()Landroidx/fragment/app/ॷ;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/fragment/app/ॷ;->ॷ()Landroid/content/Context;

    move-result-object p3

    iget-object v1, v0, Landroidx/fragment/app/Fragment;->ⵢ:Landroid/os/Bundle;

    invoke-virtual {v0, p3, p4, v1}, Landroidx/fragment/app/Fragment;->Ӽ(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/os/Bundle;)V

    .line 37
    iget-object p3, p0, Landroidx/fragment/app/ڃ;->ܟ:Landroidx/fragment/app/ү;

    invoke-virtual {p3, v0}, Landroidx/fragment/app/ү;->₼(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/ي;

    move-result-object p3

    .line 38
    invoke-static {v3}, Landroidx/fragment/app/ү;->ଲ(I)Z

    move-result p4

    if-eqz p4, :cond_117

    .line 39
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 40
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 41
    :cond_117
    :goto_117
    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, v0, Landroidx/fragment/app/Fragment;->Ṡ:Landroid/view/ViewGroup;

    .line 42
    invoke-virtual {p3}, Landroidx/fragment/app/ي;->ㅌ()V

    .line 43
    invoke-virtual {p3}, Landroidx/fragment/app/ي;->ⵁ()V

    .line 44
    iget-object p1, v0, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    if-eqz p1, :cond_144

    if-eqz v2, :cond_12a

    .line 45
    invoke-virtual {p1, v2}, Landroid/view/View;->setId(I)V

    .line 46
    :cond_12a
    iget-object p1, v0, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_137

    .line 47
    iget-object p1, v0, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    invoke-virtual {p1, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 48
    :cond_137
    iget-object p1, v0, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    new-instance p2, Landroidx/fragment/app/ڃ$ᝠ;

    invoke-direct {p2, p0, p3}, Landroidx/fragment/app/ڃ$ᝠ;-><init>(Landroidx/fragment/app/ڃ;Landroidx/fragment/app/ي;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 49
    iget-object p1, v0, Landroidx/fragment/app/Fragment;->ㄾ:Landroid/view/View;

    return-object p1

    .line 50
    :cond_144
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Fragment "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " did not create a view."

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 51
    :cond_160
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p4}, Landroid/util/AttributeSet;->getPositionDescription()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ": Duplicate id 0x"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ", tag "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ", or parent id 0x"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " with another fragment for "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_19e
    :goto_19e
    return-object v0
.end method

.method public onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .registers 5

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, v0, p1, p2, p3}, Landroidx/fragment/app/ڃ;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
