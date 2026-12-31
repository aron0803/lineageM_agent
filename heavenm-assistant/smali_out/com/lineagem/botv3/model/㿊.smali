.class public Lcom/lineagem/botv3/model/㿊;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private Խ:I
    .annotation runtime L㠽/ⰼ;
        value = "y"
    .end annotation
.end field

.field private ܓ:[I
    .annotation runtime L㠽/ⰼ;
        value = "buff"
    .end annotation
.end field

.field private ᔫ:Z
    .annotation runtime L㠽/ⰼ;
        value = "isMe"
    .end annotation
.end field

.field private ᜩ:Ljava/lang/String;
    .annotation runtime L㠽/ⰼ;
        value = "name"
    .end annotation
.end field

.field private ᠰ:Z
    .annotation runtime L㠽/ⰼ;
        value = "isLeader"
    .end annotation
.end field

.field private ᡋ:I
    .annotation runtime L㠽/ⰼ;
        value = "index"
    .end annotation
.end field

.field private ⰼ:I
    .annotation runtime L㠽/ⰼ;
        value = "playerID"
    .end annotation
.end field

.field private ⱍ:I
    .annotation runtime L㠽/ⰼ;
        value = "zoneID"
    .end annotation
.end field

.field private Ⲩ:J
    .annotation runtime L㠽/ⰼ;
        value = "objectKey"
    .end annotation
.end field

.field private 㫗:I
    .annotation runtime L㠽/ⰼ;
        value = "x"
    .end annotation
.end field

.field private 㭈:I
    .annotation runtime L㠽/ⰼ;
        value = "maxHP"
    .end annotation
.end field

.field private 㷘:Ljava/lang/String;
    .annotation runtime L㠽/ⰼ;
        value = "mapName"
    .end annotation
.end field

.field private 㿊:I
    .annotation runtime L㠽/ⰼ;
        value = "curMP"
    .end annotation
.end field

.field private 䅮:I
    .annotation runtime L㠽/ⰼ;
        value = "curHP"
    .end annotation
.end field

.field private 䆛:I
    .annotation runtime L㠽/ⰼ;
        value = "maxMP"
    .end annotation
.end field

.field private 䊌:I
    .annotation runtime L㠽/ⰼ;
        value = "worldID"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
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


# virtual methods
.method public Խ()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/lineagem/botv3/model/㿊;->Խ:I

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

.method public varargs ᜩ([I)Z
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/lineagem/botv3/model/㿊;->ܓ:[I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_16

    .line 5
    .line 6
    array-length v2, v0

    .line 7
    move v3, v1

    .line 8
    :goto_7
    if-ge v3, v2, :cond_16

    .line 9
    .line 10
    aget v4, v0, v3

    .line 11
    .line 12
    invoke-static {p1, v4}, L㚠/Ⲩ;->Ⲩ([II)Z

    .line 13
    .line 14
    .line 15
    move-result v4

    .line 16
    if-eqz v4, :cond_13

    .line 17
    .line 18
    const/4 p1, 0x1

    .line 19
    return p1

    .line 20
    :cond_13
    add-int/lit8 v3, v3, 0x1

    .line 21
    .line 22
    goto :goto_7

    .line 23
    :cond_16
    return v1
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

.method public ᡋ()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/lineagem/botv3/model/㿊;->ᡋ:I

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

.method public ⰼ()Ljava/lang/String;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/lineagem/botv3/model/㿊;->ᜩ:Ljava/lang/String;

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

.method public ⱍ()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/lineagem/botv3/model/㿊;->䊌:I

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

.method public Ⲩ()F
    .registers 3

    .line 1
    iget v0, p0, Lcom/lineagem/botv3/model/㿊;->䅮:I

    .line 2
    .line 3
    int-to-float v0, v0

    .line 4
    iget v1, p0, Lcom/lineagem/botv3/model/㿊;->㭈:I

    .line 5
    .line 6
    int-to-float v1, v1

    .line 7
    div-float/2addr v0, v1

    .line 8
    const/high16 v1, 0x42c80000    # 100.0f

    .line 9
    .line 10
    mul-float/2addr v0, v1

    .line 11
    return v0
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

.method public 㫗()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/lineagem/botv3/model/㿊;->㫗:I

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

.method public 㭈()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Lcom/lineagem/botv3/model/㿊;->ᠰ:Z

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

.method public 㷘()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/lineagem/botv3/model/㿊;->Ⲩ:J

    .line 2
    .line 3
    return-wide v0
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

.method public 㿊()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Lcom/lineagem/botv3/model/㿊;->ᔫ:Z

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

.method public varargs 䅮([Lᱽ/㷘$Ⲩ;)Z
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/lineagem/botv3/model/㿊;->ܓ:[I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_1e

    .line 5
    .line 6
    if-eqz p1, :cond_1e

    .line 7
    .line 8
    array-length v0, p1

    .line 9
    move v2, v1

    .line 10
    :goto_9
    if-ge v2, v0, :cond_1e

    .line 11
    .line 12
    aget-object v3, p1, v2

    .line 13
    .line 14
    iget-object v4, p0, Lcom/lineagem/botv3/model/㿊;->ܓ:[I

    .line 15
    .line 16
    invoke-virtual {v3}, Lᱽ/㷘$Ⲩ;->Ⲩ()I

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    invoke-static {v4, v3}, L㚠/Ⲩ;->Ⲩ([II)Z

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    if-eqz v3, :cond_1b

    .line 25
    .line 26
    const/4 p1, 0x1

    .line 27
    return p1

    .line 28
    :cond_1b
    add-int/lit8 v2, v2, 0x1

    .line 29
    .line 30
    goto :goto_9

    .line 31
    :cond_1e
    return v1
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

.method public 䊌()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/lineagem/botv3/model/㿊;->ⰼ:I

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
