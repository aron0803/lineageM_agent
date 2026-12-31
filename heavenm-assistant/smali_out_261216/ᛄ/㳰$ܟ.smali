.class public Lᛄ/㳰$ܟ;
.super L㦤/ⵢ;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᛄ/㳰;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u071f"
.end annotation


# instance fields
.field public final ⵢ:L䋾/ढ;

.field public final 䀂:Z

.field public final 䊑:L䋾/ᙝ;


# direct methods
.method public constructor <init>(L䋾/ढ;L䋾/ᙝ;)V
    .registers 4

    .line 1
    invoke-virtual {p1}, L䋾/ढ;->䊑()L䋾/Ȿ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-direct {p0, v0}, L㦤/ⵢ;-><init>(L䋾/Ȿ;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1}, L䋾/ढ;->ढ()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_18

    .line 13
    .line 14
    iput-object p1, p0, Lᛄ/㳰$ܟ;->ⵢ:L䋾/ढ;

    .line 15
    .line 16
    invoke-static {p1}, Lᛄ/㳰;->㒗(L䋾/ढ;)Z

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    iput-boolean p1, p0, Lᛄ/㳰$ܟ;->䀂:Z

    .line 21
    .line 22
    iput-object p2, p0, Lᛄ/㳰$ܟ;->䊑:L䋾/ᙝ;

    .line 23
    .line 24
    return-void

    .line 25
    :cond_18
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 26
    .line 27
    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 28
    .line 29
    .line 30
    throw p1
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


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_4

    .line 3
    .line 4
    return v0

    .line 5
    :cond_4
    instance-of v1, p1, Lᛄ/㳰$ܟ;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v1, :cond_20

    .line 9
    .line 10
    check-cast p1, Lᛄ/㳰$ܟ;

    .line 11
    .line 12
    iget-object v1, p0, Lᛄ/㳰$ܟ;->ⵢ:L䋾/ढ;

    .line 13
    .line 14
    iget-object v3, p1, Lᛄ/㳰$ܟ;->ⵢ:L䋾/ढ;

    .line 15
    .line 16
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    if-eqz v1, :cond_20

    .line 21
    .line 22
    iget-object v1, p0, Lᛄ/㳰$ܟ;->䊑:L䋾/ᙝ;

    .line 23
    .line 24
    iget-object p1, p1, Lᛄ/㳰$ܟ;->䊑:L䋾/ᙝ;

    .line 25
    .line 26
    invoke-virtual {v1, p1}, L䋾/ᙝ;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    if-eqz p1, :cond_20

    .line 31
    .line 32
    return v0

    .line 33
    :cond_20
    return v2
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

.method public hashCode()I
    .registers 3

    .line 1
    iget-object v0, p0, Lᛄ/㳰$ܟ;->ⵢ:L䋾/ढ;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object v1, p0, Lᛄ/㳰$ܟ;->䊑:L䋾/ᙝ;

    .line 8
    .line 9
    invoke-virtual {v1}, L䋾/ᙝ;->hashCode()I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    xor-int/2addr v0, v1

    .line 14
    return v0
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

.method public ҝ()J
    .registers 3

    .line 1
    iget-object v0, p0, Lᛄ/㳰$ܟ;->ⵢ:L䋾/ढ;

    .line 2
    .line 3
    invoke-virtual {v0}, L䋾/ढ;->ҝ()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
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

