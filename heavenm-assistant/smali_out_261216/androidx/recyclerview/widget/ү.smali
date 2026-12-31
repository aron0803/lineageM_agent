.class public abstract Landroidx/recyclerview/widget/ү;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public ܟ:I

.field public final ᝠ:Landroidx/recyclerview/widget/RecyclerView$㰚;

.field public final ⵢ:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView$㰚;)V
    .registers 3

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x80000000

    .line 3
    iput v0, p0, Landroidx/recyclerview/widget/ү;->ܟ:I

    .line 4
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/ү;->ⵢ:Landroid/graphics/Rect;

    .line 5
    iput-object p1, p0, Landroidx/recyclerview/widget/ү;->ᝠ:Landroidx/recyclerview/widget/RecyclerView$㰚;

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/recyclerview/widget/RecyclerView$㰚;Landroidx/recyclerview/widget/ү$ᝠ;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/ү;-><init>(Landroidx/recyclerview/widget/RecyclerView$㰚;)V

    return-void
.end method

.method public static ܟ(Landroidx/recyclerview/widget/RecyclerView$㰚;I)Landroidx/recyclerview/widget/ү;
    .registers 3

    .line 1
    if-eqz p1, :cond_12

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-ne p1, v0, :cond_a

    .line 5
    .line 6
    invoke-static {p0}, Landroidx/recyclerview/widget/ү;->ⵢ(Landroidx/recyclerview/widget/RecyclerView$㰚;)Landroidx/recyclerview/widget/ү;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0

    .line 11
    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 12
    .line 13
    const-string p1, "invalid orientation"

    .line 14
    .line 15
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    throw p0

    .line 19
    :cond_12
    invoke-static {p0}, Landroidx/recyclerview/widget/ү;->ᝠ(Landroidx/recyclerview/widget/RecyclerView$㰚;)Landroidx/recyclerview/widget/ү;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0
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

.method public static ᝠ(Landroidx/recyclerview/widget/RecyclerView$㰚;)Landroidx/recyclerview/widget/ү;
    .registers 2

    .line 1
    new-instance v0, Landroidx/recyclerview/widget/ү$ᝠ;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/ү$ᝠ;-><init>(Landroidx/recyclerview/widget/RecyclerView$㰚;)V

    .line 4
    .line 5
    .line 6
    return-object v0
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

.method public static ⵢ(Landroidx/recyclerview/widget/RecyclerView$㰚;)Landroidx/recyclerview/widget/ү;
    .registers 2

    .line 1
    new-instance v0, Landroidx/recyclerview/widget/ү$ܟ;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/ү$ܟ;-><init>(Landroidx/recyclerview/widget/RecyclerView$㰚;)V

    .line 4
    .line 5
    .line 6
    return-object v0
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
.method public abstract ҝ(Landroid/view/View;)I
.end method

.method public abstract ү()I
.end method

.method public abstract ڃ()I
.end method

.method public abstract ढ()I
.end method

.method public abstract ॷ()I
.end method

.method public abstract ᙝ(Landroid/view/View;)I
.end method

.method public abstract ᢟ(Landroid/view/View;)I
.end method

.method public abstract ᬈ(I)V
.end method

.method public abstract Ȿ()I
.end method

.method public abstract ⵁ()I
.end method

.method public abstract ㅌ()I
.end method

.method public 㣕()I
    .registers 3

    .line 1
    const/high16 v0, -0x80000000

    .line 2
    .line 3
    iget v1, p0, Landroidx/recyclerview/widget/ү;->ܟ:I

    .line 4
    .line 5
    if-ne v0, v1, :cond_8

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    return v0

    .line 9
    :cond_8
    invoke-virtual {p0}, Landroidx/recyclerview/widget/ү;->ү()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    iget v1, p0, Landroidx/recyclerview/widget/ү;->ܟ:I

    .line 14
    .line 15
    sub-int/2addr v0, v1

    .line 16
    return v0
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

.method public abstract 㰚(Landroid/view/View;)I
.end method

.method public 㳰()V
    .registers 2

    .line 1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/ү;->ү()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iput v0, p0, Landroidx/recyclerview/widget/ү;->ܟ:I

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
.end method

.method public abstract 䀂(Landroid/view/View;)I
.end method

.method public abstract 䊑(Landroid/view/View;)I
.end method
