.class public L䆛/ⷞ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLongClickListener;
.implements Landroid/view/View$OnHoverListener;
.implements Landroid/view/View$OnAttachStateChangeListener;


# static fields
.field public static 㭈:L䆛/ⷞ;

.field public static 㿊:L䆛/ⷞ;


# instance fields
.field public Խ:I

.field public ᜩ:L䆛/㝬;

.field public final ᡋ:Landroid/view/View;

.field public final ⰼ:Ljava/lang/CharSequence;

.field public final ⱍ:Ljava/lang/Runnable;

.field public 㫗:I

.field public final 㷘:I

.field public 䅮:Z

.field public final 䊌:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/view/View;Ljava/lang/CharSequence;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, L䆛/ⷞ$Ⲩ;

    .line 5
    .line 6
    invoke-direct {v0, p0}, L䆛/ⷞ$Ⲩ;-><init>(L䆛/ⷞ;)V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, L䆛/ⷞ;->䊌:Ljava/lang/Runnable;

    .line 10
    .line 11
    new-instance v0, L䆛/ⷞ$ᡋ;

    .line 12
    .line 13
    invoke-direct {v0, p0}, L䆛/ⷞ$ᡋ;-><init>(L䆛/ⷞ;)V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, L䆛/ⷞ;->ⱍ:Ljava/lang/Runnable;

    .line 17
    .line 18
    iput-object p1, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 19
    .line 20
    iput-object p2, p0, L䆛/ⷞ;->ⰼ:Ljava/lang/CharSequence;

    .line 21
    .line 22
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 23
    .line 24
    .line 25
    move-result-object p2

    .line 26
    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    .line 27
    .line 28
    .line 29
    move-result-object p2

    .line 30
    invoke-static {p2}, L㳪/ឡ;->ⰼ(Landroid/view/ViewConfiguration;)I

    .line 31
    .line 32
    .line 33
    move-result p2

    .line 34
    iput p2, p0, L䆛/ⷞ;->㷘:I

    .line 35
    .line 36
    invoke-virtual {p0}, L䆛/ⷞ;->ᡋ()V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    .line 43
    .line 44
    .line 45
    return-void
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

.method public static ⱍ(Landroid/view/View;Ljava/lang/CharSequence;)V
    .registers 4

    .line 1
    sget-object v0, L䆛/ⷞ;->㭈:L䆛/ⷞ;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_c

    .line 5
    .line 6
    iget-object v0, v0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 7
    .line 8
    if-ne v0, p0, :cond_c

    .line 9
    .line 10
    invoke-static {v1}, L䆛/ⷞ;->䊌(L䆛/ⷞ;)V

    .line 11
    .line 12
    .line 13
    :cond_c
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_28

    .line 18
    .line 19
    sget-object p1, L䆛/ⷞ;->㿊:L䆛/ⷞ;

    .line 20
    .line 21
    if-eqz p1, :cond_1d

    .line 22
    .line 23
    iget-object v0, p1, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 24
    .line 25
    if-ne v0, p0, :cond_1d

    .line 26
    .line 27
    invoke-virtual {p1}, L䆛/ⷞ;->ⰼ()V

    .line 28
    .line 29
    .line 30
    :cond_1d
    invoke-virtual {p0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 31
    .line 32
    .line 33
    const/4 p1, 0x0

    .line 34
    invoke-virtual {p0, p1}, Landroid/view/View;->setLongClickable(Z)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0, v1}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :cond_28
    new-instance v0, L䆛/ⷞ;

    .line 42
    .line 43
    invoke-direct {v0, p0, p1}, L䆛/ⷞ;-><init>(Landroid/view/View;Ljava/lang/CharSequence;)V

    .line 44
    .line 45
    .line 46
    return-void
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

