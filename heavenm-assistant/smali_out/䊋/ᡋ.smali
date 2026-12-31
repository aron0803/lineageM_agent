.class public final L䊋/ᡋ;
.super L㡘/㷘;
.source "SourceFile"

# interfaces
.implements L䊋/ܓ;
.implements Ljava/io/Serializable;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, L㡘/㷘;-><init>()V

    return-void
.end method

.method public constructor <init>(JL䊋/Ⲩ;)V
    .registers 4

    .line 3
    invoke-direct {p0, p1, p2, p3}, L㡘/㷘;-><init>(JL䊋/Ⲩ;)V

    return-void
.end method

.method public constructor <init>(L䊋/㫗;)V
    .registers 2

    .line 2
    invoke-direct {p0, p1}, L㡘/㷘;-><init>(L䊋/㫗;)V

    return-void
.end method

.method public static ᔫ(L䊋/㫗;)L䊋/ᡋ;
    .registers 2

    .line 1
    if-eqz p0, :cond_8

    .line 2
    .line 3
    new-instance v0, L䊋/ᡋ;

    .line 4
    .line 5
    invoke-direct {v0, p0}, L䊋/ᡋ;-><init>(L䊋/㫗;)V

    .line 6
    .line 7
    .line 8
    return-object v0

    .line 9
    :cond_8
    new-instance p0, Ljava/lang/NullPointerException;

    .line 10
    .line 11
    const-string v0, "Zone must not be null"

    .line 12
    .line 13
    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    throw p0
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


# virtual methods
.method public ܓ()L䊋/ᠰ;
    .registers 5

    .line 1
    new-instance v0, L䊋/ᠰ;

    .line 2
    .line 3
    invoke-virtual {p0}, L㡘/㷘;->Ⲩ()J

    .line 4
    .line 5
    .line 6
    move-result-wide v1

    .line 7
    invoke-virtual {p0}, L㡘/㷘;->getChronology()L䊋/Ⲩ;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    invoke-direct {v0, v1, v2, v3}, L䊋/ᠰ;-><init>(JL䊋/Ⲩ;)V

    .line 12
    .line 13
    .line 14
    return-object v0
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

.method public ฝ(J)L䊋/ᡋ;
    .registers 5

    .line 1
    invoke-virtual {p0}, L㡘/㷘;->Ⲩ()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    cmp-long v0, p1, v0

    .line 6
    .line 7
    if-nez v0, :cond_9

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_9
    new-instance v0, L䊋/ᡋ;

    .line 11
    .line 12
    invoke-virtual {p0}, L㡘/㷘;->getChronology()L䊋/Ⲩ;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-direct {v0, p1, p2, v1}, L䊋/ᡋ;-><init>(JL䊋/Ⲩ;)V

    .line 17
    .line 18
    .line 19
    return-object v0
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

.method public 䅗()L䊋/ᡋ;
    .registers 5

    .line 1
    invoke-virtual {p0}, L㡘/ᡋ;->䊌()L䊋/㫗;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0}, L㡘/㷘;->Ⲩ()J

    .line 6
    .line 7
    .line 8
    move-result-wide v1

    .line 9
    const/4 v3, 0x0

    .line 10
    invoke-virtual {v0, v1, v2, v3}, L䊋/㫗;->Ⲩ(JZ)J

    .line 11
    .line 12
    .line 13
    move-result-wide v0

    .line 14
    invoke-virtual {p0, v0, v1}, L䊋/ᡋ;->ฝ(J)L䊋/ᡋ;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    return-object v0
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
