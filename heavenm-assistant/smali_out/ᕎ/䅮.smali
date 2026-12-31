.class public Lᕎ/䅮;
.super Lᕎ/㷘;
.source "SourceFile"


# instance fields
.field public final ⱍ:I

.field public final 㷘:I

.field public final 䊌:I


# direct methods
.method public constructor <init>(L䊋/ⰼ;I)V
    .registers 10

    if-nez p1, :cond_5

    const/4 v0, 0x0

    :goto_3
    move-object v3, v0

    goto :goto_a

    .line 1
    :cond_5
    invoke-virtual {p1}, L䊋/ⰼ;->ܓ()L䊋/㷘;

    move-result-object v0

    goto :goto_3

    :goto_a
    const/high16 v5, -0x80000000

    const v6, 0x7fffffff

    move-object v1, p0

    move-object v2, p1

    move v4, p2

    invoke-direct/range {v1 .. v6}, Lᕎ/䅮;-><init>(L䊋/ⰼ;L䊋/㷘;III)V

    return-void
.end method

.method public constructor <init>(L䊋/ⰼ;L䊋/㷘;I)V
    .registers 10

    const/high16 v4, -0x80000000

    const v5, 0x7fffffff

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    .line 2
    invoke-direct/range {v0 .. v5}, Lᕎ/䅮;-><init>(L䊋/ⰼ;L䊋/㷘;III)V

    return-void
.end method

.method public constructor <init>(L䊋/ⰼ;L䊋/㷘;III)V
    .registers 6

    .line 3
    invoke-direct {p0, p1, p2}, Lᕎ/㷘;-><init>(L䊋/ⰼ;L䊋/㷘;)V

    if-eqz p3, :cond_2a

    .line 4
    iput p3, p0, Lᕎ/䅮;->㷘:I

    .line 5
    invoke-virtual {p1}, L䊋/ⰼ;->䆛()I

    move-result p2

    add-int/2addr p2, p3

    if-ge p4, p2, :cond_16

    .line 6
    invoke-virtual {p1}, L䊋/ⰼ;->䆛()I

    move-result p2

    add-int/2addr p2, p3

    iput p2, p0, Lᕎ/䅮;->䊌:I

    goto :goto_18

    .line 7
    :cond_16
    iput p4, p0, Lᕎ/䅮;->䊌:I

    .line 8
    :goto_18
    invoke-virtual {p1}, L䊋/ⰼ;->㿊()I

    move-result p2

    add-int/2addr p2, p3

    if-le p5, p2, :cond_27

    .line 9
    invoke-virtual {p1}, L䊋/ⰼ;->㿊()I

    move-result p1

    add-int/2addr p1, p3

    iput p1, p0, Lᕎ/䅮;->ⱍ:I

    return-void

    .line 10
    :cond_27
    iput p5, p0, Lᕎ/䅮;->ⱍ:I

    return-void

    .line 11
    :cond_2a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "The offset cannot be zero"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public ϖ(JI)J
    .registers 6

    .line 1
    iget v0, p0, Lᕎ/䅮;->䊌:I

    .line 2
    .line 3
    iget v1, p0, Lᕎ/䅮;->ⱍ:I

    .line 4
    .line 5
    invoke-static {p0, p3, v0, v1}, Lᕎ/㫗;->㫗(L䊋/ⰼ;III)V

    .line 6
    .line 7
    .line 8
    iget v0, p0, Lᕎ/䅮;->㷘:I

    .line 9
    .line 10
    sub-int/2addr p3, v0

    .line 11
    invoke-super {p0, p1, p2, p3}, Lᕎ/㷘;->ϖ(JI)J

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

.method public խ(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, Lᕎ/㷘;->㙼()L䊋/ⰼ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䊋/ⰼ;->խ(J)J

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

.method public ᐂ(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, Lᕎ/㷘;->㙼()L䊋/ⰼ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䊋/ⰼ;->ᐂ(J)J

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

.method public ᡋ(J)I
    .registers 3

    .line 1
    invoke-super {p0, p1, p2}, Lᕎ/㷘;->ᡋ(J)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iget p2, p0, Lᕎ/䅮;->㷘:I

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

.method public Ṝ(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, Lᕎ/㷘;->㙼()L䊋/ⰼ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䊋/ⰼ;->Ṝ(J)J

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

.method public ⲏ(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, Lᕎ/㷘;->㙼()L䊋/ⰼ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䊋/ⰼ;->ⲏ(J)J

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

.method public Ⲩ(JI)J
    .registers 6

    .line 1
    invoke-super {p0, p1, p2, p3}, Lᕎ/ᡋ;->Ⲩ(JI)J

    .line 2
    .line 3
    .line 4
    move-result-wide p1

    .line 5
    invoke-virtual {p0, p1, p2}, Lᕎ/䅮;->ᡋ(J)I

    .line 6
    .line 7
    .line 8
    move-result p3

    .line 9
    iget v0, p0, Lᕎ/䅮;->䊌:I

    .line 10
    .line 11
    iget v1, p0, Lᕎ/䅮;->ⱍ:I

    .line 12
    .line 13
    invoke-static {p0, p3, v0, v1}, Lᕎ/㫗;->㫗(L䊋/ⰼ;III)V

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

.method public 㧷(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, Lᕎ/㷘;->㙼()L䊋/ⰼ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䊋/ⰼ;->㧷(J)J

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

.method public 㬸(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, Lᕎ/㷘;->㙼()L䊋/ⰼ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䊋/ⰼ;->㬸(J)J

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

.method public 㿊()I
    .registers 2

    .line 1
    iget v0, p0, Lᕎ/䅮;->ⱍ:I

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

.method public 䅗(J)Z
    .registers 4

    .line 1
    invoke-virtual {p0}, Lᕎ/㷘;->㙼()L䊋/ⰼ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䊋/ⰼ;->䅗(J)Z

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

.method public 䅮()L䊋/Խ;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lᕎ/㷘;->㙼()L䊋/ⰼ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, L䊋/ⰼ;->䅮()L䊋/Խ;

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

.method public 䆛()I
    .registers 2

    .line 1
    iget v0, p0, Lᕎ/䅮;->䊌:I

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
