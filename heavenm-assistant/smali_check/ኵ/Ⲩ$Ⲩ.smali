.class public Lኵ/Ⲩ$Ⲩ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lኵ/わ;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lኵ/Ⲩ;->ฝ(Lኵ/わ;)Lኵ/わ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic ᡋ:Lኵ/わ;

.field public final synthetic ⰼ:Lኵ/Ⲩ;


# direct methods
.method public constructor <init>(Lኵ/Ⲩ;Lኵ/わ;)V
    .registers 3

    .line 1
    iput-object p1, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

    .line 2
    .line 3
    iput-object p2, p0, Lኵ/Ⲩ$Ⲩ;->ᡋ:Lኵ/わ;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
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
.method public close()V
    .registers 4

    .line 1
    iget-object v0, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

    .line 2
    .line 3
    invoke-virtual {v0}, Lኵ/Ⲩ;->㭈()V

    .line 4
    .line 5
    .line 6
    :try_start_5
    iget-object v0, p0, Lኵ/Ⲩ$Ⲩ;->ᡋ:Lኵ/わ;

    .line 7
    .line 8
    invoke-interface {v0}, Lኵ/わ;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_a} :catch_13
    .catchall {:try_start_5 .. :try_end_a} :catchall_11

    .line 9
    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    iget-object v1, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

    .line 13
    .line 14
    invoke-virtual {v1, v0}, Lኵ/Ⲩ;->䆛(Z)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :catchall_11
    move-exception v0

    .line 19
    goto :goto_1b

    .line 20
    :catch_13
    move-exception v0

    .line 21
    :try_start_14
    iget-object v1, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

    .line 22
    .line 23
    invoke-virtual {v1, v0}, Lኵ/Ⲩ;->㿊(Ljava/io/IOException;)Ljava/io/IOException;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    throw v0
    :try_end_1b
    .catchall {:try_start_14 .. :try_end_1b} :catchall_11

    .line 28
    :goto_1b
    iget-object v1, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

    .line 29
    .line 30
    const/4 v2, 0x0

    .line 31
    invoke-virtual {v1, v2}, Lኵ/Ⲩ;->䆛(Z)V

    .line 32
    .line 33
    .line 34
    throw v0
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

.method public flush()V
    .registers 4

    .line 1
    iget-object v0, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

    .line 2
    .line 3
    invoke-virtual {v0}, Lኵ/Ⲩ;->㭈()V

    .line 4
    .line 5
    .line 6
    :try_start_5
    iget-object v0, p0, Lኵ/Ⲩ$Ⲩ;->ᡋ:Lኵ/わ;

    .line 7
    .line 8
    invoke-interface {v0}, Lኵ/わ;->flush()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_a} :catch_13
    .catchall {:try_start_5 .. :try_end_a} :catchall_11

    .line 9
    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    iget-object v1, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

    .line 13
    .line 14
    invoke-virtual {v1, v0}, Lኵ/Ⲩ;->䆛(Z)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :catchall_11
    move-exception v0

    .line 19
    goto :goto_1b

    .line 20
    :catch_13
    move-exception v0

    .line 21
    :try_start_14
    iget-object v1, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

    .line 22
    .line 23
    invoke-virtual {v1, v0}, Lኵ/Ⲩ;->㿊(Ljava/io/IOException;)Ljava/io/IOException;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    throw v0
    :try_end_1b
    .catchall {:try_start_14 .. :try_end_1b} :catchall_11

    .line 28
    :goto_1b
    iget-object v1, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

    .line 29
    .line 30
    const/4 v2, 0x0

    .line 31
    invoke-virtual {v1, v2}, Lኵ/Ⲩ;->䆛(Z)V

    .line 32
    .line 33
    .line 34
    throw v0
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
    const-string v1, "AsyncTimeout.sink("

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    iget-object v1, p0, Lኵ/Ⲩ$Ⲩ;->ᡋ:Lኵ/わ;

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

