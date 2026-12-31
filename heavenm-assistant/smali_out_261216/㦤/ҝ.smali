.class public L㦤/ҝ;
.super L㦤/䀂;
.source "SourceFile"


# instance fields
.field public final ҝ:L䋾/ढ;

.field public final ढ:I

.field public final ᙝ:I

.field public final 䀂:I

.field public final 䊑:L䋾/ढ;


# direct methods
.method public constructor <init>(L䋾/ⵢ;L䋾/ढ;L䋾/䀂;I)V
    .registers 7

    .line 2
    invoke-direct {p0, p1, p3}, L㦤/䀂;-><init>(L䋾/ⵢ;L䋾/䀂;)V

    const/4 v0, 0x2

    if-lt p4, v0, :cond_3e

    .line 3
    invoke-virtual {p1}, L䋾/ⵢ;->Ȿ()L䋾/ढ;

    move-result-object v0

    if-nez v0, :cond_10

    const/4 p3, 0x0

    .line 4
    iput-object p3, p0, L㦤/ҝ;->䊑:L䋾/ढ;

    goto :goto_1b

    .line 5
    :cond_10
    new-instance v1, L㦤/㣕;

    .line 6
    invoke-virtual {p3}, L䋾/䀂;->ढ()L䋾/Ȿ;

    move-result-object p3

    invoke-direct {v1, v0, p3, p4}, L㦤/㣕;-><init>(L䋾/ढ;L䋾/Ȿ;I)V

    iput-object v1, p0, L㦤/ҝ;->䊑:L䋾/ढ;

    .line 7
    :goto_1b
    iput-object p2, p0, L㦤/ҝ;->ҝ:L䋾/ढ;

    .line 8
    iput p4, p0, L㦤/ҝ;->䀂:I

    .line 9
    invoke-virtual {p1}, L䋾/ⵢ;->ㅌ()I

    move-result p2

    if-ltz p2, :cond_27

    .line 10
    div-int/2addr p2, p4

    goto :goto_2c

    :cond_27
    add-int/lit8 p2, p2, 0x1

    div-int/2addr p2, p4

    add-int/lit8 p2, p2, -0x1

    .line 11
    :goto_2c
    invoke-virtual {p1}, L䋾/ⵢ;->ڃ()I

    move-result p1

    if-ltz p1, :cond_34

    .line 12
    div-int/2addr p1, p4

    goto :goto_39

    :cond_34
    add-int/lit8 p1, p1, 0x1

    div-int/2addr p1, p4

    add-int/lit8 p1, p1, -0x1

    .line 13
    :goto_39
    iput p2, p0, L㦤/ҝ;->ᙝ:I

    .line 14
    iput p1, p0, L㦤/ҝ;->ढ:I

    return-void

    .line 15
    :cond_3e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "The divisor must be at least 2"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(L䋾/ⵢ;L䋾/䀂;I)V
    .registers 5

    .line 1
    invoke-virtual {p1}, L䋾/ⵢ;->㣕()L䋾/ढ;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2, p3}, L㦤/ҝ;-><init>(L䋾/ⵢ;L䋾/ढ;L䋾/䀂;I)V

    return-void
.end method


# virtual methods
.method public ي(J)J
    .registers 5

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
    move-result-wide v0

    .line 9
    invoke-virtual {p0, v0, v1}, L㦤/ҝ;->ܟ(J)I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    invoke-virtual {p0, p1, p2, v0}, L㦤/ҝ;->㣛(JI)J

    .line 14
    .line 15
    .line 16
    move-result-wide p1

    .line 17
    return-wide p1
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
    iget v0, p0, L㦤/ҝ;->ढ:I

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
    .registers 4

    .line 1
    invoke-virtual {p0}, L㦤/䀂;->သ()L䋾/ⵢ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䋾/ⵢ;->ܟ(J)I

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-ltz p1, :cond_e

    .line 10
    .line 11
    iget p2, p0, L㦤/ҝ;->䀂:I

    .line 12
    .line 13
    div-int/2addr p1, p2

    .line 14
    return p1

    .line 15
    :cond_e
    add-int/lit8 p1, p1, 0x1

    .line 16
    .line 17
    iget p2, p0, L㦤/ҝ;->䀂:I

    .line 18
    .line 19
    div-int/2addr p1, p2

    .line 20
    add-int/lit8 p1, p1, -0x1

    .line 21
    .line 22
    return p1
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
    invoke-virtual {p0}, L㦤/䀂;->သ()L䋾/ⵢ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget v1, p0, L㦤/ҝ;->䀂:I

    .line 6
    .line 7
    mul-int/2addr p3, v1

    .line 8
    invoke-virtual {v0, p1, p2, p3}, L䋾/ⵢ;->ᝠ(JI)J

    .line 9
    .line 10
    .line 11
    move-result-wide p1

    .line 12
    return-wide p1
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