.method public static 䊌(L䆛/ⷞ;)V
    .registers 2

    .line 1
    sget-object v0, L䆛/ⷞ;->㭈:L䆛/ⷞ;

    .line 2
    .line 3
    if-eqz v0, :cond_7

    .line 4
    .line 5
    invoke-virtual {v0}, L䆛/ⷞ;->Ⲩ()V

    .line 6
    .line 7
    .line 8
    :cond_7
    sput-object p0, L䆛/ⷞ;->㭈:L䆛/ⷞ;

    .line 9
    .line 10
    if-eqz p0, :cond_e

    .line 11
    .line 12
    invoke-virtual {p0}, L䆛/ⷞ;->㷘()V

    .line 13
    .line 14
    .line 15
    :cond_e
    return-void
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
.method public onHover(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 1
    iget-object p1, p0, L䆛/ⷞ;->ᜩ:L䆛/㝬;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    if-eqz p1, :cond_a

    .line 5
    .line 6
    iget-boolean p1, p0, L䆛/ⷞ;->䅮:Z

    .line 7
    .line 8
    if-eqz p1, :cond_a

    .line 9
    .line 10
    return v0

    .line 11
    :cond_a
    iget-object p1, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    const-string v1, "accessibility"

    .line 18
    .line 19
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    check-cast p1, Landroid/view/accessibility/AccessibilityManager;

    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    if-eqz v1, :cond_25

    .line 30
    .line 31
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    if-eqz p1, :cond_25

    .line 36
    .line 37
    return v0

    .line 38
    :cond_25
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    .line 39
    .line 40
    .line 41
    move-result p1

    .line 42
    const/4 v1, 0x7

    .line 43
    if-eq p1, v1, :cond_38

    .line 44
    .line 45
    const/16 p2, 0xa

    .line 46
    .line 47
    if-eq p1, p2, :cond_31

    .line 48
    .line 49
    goto :goto_4d

    .line 50
    :cond_31
    invoke-virtual {p0}, L䆛/ⷞ;->ᡋ()V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0}, L䆛/ⷞ;->ⰼ()V

    .line 54
    .line 55
    .line 56
    goto :goto_4d

    .line 57
    :cond_38
    iget-object p1, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 58
    .line 59
    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    .line 60
    .line 61
    .line 62
    move-result p1

    .line 63
    if-eqz p1, :cond_4d

    .line 64
    .line 65
    iget-object p1, p0, L䆛/ⷞ;->ᜩ:L䆛/㝬;

    .line 66
    .line 67
    if-nez p1, :cond_4d

    .line 68
    .line 69
    invoke-virtual {p0, p2}, L䆛/ⷞ;->Խ(Landroid/view/MotionEvent;)Z

    .line 70
    .line 71
    .line 72
    move-result p1

    .line 73
    if-eqz p1, :cond_4d

    .line 74
    .line 75
    invoke-static {p0}, L䆛/ⷞ;->䊌(L䆛/ⷞ;)V

    .line 76
    .line 77
    .line 78
    :cond_4d
    :goto_4d
    return v0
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

.method public onLongClick(Landroid/view/View;)Z
    .registers 3

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    div-int/lit8 v0, v0, 0x2

    .line 6
    .line 7
    iput v0, p0, L䆛/ⷞ;->㫗:I

    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    div-int/lit8 p1, p1, 0x2

    .line 14
    .line 15
    iput p1, p0, L䆛/ⷞ;->Խ:I

    .line 16
    .line 17
    const/4 p1, 0x1

    .line 18
    invoke-virtual {p0, p1}, L䆛/ⷞ;->㫗(Z)V

    .line 19
    .line 20
    .line 21
    return p1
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

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 1
    return-void
    .line 2
    .line 3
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
    .line 44
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, L䆛/ⷞ;->ⰼ()V

    .line 2
    .line 3
    .line 4
    return-void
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
    .line 44
.end method

