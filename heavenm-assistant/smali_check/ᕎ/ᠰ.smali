.class public Lᕎ/ᠰ;
.super Lᕎ/㷘;
.source "SourceFile"


# instance fields
.field public final ⱍ:L䊋/Խ;

.field public final 㷘:I

.field public final 䊌:L䊋/Խ;


# direct methods
.method public constructor <init>(Lᕎ/ⱍ;)V
    .registers 3

    .line 6
    invoke-virtual {p1}, Lᕎ/ᡋ;->ܓ()L䊋/㷘;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lᕎ/ᠰ;-><init>(Lᕎ/ⱍ;L䊋/㷘;)V

    return-void
.end method

.method public constructor <init>(Lᕎ/ⱍ;L䊋/Խ;L䊋/㷘;)V
    .registers 5

    .line 8
    invoke-virtual {p1}, Lᕎ/㷘;->㙼()L䊋/ⰼ;

    move-result-object v0

    invoke-direct {p0, v0, p3}, Lᕎ/㷘;-><init>(L䊋/ⰼ;L䊋/㷘;)V

    .line 9
    iget p3, p1, Lᕎ/ⱍ;->㷘:I

    iput p3, p0, Lᕎ/ᠰ;->㷘:I

    .line 10
    iput-object p2, p0, Lᕎ/ᠰ;->䊌:L䊋/Խ;

    .line 11
    iget-object p1, p1, Lᕎ/ⱍ;->䊌:L䊋/Խ;

    iput-object p1, p0, Lᕎ/ᠰ;->ⱍ:L䊋/Խ;

    return-void
.end method

.method public constructor <init>(Lᕎ/ⱍ;L䊋/㷘;)V
    .registers 4

    .line 7
    invoke-virtual {p1}, Lᕎ/㷘;->㙼()L䊋/ⰼ;

    move-result-object v0

    invoke-virtual {v0}, L䊋/ⰼ;->ᜩ()L䊋/Խ;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2}, Lᕎ/ᠰ;-><init>(Lᕎ/ⱍ;L䊋/Խ;L䊋/㷘;)V

    return-void
.end method

.method public constructor <init>(L䊋/ⰼ;L䊋/Խ;L䊋/㷘;I)V
    .registers 5

    .line 1
    invoke-direct {p0, p1, p3}, Lᕎ/㷘;-><init>(L䊋/ⰼ;L䊋/㷘;)V

    const/4 p3, 0x2

    if-lt p4, p3, :cond_11

    .line 2
    iput-object p2, p0, Lᕎ/ᠰ;->ⱍ:L䊋/Խ;

    .line 3
    invoke-virtual {p1}, L䊋/ⰼ;->ᜩ()L䊋/Խ;

    move-result-object p1

    iput-object p1, p0, Lᕎ/ᠰ;->䊌:L䊋/Խ;

    .line 4
    iput p4, p0, Lᕎ/ᠰ;->㷘:I

    return-void

    .line 5
    :cond_11
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "The divisor must be at least 2"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public ϖ(JI)J
    .registers 7

    .line 1
    iget v0, p0, Lᕎ/ᠰ;->㷘:I

    .line 2
    .line 3
    add-int/lit8 v0, v0, -0x1

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-static {p0, p3, v1, v0}, Lᕎ/㫗;->㫗(L䊋/ⰼ;III)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Lᕎ/㷘;->㙼()L䊋/ⰼ;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0, p1, p2}, L䊋/ⰼ;->ᡋ(J)I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    invoke-virtual {p0, v0}, Lᕎ/ᠰ;->ᚑ(I)I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    invoke-virtual {p0}, Lᕎ/㷘;->㙼()L䊋/ⰼ;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    iget v2, p0, Lᕎ/ᠰ;->㷘:I

    .line 26
    .line 27
    mul-int/2addr v0, v2

    .line 28
    add-int/2addr v0, p3

    .line 29
    invoke-virtual {v1, p1, p2, v0}, L䊋/ⰼ;->ϖ(JI)J

    .line 30
    .line 31
    .line 32
    move-result-wide p1

    .line 33
    return-wide p1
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

.method public ᔫ()L䊋/Խ;
    .registers 2

    .line 1
    iget-object v0, p0, Lᕎ/ᠰ;->ⱍ:L䊋/Խ;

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

.method public final ᚑ(I)I
    .registers 3

    .line 1
    if-ltz p1, :cond_6

    .line 2
    .line 3
    iget v0, p0, Lᕎ/ᠰ;->㷘:I

    .line 4
    .line 5
    div-int/2addr p1, v0

    .line 6
    return p1

    .line 7
    :cond_6
    add-int/lit8 p1, p1, 0x1

    .line 8
    .line 9
    iget v0, p0, Lᕎ/ᠰ;->㷘:I

    .line 10
    .line 11
    div-int/2addr p1, v0

    .line 12
    add-int/lit8 p1, p1, -0x1

    .line 13
    .line 14
    return p1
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

.method public ᜩ()L䊋/Խ;
    .registers 2

    .line 1
    iget-object v0, p0, Lᕎ/ᠰ;->䊌:L䊋/Խ;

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

.method public ᡋ(J)I
    .registers 4

    .line 1
    invoke-virtual {p0}, Lᕎ/㷘;->㙼()L䊋/ⰼ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, L䊋/ⰼ;->ᡋ(J)I

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-ltz p1, :cond_e

    .line 10
    .line 11
    iget p2, p0, Lᕎ/ᠰ;->㷘:I

    .line 12
    .line 13
    rem-int/2addr p1, p2

    .line 14
    return p1

    .line 15
    :cond_e
    iget p2, p0, Lᕎ/ᠰ;->㷘:I

    .line 16
    .line 17
    add-int/lit8 v0, p2, -0x1

    .line 18
    .line 19
    add-int/lit8 p1, p1, 0x1

    .line 20
    .line 21
    rem-int/2addr p1, p2

    .line 22
    add-int/2addr v0, p1

    .line 23
    return v0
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
    iget v0, p0, Lᕎ/ᠰ;->㷘:I

    .line 2
    .line 3
    add-int/lit8 v0, v0, -0x1

    .line 4
    .line 5
    return v0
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

.method public 䆛()I
    .registers 2

    .line 1
    const/4 v0, 0x0

    .line 2
    return v0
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
.end method
