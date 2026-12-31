.class public abstract L㡘/㷘;
.super L㡘/Ⲩ;
.source "SourceFile"

# interfaces
.implements L䊋/ܓ;
.implements Ljava/io/Serializable;


# instance fields
.field public volatile ᡋ:J

.field public volatile ⰼ:L䊋/Ⲩ;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 1
    invoke-static {}, L䊋/ⱍ;->ᡋ()J

    move-result-wide v0

    invoke-static {}, Lᐫ/䅗;->ᨅ()Lᐫ/䅗;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, L㡘/㷘;-><init>(JL䊋/Ⲩ;)V

    return-void
.end method

.method public constructor <init>(JL䊋/Ⲩ;)V
    .registers 4

    .line 4
    invoke-direct {p0}, L㡘/Ⲩ;-><init>()V

    .line 5
    invoke-virtual {p0, p3}, L㡘/㷘;->㭈(L䊋/Ⲩ;)L䊋/Ⲩ;

    move-result-object p3

    iput-object p3, p0, L㡘/㷘;->ⰼ:L䊋/Ⲩ;

    .line 6
    iget-object p3, p0, L㡘/㷘;->ⰼ:L䊋/Ⲩ;

    invoke-virtual {p0, p1, p2, p3}, L㡘/㷘;->䆛(JL䊋/Ⲩ;)J

    move-result-wide p1

    iput-wide p1, p0, L㡘/㷘;->ᡋ:J

    .line 7
    invoke-virtual {p0}, L㡘/㷘;->䅮()V

    return-void
.end method

.method public constructor <init>(JL䊋/㫗;)V
    .registers 4

    .line 3
    invoke-static {p3}, Lᐫ/䅗;->㻷(L䊋/㫗;)Lᐫ/䅗;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, L㡘/㷘;-><init>(JL䊋/Ⲩ;)V

    return-void
.end method

.method public constructor <init>(L䊋/㫗;)V
    .registers 4

    .line 2
    invoke-static {}, L䊋/ⱍ;->ᡋ()J

    move-result-wide v0

    invoke-static {p1}, Lᐫ/䅗;->㻷(L䊋/㫗;)Lᐫ/䅗;

    move-result-object p1

    invoke-direct {p0, v0, v1, p1}, L㡘/㷘;-><init>(JL䊋/Ⲩ;)V

    return-void
.end method


# virtual methods
.method public getChronology()L䊋/Ⲩ;
    .registers 2

    .line 1
    iget-object v0, p0, L㡘/㷘;->ⰼ:L䊋/Ⲩ;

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

.method public ᠰ(J)V
    .registers 4

    .line 1
    iget-object v0, p0, L㡘/㷘;->ⰼ:L䊋/Ⲩ;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, v0}, L㡘/㷘;->䆛(JL䊋/Ⲩ;)J

    .line 4
    .line 5
    .line 6
    move-result-wide p1

    .line 7
    iput-wide p1, p0, L㡘/㷘;->ᡋ:J

    .line 8
    .line 9
    return-void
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

.method public Ⲩ()J
    .registers 3

    .line 1
    iget-wide v0, p0, L㡘/㷘;->ᡋ:J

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

.method public 㭈(L䊋/Ⲩ;)L䊋/Ⲩ;
    .registers 2

    .line 1
    invoke-static {p1}, L䊋/ⱍ;->ⰼ(L䊋/Ⲩ;)L䊋/Ⲩ;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    return-object p1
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
    .line 44
.end method

.method public final 䅮()V
    .registers 5

    .line 1
    iget-wide v0, p0, L㡘/㷘;->ᡋ:J

    .line 2
    .line 3
    const-wide/high16 v2, -0x8000000000000000L

    .line 4
    .line 5
    cmp-long v0, v0, v2

    .line 6
    .line 7
    if-eqz v0, :cond_15

    .line 8
    .line 9
    iget-wide v0, p0, L㡘/㷘;->ᡋ:J

    .line 10
    .line 11
    const-wide v2, 0x7fffffffffffffffL

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    cmp-long v0, v0, v2

    .line 17
    .line 18
    if-nez v0, :cond_14

    .line 19
    .line 20
    goto :goto_15

    .line 21
    :cond_14
    return-void

    .line 22
    :cond_15
    :goto_15
    iget-object v0, p0, L㡘/㷘;->ⰼ:L䊋/Ⲩ;

    .line 23
    .line 24
    invoke-virtual {v0}, L䊋/Ⲩ;->㨒()L䊋/Ⲩ;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    iput-object v0, p0, L㡘/㷘;->ⰼ:L䊋/Ⲩ;

    .line 29
    .line 30
    return-void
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

.method public 䆛(JL䊋/Ⲩ;)J
    .registers 4

    .line 1
    return-wide p1
    .line 2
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