.method public ᔫ(Lኵ/ⰼ;J)V
    .registers 10

    .line 1
    iget-wide v0, p1, Lኵ/ⰼ;->ⰼ:J

    .line 2
    .line 3
    const-wide/16 v2, 0x0

    .line 4
    .line 5
    move-wide v4, p2

    .line 6
    invoke-static/range {v0 .. v5}, Lኵ/Ṝ;->ᡋ(JJJ)V

    .line 7
    .line 8
    .line 9
    :goto_8
    const-wide/16 v0, 0x0

    .line 10
    .line 11
    cmp-long v2, p2, v0

    .line 12
    .line 13
    if-lez v2, :cond_4c

    .line 14
    .line 15
    iget-object v2, p1, Lኵ/ⰼ;->ᡋ:Lኵ/ܓ;

    .line 16
    .line 17
    :goto_10
    const-wide/32 v3, 0x10000

    .line 18
    .line 19
    .line 20
    cmp-long v3, v0, v3

    .line 21
    .line 22
    if-gez v3, :cond_27

    .line 23
    .line 24
    iget v3, v2, Lኵ/ܓ;->ⰼ:I

    .line 25
    .line 26
    iget v4, v2, Lኵ/ܓ;->ᡋ:I

    .line 27
    .line 28
    sub-int/2addr v3, v4

    .line 29
    int-to-long v3, v3

    .line 30
    add-long/2addr v0, v3

    .line 31
    cmp-long v3, v0, p2

    .line 32
    .line 33
    if-ltz v3, :cond_24

    .line 34
    .line 35
    move-wide v0, p2

    .line 36
    goto :goto_27

    .line 37
    :cond_24
    iget-object v2, v2, Lኵ/ܓ;->ⱍ:Lኵ/ܓ;

    .line 38
    .line 39
    goto :goto_10

    .line 40
    :cond_27
    :goto_27
    iget-object v2, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

    .line 41
    .line 42
    invoke-virtual {v2}, Lኵ/Ⲩ;->㭈()V

    .line 43
    .line 44
    .line 45
    :try_start_2c
    iget-object v2, p0, Lኵ/Ⲩ$Ⲩ;->ᡋ:Lኵ/わ;

    .line 46
    .line 47
    invoke-interface {v2, p1, v0, v1}, Lኵ/わ;->ᔫ(Lኵ/ⰼ;J)V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_31} :catch_3c
    .catchall {:try_start_2c .. :try_end_31} :catchall_39

    .line 48
    .line 49
    .line 50
    sub-long/2addr p2, v0

    .line 51
    const/4 v0, 0x1

    .line 52
    iget-object v1, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

    .line 53
    .line 54
    invoke-virtual {v1, v0}, Lኵ/Ⲩ;->䆛(Z)V

    .line 55
    .line 56
    .line 57
    goto :goto_8

    .line 58
    :catchall_39
    move-exception v0

    .line 59
    move-object p1, v0

    .line 60
    goto :goto_45

    .line 61
    :catch_3c
    move-exception v0

    .line 62
    move-object p1, v0

    .line 63
    :try_start_3e
    iget-object p2, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

    .line 64
    .line 65
    invoke-virtual {p2, p1}, Lኵ/Ⲩ;->㿊(Ljava/io/IOException;)Ljava/io/IOException;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    throw p1
    :try_end_45
    .catchall {:try_start_3e .. :try_end_45} :catchall_39

    .line 70
    :goto_45
    iget-object p2, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

    .line 71
    .line 72
    const/4 p3, 0x0

    .line 73
    invoke-virtual {p2, p3}, Lኵ/Ⲩ;->䆛(Z)V

    .line 74
    .line 75
    .line 76
    throw p1

    .line 77
    :cond_4c
    return-void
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

.method public ᡋ()Lኵ/㬸;
    .registers 2

    .line 1
    iget-object v0, p0, Lኵ/Ⲩ$Ⲩ;->ⰼ:Lኵ/Ⲩ;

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
