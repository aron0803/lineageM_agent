.class public L㛏/㥃;
.super L㛏/ᥤ;
.source "SourceFile"


# instance fields
.field public final ᥤ:I

.field public final 㔜:I

.field public final 䅓:I


# direct methods
.method public constructor <init>(Lṙ/ࠀ;I)V
    .registers 10

    if-nez p1, :cond_5

    const/4 v0, 0x0

    :goto_3
    move-object v3, v0

    goto :goto_a

    .line 1
    :cond_5
    invoke-virtual {p1}, Lṙ/ࠀ;->ኑ()Lṙ/ᥤ;

    move-result-object v0

    goto :goto_3

    :goto_a
    const/high16 v5, -0x80000000

    const v6, 0x7fffffff

    move-object v1, p0

    move-object v2, p1

    move v4, p2

    invoke-direct/range {v1 .. v6}, L㛏/㥃;-><init>(Lṙ/ࠀ;Lṙ/ᥤ;III)V

    return-void
.end method

.method public constructor <init>(Lṙ/ࠀ;Lṙ/ᥤ;I)V
    .registers 10

    const/high16 v4, -0x80000000

    const v5, 0x7fffffff

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    .line 2
    invoke-direct/range {v0 .. v5}, L㛏/㥃;-><init>(Lṙ/ࠀ;Lṙ/ᥤ;III)V

    return-void
.end method

.method public constructor <init>(Lṙ/ࠀ;Lṙ/ᥤ;III)V
    .registers 6

    .line 3
    invoke-direct {p0, p1, p2}, L㛏/ᥤ;-><init>(Lṙ/ࠀ;Lṙ/ᥤ;)V

    if-eqz p3, :cond_2a

    .line 4
    iput p3, p0, L㛏/㥃;->ᥤ:I

    .line 5
    invoke-virtual {p1}, Lṙ/ࠀ;->ಏ()I

    move-result p2

    add-int/2addr p2, p3

    if-ge p4, p2, :cond_16

    .line 6
    invoke-virtual {p1}, Lṙ/ࠀ;->ಏ()I

    move-result p2

    add-int/2addr p2, p3

    iput p2, p0, L㛏/㥃;->䅓:I

    goto :goto_18

    .line 7
    :cond_16
    iput p4, p0, L㛏/㥃;->䅓:I

    .line 8
    :goto_18
    invoke-virtual {p1}, Lṙ/ࠀ;->䋆()I

    move-result p2

    add-int/2addr p2, p3

    if-le p5, p2, :cond_27

    .line 9
    invoke-virtual {p1}, Lṙ/ࠀ;->䋆()I

    move-result p1

    add-int/2addr p1, p3

    iput p1, p0, L㛏/㥃;->㔜:I

    return-void

    .line 10
    :cond_27
    iput p5, p0, L㛏/㥃;->㔜:I

    return-void

    .line 11
    :cond_2a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "The offset cannot be zero"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public ԋ(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, L㛏/ᥤ;->ᔗ()Lṙ/ࠀ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, Lṙ/ࠀ;->ԋ(J)J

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

.method public ࠂ(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, L㛏/ᥤ;->ᔗ()Lṙ/ࠀ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, Lṙ/ࠀ;->ࠂ(J)J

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

.method public ಏ()I
    .registers 2

    .line 1
    iget v0, p0, L㛏/㥃;->䅓:I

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

.method public ಯ(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, L㛏/ᥤ;->ᔗ()Lṙ/ࠀ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, Lṙ/ࠀ;->ಯ(J)J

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

.method public ჴ(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, L㛏/ᥤ;->ᔗ()Lṙ/ࠀ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, Lṙ/ࠀ;->ჴ(J)J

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

.method public え(JI)J
    .registers 6

    .line 1
    invoke-super {p0, p1, p2, p3}, L㛏/㟽;->え(JI)J

    .line 2
    .line 3
    .line 4
    move-result-wide p1

    .line 5
    invoke-virtual {p0, p1, p2}, L㛏/㥃;->㟽(J)I

    .line 6
    .line 7
    .line 8
    move-result p3

    .line 9
    iget v0, p0, L㛏/㥃;->䅓:I

    .line 10
    .line 11
    iget v1, p0, L㛏/㥃;->㔜:I

    .line 12
    .line 13
    invoke-static {p0, p3, v0, v1}, L㛏/ᓤ;->ᓤ(Lṙ/ࠀ;III)V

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

.method public 㒄(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, L㛏/ᥤ;->ᔗ()Lṙ/ࠀ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, Lṙ/ࠀ;->㒄(J)J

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

.method public 㔕(JI)J
    .registers 6

    .line 1
    iget v0, p0, L㛏/㥃;->䅓:I

    .line 2
    .line 3
    iget v1, p0, L㛏/㥃;->㔜:I

    .line 4
    .line 5
    invoke-static {p0, p3, v0, v1}, L㛏/ᓤ;->ᓤ(Lṙ/ࠀ;III)V

    .line 6
    .line 7
    .line 8
    iget v0, p0, L㛏/㥃;->ᥤ:I

    .line 9
    .line 10
    sub-int/2addr p3, v0

    .line 11
    invoke-super {p0, p1, p2, p3}, L㛏/ᥤ;->㔕(JI)J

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

.method public 㟽(J)I
    .registers 3

    .line 1
    invoke-super {p0, p1, p2}, L㛏/ᥤ;->㟽(J)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iget p2, p0, L㛏/㥃;->ᥤ:I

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

.method public 㥃()Lṙ/䋟;
    .registers 2

    .line 1
    invoke-virtual {p0}, L㛏/ᥤ;->ᔗ()Lṙ/ࠀ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Lṙ/ࠀ;->㥃()Lṙ/䋟;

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

.method public 㾪(J)J
    .registers 4

    .line 1
    invoke-virtual {p0}, L㛏/ᥤ;->ᔗ()Lṙ/ࠀ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, Lṙ/ࠀ;->㾪(J)J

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

.method public 䀿(J)Z
    .registers 4

    .line 1
    invoke-virtual {p0}, L㛏/ᥤ;->ᔗ()Lṙ/ࠀ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, Lṙ/ࠀ;->䀿(J)Z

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

.method public 䋆()I
    .registers 2

    .line 1
    iget v0, p0, L㛏/㥃;->㔜:I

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
