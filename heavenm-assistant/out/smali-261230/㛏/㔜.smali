.class public L㛏/㔜;
.super L㛏/ᥤ;
.source "SourceFile"


# instance fields
.field public final ᓤ:I

.field public final ᥤ:I

.field public final 㔜:Lṙ/䋟;

.field public final 䅓:Lṙ/䋟;

.field public final 䋟:I


# direct methods
.method public constructor <init>(Lṙ/ࠀ;Lṙ/ᥤ;I)V
    .registers 5

    .line 1
    invoke-virtual {p1}, Lṙ/ࠀ;->㭋()Lṙ/䋟;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2, p3}, L㛏/㔜;-><init>(Lṙ/ࠀ;Lṙ/䋟;Lṙ/ᥤ;I)V

    return-void
.end method

.method public constructor <init>(Lṙ/ࠀ;Lṙ/䋟;Lṙ/ᥤ;I)V
    .registers 7

    .line 2
    invoke-direct {p0, p1, p3}, L㛏/ᥤ;-><init>(Lṙ/ࠀ;Lṙ/ᥤ;)V

    const/4 v0, 0x2

    if-lt p4, v0, :cond_3e

    .line 3
    invoke-virtual {p1}, Lṙ/ࠀ;->㪷()Lṙ/䋟;

    move-result-object v0

    if-nez v0, :cond_10

    const/4 p3, 0x0

    .line 4
    iput-object p3, p0, L㛏/㔜;->䅓:Lṙ/䋟;

    goto :goto_1b

    .line 5
    :cond_10
    new-instance v1, L㛏/㭋;

    .line 6
    invoke-virtual {p3}, Lṙ/ᥤ;->䋟()Lṙ/㪷;

    move-result-object p3

    invoke-direct {v1, v0, p3, p4}, L㛏/㭋;-><init>(Lṙ/䋟;Lṙ/㪷;I)V

    iput-object v1, p0, L㛏/㔜;->䅓:Lṙ/䋟;

    .line 7
    :goto_1b
    iput-object p2, p0, L㛏/㔜;->㔜:Lṙ/䋟;

    .line 8
    iput p4, p0, L㛏/㔜;->ᥤ:I

    .line 9
    invoke-virtual {p1}, Lṙ/ࠀ;->ಏ()I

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
    invoke-virtual {p1}, Lṙ/ࠀ;->䋆()I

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
    iput p2, p0, L㛏/㔜;->ᓤ:I

    .line 14
    iput p1, p0, L㛏/㔜;->䋟:I

    return-void

    .line 15
    :cond_3e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "The divisor must be at least 2"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public ࠂ(J)J
    .registers 5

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
    move-result-wide v0

    .line 9
    invoke-virtual {p0, v0, v1}, L㛏/㔜;->㟽(J)I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    invoke-virtual {p0, p1, p2, v0}, L㛏/㔜;->㔕(JI)J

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

.method public ಏ()I
    .registers 2

    .line 1
    iget v0, p0, L㛏/㔜;->ᓤ:I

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

.method public final ᗝ(I)I
    .registers 4

    .line 1
    if-ltz p1, :cond_6

    .line 2
    .line 3
    iget v0, p0, L㛏/㔜;->ᥤ:I

    .line 4
    .line 5
    rem-int/2addr p1, v0

    .line 6
    return p1

    .line 7
    :cond_6
    iget v0, p0, L㛏/㔜;->ᥤ:I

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

.method public え(JI)J
    .registers 6

    .line 1
    invoke-virtual {p0}, L㛏/ᥤ;->ᔗ()Lṙ/ࠀ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget v1, p0, L㛏/㔜;->ᥤ:I

    .line 6
    .line 7
    mul-int/2addr p3, v1

    .line 8
    invoke-virtual {v0, p1, p2, p3}, Lṙ/ࠀ;->え(JI)J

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

.method public 㔕(JI)J
    .registers 7

    .line 1
    iget v0, p0, L㛏/㔜;->ᓤ:I

    .line 2
    .line 3
    iget v1, p0, L㛏/㔜;->䋟:I

    .line 4
    .line 5
    invoke-static {p0, p3, v0, v1}, L㛏/ᓤ;->ᓤ(Lṙ/ࠀ;III)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, L㛏/ᥤ;->ᔗ()Lṙ/ࠀ;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {v0, p1, p2}, Lṙ/ࠀ;->㟽(J)I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    invoke-virtual {p0, v0}, L㛏/㔜;->ᗝ(I)I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    invoke-virtual {p0}, L㛏/ᥤ;->ᔗ()Lṙ/ࠀ;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    iget v2, p0, L㛏/㔜;->ᥤ:I

    .line 25
    .line 26
    mul-int/2addr p3, v2

    .line 27
    add-int/2addr p3, v0

    .line 28
    invoke-virtual {v1, p1, p2, p3}, Lṙ/ࠀ;->㔕(JI)J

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

.method public 㟽(J)I
    .registers 4

    .line 1
    invoke-virtual {p0}, L㛏/ᥤ;->ᔗ()Lṙ/ࠀ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1, p2}, Lṙ/ࠀ;->㟽(J)I

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-ltz p1, :cond_e

    .line 10
    .line 11
    iget p2, p0, L㛏/㔜;->ᥤ:I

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
    iget p2, p0, L㛏/㔜;->ᥤ:I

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

.method public 㪷()Lṙ/䋟;
    .registers 2

    .line 1
    iget-object v0, p0, L㛏/㔜;->䅓:Lṙ/䋟;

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

.method public 㭋()Lṙ/䋟;
    .registers 2

    .line 1
    iget-object v0, p0, L㛏/㔜;->㔜:Lṙ/䋟;

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    return-object v0

    .line 6
    :cond_5
    invoke-super {p0}, L㛏/ᥤ;->㭋()Lṙ/䋟;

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

.method public 㾪(J)J
    .registers 6

    .line 1
    invoke-virtual {p0}, L㛏/ᥤ;->ᔗ()Lṙ/ࠀ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0, p1, p2}, L㛏/㔜;->㟽(J)I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    iget v2, p0, L㛏/㔜;->ᥤ:I

    .line 10
    .line 11
    mul-int/2addr v1, v2

    .line 12
    invoke-virtual {v0, p1, p2, v1}, Lṙ/ࠀ;->㔕(JI)J

    .line 13
    .line 14
    .line 15
    move-result-wide p1

    .line 16
    invoke-virtual {v0, p1, p2}, Lṙ/ࠀ;->㾪(J)J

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

.method public 䋆()I
    .registers 2

    .line 1
    iget v0, p0, L㛏/㔜;->䋟:I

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