.method public final Խ(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    float-to-int v0, v0

    .line 6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    float-to-int p1, p1

    .line 11
    iget v1, p0, L䆛/ⷞ;->㫗:I

    .line 12
    .line 13
    sub-int v1, v0, v1

    .line 14
    .line 15
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    iget v2, p0, L䆛/ⷞ;->㷘:I

    .line 20
    .line 21
    if-gt v1, v2, :cond_24

    .line 22
    .line 23
    iget v1, p0, L䆛/ⷞ;->Խ:I

    .line 24
    .line 25
    sub-int v1, p1, v1

    .line 26
    .line 27
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    iget v2, p0, L䆛/ⷞ;->㷘:I

    .line 32
    .line 33
    if-gt v1, v2, :cond_24

    .line 34
    .line 35
    const/4 p1, 0x0

    .line 36
    return p1

    .line 37
    :cond_24
    iput v0, p0, L䆛/ⷞ;->㫗:I

    .line 38
    .line 39
    iput p1, p0, L䆛/ⷞ;->Խ:I

    .line 40
    .line 41
    const/4 p1, 0x1

    .line 42
    return p1
    .line 43
    .line 44
.end method

.method public final ᡋ()V
    .registers 2

    .line 1
    const v0, 0x7fffffff

    .line 2
    .line 3
    .line 4
    iput v0, p0, L䆛/ⷞ;->㫗:I

    .line 5
    .line 6
    iput v0, p0, L䆛/ⷞ;->Խ:I

    .line 7
    .line 8
    return-void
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

.method public ⰼ()V
    .registers 3

    .line 1
    sget-object v0, L䆛/ⷞ;->㿊:L䆛/ⷞ;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-ne v0, p0, :cond_18

    .line 5
    .line 6
    sput-object v1, L䆛/ⷞ;->㿊:L䆛/ⷞ;

    .line 7
    .line 8
    iget-object v0, p0, L䆛/ⷞ;->ᜩ:L䆛/㝬;

    .line 9
    .line 10
    if-eqz v0, :cond_18

    .line 11
    .line 12
    invoke-virtual {v0}, L䆛/㝬;->ⰼ()V

    .line 13
    .line 14
    .line 15
    iput-object v1, p0, L䆛/ⷞ;->ᜩ:L䆛/㝬;

    .line 16
    .line 17
    invoke-virtual {p0}, L䆛/ⷞ;->ᡋ()V

    .line 18
    .line 19
    .line 20
    iget-object v0, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 21
    .line 22
    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 23
    .line 24
    .line 25
    :cond_18
    sget-object v0, L䆛/ⷞ;->㭈:L䆛/ⷞ;

    .line 26
    .line 27
    if-ne v0, p0, :cond_1f

    .line 28
    .line 29
    invoke-static {v1}, L䆛/ⷞ;->䊌(L䆛/ⷞ;)V

    .line 30
    .line 31
    .line 32
    :cond_1f
    iget-object v0, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 33
    .line 34
    iget-object v1, p0, L䆛/ⷞ;->ⱍ:Ljava/lang/Runnable;

    .line 35
    .line 36
    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 37
    .line 38
    .line 39
    return-void
    .line 40
    .line 41
    .line 42
    .line 43
.end method

.method public final Ⲩ()V
    .registers 3

    .line 1
    iget-object v0, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 2
    .line 3
    iget-object v1, p0, L䆛/ⷞ;->䊌:Ljava/lang/Runnable;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6
    .line 7
    .line 8
    return-void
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

.method public 㫗(Z)V
    .registers 9

    .line 1
    iget-object v0, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 2
    .line 3
    invoke-static {v0}, L㳪/ᨅ;->₪(Landroid/view/View;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    const/4 v0, 0x0

    .line 11
    invoke-static {v0}, L䆛/ⷞ;->䊌(L䆛/ⷞ;)V

    .line 12
    .line 13
    .line 14
    sget-object v0, L䆛/ⷞ;->㿊:L䆛/ⷞ;

    .line 15
    .line 16
    if-eqz v0, :cond_14

    .line 17
    .line 18
    invoke-virtual {v0}, L䆛/ⷞ;->ⰼ()V

    .line 19
    .line 20
    .line 21
    :cond_14
    sput-object p0, L䆛/ⷞ;->㿊:L䆛/ⷞ;

    .line 22
    .line 23
    iput-boolean p1, p0, L䆛/ⷞ;->䅮:Z

    .line 24
    .line 25
    new-instance v1, L䆛/㝬;

    .line 26
    .line 27
    iget-object p1, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 28
    .line 29
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    invoke-direct {v1, p1}, L䆛/㝬;-><init>(Landroid/content/Context;)V

    .line 34
    .line 35
    .line 36
    iput-object v1, p0, L䆛/ⷞ;->ᜩ:L䆛/㝬;

    .line 37
    .line 38
    iget-object v2, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 39
    .line 40
    iget v3, p0, L䆛/ⷞ;->㫗:I

    .line 41
    .line 42
    iget v4, p0, L䆛/ⷞ;->Խ:I

    .line 43
    .line 44
    iget-boolean v5, p0, L䆛/ⷞ;->䅮:Z

    .line 45
    .line 46
    iget-object v6, p0, L䆛/ⷞ;->ⰼ:Ljava/lang/CharSequence;

    .line 47
    .line 48
    invoke-virtual/range {v1 .. v6}, L䆛/㝬;->䊌(Landroid/view/View;IIZLjava/lang/CharSequence;)V

    .line 49
    .line 50
    .line 51
    iget-object p1, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 52
    .line 53
    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 54
    .line 55
    .line 56
    iget-boolean p1, p0, L䆛/ⷞ;->䅮:Z

    .line 57
    .line 58
    if-eqz p1, :cond_3e

    .line 59
    .line 60
    const-wide/16 v0, 0x9c4

    .line 61
    .line 62
    goto :goto_5a

    .line 63
    :cond_3e
    iget-object p1, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 64
    .line 65
    invoke-static {p1}, L㳪/ᨅ;->ᚑ(Landroid/view/View;)I

    .line 66
    .line 67
    .line 68
    move-result p1

    .line 69
    const/4 v0, 0x1

    .line 70
    and-int/2addr p1, v0

    .line 71
    if-ne p1, v0, :cond_52

    .line 72
    .line 73
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    .line 74
    .line 75
    .line 76
    move-result p1

    .line 77
    int-to-long v0, p1

    .line 78
    const-wide/16 v2, 0xbb8

    .line 79
    .line 80
    :goto_4f
    sub-long v0, v2, v0

    .line 81
    .line 82
    goto :goto_5a

    .line 83
    :cond_52
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    .line 84
    .line 85
    .line 86
    move-result p1

    .line 87
    int-to-long v0, p1

    .line 88
    const-wide/16 v2, 0x3a98

    .line 89
    .line 90
    goto :goto_4f

    .line 91
    :goto_5a
    iget-object p1, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 92
    .line 93
    iget-object v2, p0, L䆛/ⷞ;->ⱍ:Ljava/lang/Runnable;

    .line 94
    .line 95
    invoke-virtual {p1, v2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 96
    .line 97
    .line 98
    iget-object p1, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 99
    .line 100
    iget-object v2, p0, L䆛/ⷞ;->ⱍ:Ljava/lang/Runnable;

    .line 101
    .line 102
    invoke-virtual {p1, v2, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 103
    .line 104
    .line 105
    return-void
    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
.end method

.method public final 㷘()V
    .registers 5

    .line 1
    iget-object v0, p0, L䆛/ⷞ;->ᡋ:Landroid/view/View;

    .line 2
    .line 3
    iget-object v1, p0, L䆛/ⷞ;->䊌:Ljava/lang/Runnable;

    .line 4
    .line 5
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    int-to-long v2, v2

    .line 10
    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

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
.end method
