.class public final L㙵/㛲;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements L㙵/ᥤ;


# instance fields
.field public final ࠀ:L㙵/〇;

.field public ᥤ:Z

.field public final 㟽:L㙵/ࠀ;


# direct methods
.method public constructor <init>(L㙵/〇;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, L㙵/ࠀ;

    .line 5
    .line 6
    invoke-direct {v0}, L㙵/ࠀ;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    .line 10
    .line 11
    if-eqz p1, :cond_f

    .line 12
    .line 13
    iput-object p1, p0, L㙵/㛲;->ࠀ:L㙵/〇;

    .line 14
    .line 15
    return-void

    .line 16
    :cond_f
    new-instance p1, Ljava/lang/NullPointerException;

    .line 17
    .line 18
    const-string v0, "sink == null"

    .line 19
    .line 20
    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    throw p1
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
.method public close()V
    .registers 6

    .line 1
    iget-boolean v0, p0, L㙵/㛲;->ᥤ:Z

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    goto :goto_2a

    .line 6
    :cond_5
    :try_start_5
    iget-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    .line 7
    .line 8
    iget-wide v1, v0, L㙵/ࠀ;->ࠀ:J

    .line 9
    .line 10
    const-wide/16 v3, 0x0

    .line 11
    .line 12
    cmp-long v3, v1, v3

    .line 13
    .line 14
    if-lez v3, :cond_17

    .line 15
    .line 16
    iget-object v3, p0, L㙵/㛲;->ࠀ:L㙵/〇;

    .line 17
    .line 18
    invoke-interface {v3, v0, v1, v2}, L㙵/〇;->ኑ(L㙵/ࠀ;J)V
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_15

    .line 19
    .line 20
    .line 21
    goto :goto_17

    .line 22
    :catchall_15
    move-exception v0

    .line 23
    goto :goto_18

    .line 24
    :cond_17
    :goto_17
    const/4 v0, 0x0

    .line 25
    :goto_18
    :try_start_18
    iget-object v1, p0, L㙵/㛲;->ࠀ:L㙵/〇;

    .line 26
    .line 27
    invoke-interface {v1}, L㙵/〇;->close()V
    :try_end_1d
    .catchall {:try_start_18 .. :try_end_1d} :catchall_1e

    .line 28
    .line 29
    .line 30
    goto :goto_22

    .line 31
    :catchall_1e
    move-exception v1

    .line 32
    if-nez v0, :cond_22

    .line 33
    .line 34
    move-object v0, v1

    .line 35
    :cond_22
    :goto_22
    const/4 v1, 0x1

    .line 36
    iput-boolean v1, p0, L㙵/㛲;->ᥤ:Z

    .line 37
    .line 38
    if-eqz v0, :cond_2a

    .line 39
    .line 40
    invoke-static {v0}, L㙵/㾪;->䅓(Ljava/lang/Throwable;)V

    .line 41
    .line 42
    .line 43
    :cond_2a
    :goto_2a
    return-void
.end method

.method public flush()V
    .registers 6

    .line 1
    iget-boolean v0, p0, L㙵/㛲;->ᥤ:Z

    .line 2
    .line 3
    if-nez v0, :cond_19

    .line 4
    .line 5
    iget-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    .line 6
    .line 7
    iget-wide v1, v0, L㙵/ࠀ;->ࠀ:J

    .line 8
    .line 9
    const-wide/16 v3, 0x0

    .line 10
    .line 11
    cmp-long v3, v1, v3

    .line 12
    .line 13
    if-lez v3, :cond_13

    .line 14
    .line 15
    iget-object v3, p0, L㙵/㛲;->ࠀ:L㙵/〇;

    .line 16
    .line 17
    invoke-interface {v3, v0, v1, v2}, L㙵/〇;->ኑ(L㙵/ࠀ;J)V

    .line 18
    .line 19
    .line 20
    :cond_13
    iget-object v0, p0, L㙵/㛲;->ࠀ:L㙵/〇;

    .line 21
    .line 22
    invoke-interface {v0}, L㙵/〇;->flush()V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :cond_19
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 27
    .line 28
    const-string v1, "closed"

    .line 29
    .line 30
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    throw v0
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

.method public isOpen()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, L㙵/㛲;->ᥤ:Z

    .line 2
    .line 3
    xor-int/lit8 v0, v0, 0x1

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

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "buffer("

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    iget-object v1, p0, L㙵/㛲;->ࠀ:L㙵/〇;

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    const-string v1, ")"

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    return-object v0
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

.method public write(Ljava/nio/ByteBuffer;)I
    .registers 3

    .line 9
    iget-boolean v0, p0, L㙵/㛲;->ᥤ:Z

    if-nez v0, :cond_e

    .line 10
    iget-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    invoke-virtual {v0, p1}, L㙵/ࠀ;->write(Ljava/nio/ByteBuffer;)I

    move-result p1

    .line 11
    invoke-virtual {p0}, L㙵/㛲;->㔜()L㙵/ᥤ;

    return p1

    .line 12
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public write([B)L㙵/ᥤ;
    .registers 3

    .line 1
    iget-boolean v0, p0, L㙵/㛲;->ᥤ:Z

    if-nez v0, :cond_e

    .line 2
    iget-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    invoke-virtual {v0, p1}, L㙵/ࠀ;->㬓([B)L㙵/ࠀ;

    .line 3
    invoke-virtual {p0}, L㙵/㛲;->㔜()L㙵/ᥤ;

    move-result-object p1

    return-object p1

    .line 4
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public write([BII)L㙵/ᥤ;
    .registers 5

    .line 5
    iget-boolean v0, p0, L㙵/㛲;->ᥤ:Z

    if-nez v0, :cond_e

    .line 6
    iget-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    invoke-virtual {v0, p1, p2, p3}, L㙵/ࠀ;->ᑪ([BII)L㙵/ࠀ;

    .line 7
    invoke-virtual {p0}, L㙵/㛲;->㔜()L㙵/ᥤ;

    move-result-object p1

    return-object p1

    .line 8
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeByte(I)L㙵/ᥤ;
    .registers 3

    .line 1
    iget-boolean v0, p0, L㙵/㛲;->ᥤ:Z

    .line 2
    .line 3
    if-nez v0, :cond_e

    .line 4
    .line 5
    iget-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, L㙵/ࠀ;->䅈(I)L㙵/ࠀ;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, L㙵/㛲;->㔜()L㙵/ᥤ;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    return-object p1

    .line 15
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 16
    .line 17
    const-string v0, "closed"

    .line 18
    .line 19
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p1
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

.method public writeInt(I)L㙵/ᥤ;
    .registers 3

    .line 1
    iget-boolean v0, p0, L㙵/㛲;->ᥤ:Z

    .line 2
    .line 3
    if-nez v0, :cond_e

    .line 4
    .line 5
    iget-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, L㙵/ࠀ;->㫶(I)L㙵/ࠀ;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, L㙵/㛲;->㔜()L㙵/ᥤ;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    return-object p1

    .line 15
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 16
    .line 17
    const-string v0, "closed"

    .line 18
    .line 19
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p1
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

.method public writeShort(I)L㙵/ᥤ;
    .registers 3

    .line 1
    iget-boolean v0, p0, L㙵/㛲;->ᥤ:Z

    .line 2
    .line 3
    if-nez v0, :cond_e

    .line 4
    .line 5
    iget-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, L㙵/ࠀ;->ᘢ(I)L㙵/ࠀ;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, L㙵/㛲;->㔜()L㙵/ᥤ;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    return-object p1

    .line 15
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 16
    .line 17
    const-string v0, "closed"

    .line 18
    .line 19
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p1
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

.method public ࠀ(J)L㙵/ᥤ;
    .registers 4

    .line 1
    iget-boolean v0, p0, L㙵/㛲;->ᥤ:Z

    .line 2
    .line 3
    if-nez v0, :cond_e

    .line 4
    .line 5
    iget-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    .line 6
    .line 7
    invoke-virtual {v0, p1, p2}, L㙵/ࠀ;->㴟(J)L㙵/ࠀ;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, L㙵/㛲;->㔜()L㙵/ᥤ;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    return-object p1

    .line 15
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 16
    .line 17
    const-string p2, "closed"

    .line 18
    .line 19
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p1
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

.method public ኑ(L㙵/ࠀ;J)V
    .registers 5

    .line 1
    iget-boolean v0, p0, L㙵/㛲;->ᥤ:Z

    .line 2
    .line 3
    if-nez v0, :cond_d

    .line 4
    .line 5
    iget-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    .line 6
    .line 7
    invoke-virtual {v0, p1, p2, p3}, L㙵/ࠀ;->ኑ(L㙵/ࠀ;J)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, L㙵/㛲;->㔜()L㙵/ᥤ;

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 15
    .line 16
    const-string p2, "closed"

    .line 17
    .line 18
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    throw p1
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

.method public 〇(Ljava/lang/String;)L㙵/ᥤ;
    .registers 3

    .line 1
    iget-boolean v0, p0, L㙵/㛲;->ᥤ:Z

    .line 2
    .line 3
    if-nez v0, :cond_e

    .line 4
    .line 5
    iget-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, L㙵/ࠀ;->䎒(Ljava/lang/String;)L㙵/ࠀ;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, L㙵/㛲;->㔜()L㙵/ᥤ;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    return-object p1

    .line 15
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 16
    .line 17
    const-string v0, "closed"

    .line 18
    .line 19
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p1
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

.method public え()L㙵/ࠀ;
    .registers 2

    .line 1
    iget-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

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

.method public 㔜()L㙵/ᥤ;
    .registers 5

    .line 1
    iget-boolean v0, p0, L㙵/㛲;->ᥤ:Z

    .line 2
    .line 3
    if-nez v0, :cond_18

    .line 4
    .line 5
    iget-object v0, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    .line 6
    .line 7
    invoke-virtual {v0}, L㙵/ࠀ;->ჴ()J

    .line 8
    .line 9
    .line 10
    move-result-wide v0

    .line 11
    const-wide/16 v2, 0x0

    .line 12
    .line 13
    cmp-long v2, v0, v2

    .line 14
    .line 15
    if-lez v2, :cond_17

    .line 16
    .line 17
    iget-object v2, p0, L㙵/㛲;->ࠀ:L㙵/〇;

    .line 18
    .line 19
    iget-object v3, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    .line 20
    .line 21
    invoke-interface {v2, v3, v0, v1}, L㙵/〇;->ኑ(L㙵/ࠀ;J)V

    .line 22
    .line 23
    .line 24
    :cond_17
    return-object p0

    .line 25
    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 26
    .line 27
    const-string v1, "closed"

    .line 28
    .line 29
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    throw v0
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

.method public 㛲(L㙵/ࠂ;)J
    .registers 8

    .line 1
    if-eqz p1, :cond_18

    .line 2
    .line 3
    const-wide/16 v0, 0x0

    .line 4
    .line 5
    :goto_4
    iget-object v2, p0, L㙵/㛲;->㟽:L㙵/ࠀ;

    .line 6
    .line 7
    const-wide/16 v3, 0x2000

    .line 8
    .line 9
    invoke-interface {p1, v2, v3, v4}, L㙵/ࠂ;->䄪(L㙵/ࠀ;J)J

    .line 10
    .line 11
    .line 12
    move-result-wide v2

    .line 13
    const-wide/16 v4, -0x1

    .line 14
    .line 15
    cmp-long v4, v2, v4

    .line 16
    .line 17
    if-eqz v4, :cond_17

    .line 18
    .line 19
    add-long/2addr v0, v2

    .line 20
    invoke-virtual {p0}, L㙵/㛲;->㔜()L㙵/ᥤ;

    .line 21
    .line 22
    .line 23
    goto :goto_4

    .line 24
    :cond_17
    return-wide v0

    .line 25
    :cond_18
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 26
    .line 27
    const-string v0, "source == null"

    .line 28
    .line 29
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    throw p1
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

.method public 㟽()L㙵/ԋ;
    .registers 2

    .line 1
    iget-object v0, p0, L㙵/㛲;->ࠀ:L㙵/〇;

    .line 2
    .line 3
    invoke-interface {v0}, L㙵/〇;->㟽()L㙵/ԋ;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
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
