.class public L㢪/䋟;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        L㢪/䋟$㟽;
    }
.end annotation


# instance fields
.field public ࠀ:F

.field public ᥤ:Z

.field public final え:Landroid/text/TextPaint;

.field public 㔜:L䉷/ᥤ;

.field public final 㟽:L䉷/㔜;

.field public 䅓:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "L\u38aa/\u42df$\u37fd;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(L㢪/䋟$㟽;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/text/TextPaint;

    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, L㢪/䋟;->え:Landroid/text/TextPaint;

    .line 11
    .line 12
    new-instance v0, L㢪/䋟$え;

    .line 13
    .line 14
    invoke-direct {v0, p0}, L㢪/䋟$え;-><init>(L㢪/䋟;)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, L㢪/䋟;->㟽:L䉷/㔜;

    .line 18
    .line 19
    iput-boolean v1, p0, L㢪/䋟;->ᥤ:Z

    .line 20
    .line 21
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 22
    .line 23
    const/4 v1, 0x0

    .line 24
    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    iput-object v0, p0, L㢪/䋟;->䅓:Ljava/lang/ref/WeakReference;

    .line 28
    .line 29
    invoke-virtual {p0, p1}, L㢪/䋟;->ᓤ(L㢪/䋟$㟽;)V

    .line 30
    .line 31
    .line 32
    return-void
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

.method public static synthetic え(L㢪/䋟;Z)Z
    .registers 2

    .line 1
    iput-boolean p1, p0, L㢪/䋟;->ᥤ:Z

    .line 2
    .line 3
    return p1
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

.method public static synthetic 㟽(L㢪/䋟;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 1
    iget-object p0, p0, L㢪/䋟;->䅓:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    return-object p0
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


# virtual methods
.method public final ࠀ(Ljava/lang/CharSequence;)F
    .registers 5

    .line 1
    if-nez p1, :cond_4

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    return p1

    .line 5
    :cond_4
    iget-object v0, p0, L㢪/䋟;->え:Landroid/text/TextPaint;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    invoke-virtual {v0, p1, v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    return p1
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

.method public ᓤ(L㢪/䋟$㟽;)V
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    iput-object v0, p0, L㢪/䋟;->䅓:Ljava/lang/ref/WeakReference;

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
    .line 44
.end method

.method public ᥤ()L䉷/ᥤ;
    .registers 2

    .line 1
    iget-object v0, p0, L㢪/䋟;->㔜:L䉷/ᥤ;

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

.method public 㔜(Ljava/lang/String;)F
    .registers 3

    .line 1
    iget-boolean v0, p0, L㢪/䋟;->ᥤ:Z

    .line 2
    .line 3
    if-nez v0, :cond_7

    .line 4
    .line 5
    iget p1, p0, L㢪/䋟;->ࠀ:F

    .line 6
    .line 7
    return p1

    .line 8
    :cond_7
    invoke-virtual {p0, p1}, L㢪/䋟;->ࠀ(Ljava/lang/CharSequence;)F

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    iput p1, p0, L㢪/䋟;->ࠀ:F

    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    iput-boolean v0, p0, L㢪/䋟;->ᥤ:Z

    .line 16
    .line 17
    return p1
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

.method public 㥃(Landroid/content/Context;)V
    .registers 5

    .line 1
    iget-object v0, p0, L㢪/䋟;->㔜:L䉷/ᥤ;

    .line 2
    .line 3
    iget-object v1, p0, L㢪/䋟;->え:Landroid/text/TextPaint;

    .line 4
    .line 5
    iget-object v2, p0, L㢪/䋟;->㟽:L䉷/㔜;

    .line 6
    .line 7
    invoke-virtual {v0, p1, v1, v2}, L䉷/ᥤ;->㪷(Landroid/content/Context;Landroid/text/TextPaint;L䉷/㔜;)V

    .line 8
    .line 9
    .line 10
    return-void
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

.method public 㪷(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, L㢪/䋟;->ᥤ:Z

    .line 2
    .line 3
    return-void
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

.method public 䅓()Landroid/text/TextPaint;
    .registers 2

    .line 1
    iget-object v0, p0, L㢪/䋟;->え:Landroid/text/TextPaint;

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

.method public 䋟(L䉷/ᥤ;Landroid/content/Context;)V
    .registers 5

    .line 1
    iget-object v0, p0, L㢪/䋟;->㔜:L䉷/ᥤ;

    .line 2
    .line 3
    if-eq v0, p1, :cond_3f

    .line 4
    .line 5
    iput-object p1, p0, L㢪/䋟;->㔜:L䉷/ᥤ;

    .line 6
    .line 7
    if-eqz p1, :cond_2b

    .line 8
    .line 9
    iget-object v0, p0, L㢪/䋟;->え:Landroid/text/TextPaint;

    .line 10
    .line 11
    iget-object v1, p0, L㢪/䋟;->㟽:L䉷/㔜;

    .line 12
    .line 13
    invoke-virtual {p1, p2, v0, v1}, L䉷/ᥤ;->㥃(Landroid/content/Context;Landroid/text/TextPaint;L䉷/㔜;)V

    .line 14
    .line 15
    .line 16
    iget-object v0, p0, L㢪/䋟;->䅓:Ljava/lang/ref/WeakReference;

    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    check-cast v0, L㢪/䋟$㟽;

    .line 23
    .line 24
    if-eqz v0, :cond_21

    .line 25
    .line 26
    iget-object v1, p0, L㢪/䋟;->え:Landroid/text/TextPaint;

    .line 27
    .line 28
    invoke-interface {v0}, L㢪/䋟$㟽;->getState()[I

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    iput-object v0, v1, Landroid/text/TextPaint;->drawableState:[I

    .line 33
    .line 34
    :cond_21
    iget-object v0, p0, L㢪/䋟;->え:Landroid/text/TextPaint;

    .line 35
    .line 36
    iget-object v1, p0, L㢪/䋟;->㟽:L䉷/㔜;

    .line 37
    .line 38
    invoke-virtual {p1, p2, v0, v1}, L䉷/ᥤ;->㪷(Landroid/content/Context;Landroid/text/TextPaint;L䉷/㔜;)V

    .line 39
    .line 40
    .line 41
    const/4 p1, 0x1

    .line 42
    iput-boolean p1, p0, L㢪/䋟;->ᥤ:Z

    .line 43
    .line 44
    :cond_2b
    iget-object p1, p0, L㢪/䋟;->䅓:Ljava/lang/ref/WeakReference;

    .line 45
    .line 46
    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    check-cast p1, L㢪/䋟$㟽;

    .line 51
    .line 52
    if-eqz p1, :cond_3f

    .line 53
    .line 54
    invoke-interface {p1}, L㢪/䋟$㟽;->え()V

    .line 55
    .line 56
    .line 57
    invoke-interface {p1}, L㢪/䋟$㟽;->getState()[I

    .line 58
    .line 59
    .line 60
    move-result-object p2

    .line 61
    invoke-interface {p1, p2}, L㢪/䋟$㟽;->onStateChange([I)Z

    .line 62
    .line 63
    .line 64
    :cond_3f
    return-void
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