.method public ᵋ(J)J
    .registers 6

    .line 1
    invoke-virtual {p0}, L㦤/䀂;->သ()L䋾/ⵢ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0, p1, p2}, L㦤/ҝ;->ܟ(J)I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    iget v2, p0, L㦤/ҝ;->䀂:I

    .line 10
    .line 11
    mul-int/2addr v1, v2

    .line 12
    invoke-virtual {v0, p1, p2, v1}, L䋾/ⵢ;->㣛(JI)J

    .line 13
    .line 14
    .line 15
    move-result-wide p1

    .line 16
    invoke-virtual {v0, p1, p2}, L䋾/ⵢ;->ᵋ(J)J

    .line 17
    .line 18
    .line 19
    move-result-wide p1

    .line 20
    return-wide p1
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

.method public final Ṡ(I)I
    .registers 4

    .line 1
    if-ltz p1, :cond_6

    .line 2
    .line 3
    iget v0, p0, L㦤/ҝ;->䀂:I

    .line 4
    .line 5
    rem-int/2addr p1, v0

    .line 6
    return p1

    .line 7
    :cond_6
    iget v0, p0, L㦤/ҝ;->䀂:I

    .line 8
    .line 9
    add-int/lit8 v1, v0, -0x1

    .line 10
    .line 11
    add-int/lit8 p1, p1, 0x1

    .line 12
    .line 13
    rem-int/2addr p1, v0

    .line 14
    add-int/2addr v1, p1

    .line 15
    return v1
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

.method public Ȿ()L䋾/ढ;
    .registers 2

    .line 1
    iget-object v0, p0, L㦤/ҝ;->䊑:L䋾/ढ;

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

.method public ㅌ()I
    .registers 2

    .line 1
    iget v0, p0, L㦤/ҝ;->ᙝ:I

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

.method public 㣕()L䋾/ढ;
    .registers 2

    .line 1
    iget-object v0, p0, L㦤/ҝ;->ҝ:L䋾/ढ;

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    return-object v0

    .line 6
    :cond_5
    invoke-super {p0}, L㦤/䀂;->㣕()L䋾/ढ;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    return-object v0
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
    .registers 7

    .line 1
    iget v0, p0, L㦤/ҝ;->ᙝ:I

    .line 2
    .line 3
    iget v1, p0, L㦤/ҝ;->ढ:I

    .line 4
    .line 5
    invoke-static {p0, p3, v0, v1}, L㦤/ᙝ;->ᙝ(L䋾/ⵢ;III)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, L㦤/䀂;->သ()L䋾/ⵢ;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {v0, p1, p2}, L䋾/ⵢ;->ܟ(J)I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    invoke-virtual {p0, v0}, L㦤/ҝ;->Ṡ(I)I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    invoke-virtual {p0}, L㦤/䀂;->သ()L䋾/ⵢ;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    iget v2, p0, L㦤/ҝ;->䀂:I

    .line 25
    .line 26
    mul-int/2addr p3, v2

    .line 27
    add-int/2addr p3, v0

    .line 28
    invoke-virtual {v1, p1, p2, p3}, L䋾/ⵢ;->㣛(JI)J

    .line 29
    .line 30
    .line 31
    move-result-wide p1

    .line 32
    return-wide p1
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