.method public final ڃ(J)I
    .registers 10

    .line 1
    iget-object v0, p0, Lᛄ/㳰$ܟ;->䊑:L䋾/ᙝ;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, L䋾/ᙝ;->㳰(J)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    int-to-long v1, v0

    .line 8
    add-long v3, p1, v1

    .line 9
    .line 10
    xor-long/2addr v3, p1

    .line 11
    const-wide/16 v5, 0x0

    .line 12
    .line 13
    cmp-long v3, v3, v5

    .line 14
    .line 15
    if-gez v3, :cond_1e

    .line 16
    .line 17
    xor-long/2addr p1, v1

    .line 18
    cmp-long p1, p1, v5

    .line 19
    .line 20
    if-gez p1, :cond_16

    .line 21
    .line 22
    goto :goto_1e

    .line 23
    :cond_16
    new-instance p1, Ljava/lang/ArithmeticException;

    .line 24
    .line 25
    const-string p2, "Adding time zone offset caused overflow"

    .line 26
    .line 27
    invoke-direct {p1, p2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    throw p1

    .line 31
    :cond_1e
    :goto_1e
    return v0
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

.method public ܟ(JI)J
    .registers 8

    .line 1
    invoke-virtual {p0, p1, p2}, Lᛄ/㳰$ܟ;->ڃ(J)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Lᛄ/㳰$ܟ;->ⵢ:L䋾/ढ;

    .line 6
    .line 7
    int-to-long v2, v0

    .line 8
    add-long/2addr p1, v2

    .line 9
    invoke-virtual {v1, p1, p2, p3}, L䋾/ढ;->ܟ(JI)J

    .line 10
    .line 11
    .line 12
    move-result-wide p1

    .line 13
    iget-boolean p3, p0, Lᛄ/㳰$ܟ;->䀂:Z

    .line 14
    .line 15
    if-eqz p3, :cond_11

    .line 16
    .line 17
    goto :goto_15

    .line 18
    :cond_11
    invoke-virtual {p0, p1, p2}, Lᛄ/㳰$ܟ;->ॷ(J)I

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    :goto_15
    int-to-long v0, v0

    .line 23
    sub-long/2addr p1, v0

    .line 24
    return-wide p1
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

.method public final ॷ(J)I
    .registers 10

    .line 1
    iget-object v0, p0, Lᛄ/㳰$ܟ;->䊑:L䋾/ᙝ;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, L䋾/ᙝ;->ي(J)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    int-to-long v1, v0

    .line 8
    sub-long v3, p1, v1

    .line 9
    .line 10
    xor-long/2addr v3, p1

    .line 11
    const-wide/16 v5, 0x0

    .line 12
    .line 13
    cmp-long v3, v3, v5

    .line 14
    .line 15
    if-gez v3, :cond_1e

    .line 16
    .line 17
    xor-long/2addr p1, v1

    .line 18
    cmp-long p1, p1, v5

    .line 19
    .line 20
    if-ltz p1, :cond_16

    .line 21
    .line 22
    goto :goto_1e

    .line 23
    :cond_16
    new-instance p1, Ljava/lang/ArithmeticException;

    .line 24
    .line 25
    const-string p2, "Subtracting time zone offset caused overflow"

    .line 26
    .line 27
    invoke-direct {p1, p2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    throw p1

    .line 31
    :cond_1e
    :goto_1e
    return v0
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

.method public ᙝ()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Lᛄ/㳰$ܟ;->䀂:Z

    .line 2
    .line 3
    if-eqz v0, :cond_b

    .line 4
    .line 5
    iget-object v0, p0, Lᛄ/㳰$ܟ;->ⵢ:L䋾/ढ;

    .line 6
    .line 7
    invoke-virtual {v0}, L䋾/ढ;->ᙝ()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    return v0

    .line 12
    :cond_b
    iget-object v0, p0, Lᛄ/㳰$ܟ;->ⵢ:L䋾/ढ;

    .line 13
    .line 14
    invoke-virtual {v0}, L䋾/ढ;->ᙝ()Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_1d

    .line 19
    .line 20
    iget-object v0, p0, Lᛄ/㳰$ܟ;->䊑:L䋾/ᙝ;

    .line 21
    .line 22
    invoke-virtual {v0}, L䋾/ᙝ;->ᮄ()Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_1d

    .line 27
    .line 28
    const/4 v0, 0x1

    .line 29
    return v0

    .line 30
    :cond_1d
    const/4 v0, 0x0

    .line 31
    return v0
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

.method public 䀂(JJ)J
    .registers 9

    .line 1
    invoke-virtual {p0, p1, p2}, Lᛄ/㳰$ܟ;->ڃ(J)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Lᛄ/㳰$ܟ;->ⵢ:L䋾/ढ;

    .line 6
    .line 7
    int-to-long v2, v0

    .line 8
    add-long/2addr p1, v2

    .line 9
    invoke-virtual {v1, p1, p2, p3, p4}, L䋾/ढ;->䀂(JJ)J

    .line 10
    .line 11
    .line 12
    move-result-wide p1

    .line 13
    iget-boolean p3, p0, Lᛄ/㳰$ܟ;->䀂:Z

    .line 14
    .line 15
    if-eqz p3, :cond_11

    .line 16
    .line 17
    goto :goto_15

    .line 18
    :cond_11
    invoke-virtual {p0, p1, p2}, Lᛄ/㳰$ܟ;->ॷ(J)I

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    :goto_15
    int-to-long p3, v0

    .line 23
    sub-long/2addr p1, p3

    .line 24
    return-wide p1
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
