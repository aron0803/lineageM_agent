.class public L㦤/ⵁ;
.super L㦤/䀂;
.source "SourceFile"


# instance fields
.field public final ҝ:I

.field public final 䀂:I

.field public final 䊑:I


# direct methods
.method public constructor <init>(L䋾/ⵢ;I)V
    .registers 10

    if-nez p1, :cond_5

    const/4 v0, 0x0

    :goto_3
    move-object v3, v0

    goto :goto_a

    .line 1
    :cond_5
    invoke-virtual {p1}, L䋾/ⵢ;->㰚()L䋾/䀂;

    move-result-object v0

    goto :goto_3

    :goto_a
    const/high16 v5, -0x80000000

    const v6, 0x7fffffff

    move-object v1, p0

    move-object v2, p1

    move v4, p2

    invoke-direct/range {v1 .. v6}, L㦤/ⵁ;-><init>(L䋾/ⵢ;L䋾/䀂;III)V

    return-void
.end method

.method public constructor <init>(L䋾/ⵢ;L䋾/䀂;I)V
    .registers 10

    const/high16 v4, -0x80000000

    const v5, 0x7fffffff

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    .line 2
    invoke-direct/range {v0 .. v5}, L㦤/ⵁ;-><init>(L䋾/ⵢ;L䋾/䀂;III)V

    return-void
.end method

.method public constructor <init>(L䋾/ⵢ;L䋾/䀂;III)V
    .registers 6

    .line 3
    invoke-direct {p0, p1, p2}, L㦤/䀂;-><init>(L䋾/ⵢ;L䋾/䀂;)V

    if-eqz p3, :cond_2a

    .line 4
    iput p3, p0, L㦤/ⵁ;->䀂:I

    .line 5
    invoke-virtual {p1}, L䋾/ⵢ;->ㅌ()I

    move-result p2

    add-int/2addr p2, p3

    if-ge p4, p2, :cond_16

    .line 6
    invoke-virtual {p1}, L䋾/ⵢ;->ㅌ()I

    move-result p2

    add-int/2addr p2, p3

    iput p2, p0, L㦤/ⵁ;->䊑:I

    goto :goto_18

    .line 7
    :cond_16
    iput p4, p0, L㦤/ⵁ;->䊑:I

    .line 8
    :goto_18
    invoke-virtual {p1}, L䋾/ⵢ;->ڃ()I

    move-result p2

    add-int/2addr p2, p3

    if-le p5, p2, :cond_27

    .line 9
    invoke-virtual {p1}, L䋾/ⵢ;->ڃ()I

    move-result p1

    add-int/2addr p1, p3

    iput p1, p0, L㦤/ⵁ;->ҝ:I

    return-void

    .line 10
    :cond_27
    iput p5, p0, L㦤/ⵁ;->ҝ:I

    return-void

    .line 11
    :cond_2a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "The offset cannot be zero"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public ي(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, L㦤/䀂;->သ()L䋾/ⵢ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䋾/ⵢ;->ي(J)J

    .line 6
    .line 7
    .line 8
    move-result-wide p1

    .line 9
    return-wide p1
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

.method public ڃ()I
    .registers 2

    .line 1
    iget v0, p0, L㦤/ⵁ;->ҝ:I

    .line 2
    .line 3
    return v0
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

.method public ܟ(J)I
    .registers 3

    .line 1
    invoke-super {p0, p1, p2}, L㦤/䀂;->ܟ(J)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iget p2, p0, L㦤/ⵁ;->䀂:I

    .line 6
    .line 7
    add-int/2addr p1, p2

    .line 8
    return p1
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

.method public ძ(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, L㦤/䀂;->သ()L䋾/ⵢ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䋾/ⵢ;->ძ(J)J

    .line 6
    .line 7
    .line 8
    move-result-wide p1

    .line 9
    return-wide p1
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

.method public ᝠ(JI)J
    .registers 6

    .line 1
    invoke-super {p0, p1, p2, p3}, L㦤/ܟ;->ᝠ(JI)J

    .line 2
    .line 3
    .line 4
    move-result-wide p1

    .line 5
    invoke-virtual {p0, p1, p2}, L㦤/ⵁ;->ܟ(J)I

    .line 6
    .line 7
    .line 8
    move-result p3

    .line 9
    iget v0, p0, L㦤/ⵁ;->䊑:I

    .line 10
    .line 11
    iget v1, p0, L㦤/ⵁ;->ҝ:I

    .line 12
    .line 13
    invoke-static {p0, p3, v0, v1}, L㦤/ᙝ;->ᙝ(L䋾/ⵢ;III)V

    .line 14
    .line 15
    .line 16
    return-wide p1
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

.method public ᢟ(J)Z
    .registers 4

    .line 1
    invoke-virtual {p0}, L㦤/䀂;->သ()L䋾/ⵢ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䋾/ⵢ;->ᢟ(J)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    return p1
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

.method public ᮄ(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, L㦤/䀂;->သ()L䋾/ⵢ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䋾/ⵢ;->ᮄ(J)J

    .line 6
    .line 7
    .line 8
    move-result-wide p1

    .line 9
    return-wide p1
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

.method public ᵋ(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, L㦤/䀂;->သ()L䋾/ⵢ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䋾/ⵢ;->ᵋ(J)J

    .line 6
    .line 7
    .line 8
    move-result-wide p1

    .line 9
    return-wide p1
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

.method public ₼(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, L㦤/䀂;->သ()L䋾/ⵢ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䋾/ⵢ;->₼(J)J

    .line 6
    .line 7
    .line 8
    move-result-wide p1

    .line 9
    return-wide p1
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

.method public ⵁ()L䋾/ढ;
    .registers 2

    .line 1
    invoke-virtual {p0}, L㦤/䀂;->သ()L䋾/ⵢ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, L䋾/ⵢ;->ⵁ()L䋾/ढ;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    return-object v0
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

.method public ㅌ()I
    .registers 2

    .line 1
    iget v0, p0, L㦤/ⵁ;->䊑:I

    .line 2
    .line 3
    return v0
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

.method public 㣛(JI)J
    .registers 6

    .line 1
    iget v0, p0, L㦤/ⵁ;->䊑:I

    .line 2
    .line 3
    iget v1, p0, L㦤/ⵁ;->ҝ:I

    .line 4
    .line 5
    invoke-static {p0, p3, v0, v1}, L㦤/ᙝ;->ᙝ(L䋾/ⵢ;III)V

    .line 6
    .line 7
    .line 8
    iget v0, p0, L㦤/ⵁ;->䀂:I

    .line 9
    .line 10
    sub-int/2addr p3, v0

    .line 11
    invoke-super {p0, p1, p2, p3}, L㦤/䀂;->㣛(JI)J

    .line 12
    .line 13
    .line 14
    move-result-wide p1

    .line 15
    return-wide p1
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

.method public 䈕(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, L㦤/䀂;->သ()L䋾/ⵢ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䋾/ⵢ;->䈕(J)J

    .line 6
    .line 7
    .line 8
    move-result-wide p1

    .line 9
    return-wide p1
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
