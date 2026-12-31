.class public abstract Lۑ/ᥤ;
.super Lۑ/え;
.source "SourceFile"

# interfaces
.implements Lṙ/ኑ;
.implements Ljava/io/Serializable;


# instance fields
.field public volatile ࠀ:Lṙ/え;

.field public volatile 㟽:J


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 1
    invoke-static {}, Lṙ/㔜;->㟽()J

    move-result-wide v0

    invoke-static {}, LӼ/䀿;->ᘢ()LӼ/䀿;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lۑ/ᥤ;-><init>(JLṙ/え;)V

    return-void
.end method

.method public constructor <init>(JLṙ/ᓤ;)V
    .registers 4

    .line 3
    invoke-static {p3}, LӼ/䀿;->〼(Lṙ/ᓤ;)LӼ/䀿;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lۑ/ᥤ;-><init>(JLṙ/え;)V

    return-void
.end method

.method public constructor <init>(JLṙ/え;)V
    .registers 4

    .line 4
    invoke-direct {p0}, Lۑ/え;-><init>()V

    .line 5
    invoke-virtual {p0, p3}, Lۑ/ᥤ;->䄪(Lṙ/え;)Lṙ/え;

    move-result-object p3

    iput-object p3, p0, Lۑ/ᥤ;->ࠀ:Lṙ/え;

    .line 6
    iget-object p3, p0, Lۑ/ᥤ;->ࠀ:Lṙ/え;

    invoke-virtual {p0, p1, p2, p3}, Lۑ/ᥤ;->䋆(JLṙ/え;)J

    move-result-wide p1

    iput-wide p1, p0, Lۑ/ᥤ;->㟽:J

    .line 7
    invoke-virtual {p0}, Lۑ/ᥤ;->㥃()V

    return-void
.end method

.method public constructor <init>(Lṙ/ᓤ;)V
    .registers 4

    .line 2
    invoke-static {}, Lṙ/㔜;->㟽()J

    move-result-wide v0

    invoke-static {p1}, LӼ/䀿;->〼(Lṙ/ᓤ;)LӼ/䀿;

    move-result-object p1

    invoke-direct {p0, v0, v1, p1}, Lۑ/ᥤ;-><init>(JLṙ/え;)V

    return-void
.end method


# virtual methods
.method public getChronology()Lṙ/え;
    .registers 2

    .line 1
    iget-object v0, p0, Lۑ/ᥤ;->ࠀ:Lṙ/え;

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

.method public ಏ(J)V
    .registers 4

    .line 1
    iget-object v0, p0, Lۑ/ᥤ;->ࠀ:Lṙ/え;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, v0}, Lۑ/ᥤ;->䋆(JLṙ/え;)J

    .line 4
    .line 5
    .line 6
    move-result-wide p1

    .line 7
    iput-wide p1, p0, Lۑ/ᥤ;->㟽:J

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

.method public え()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lۑ/ᥤ;->㟽:J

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

.method public final 㥃()V
    .registers 5

    .line 1
    iget-wide v0, p0, Lۑ/ᥤ;->㟽:J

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
    iget-wide v0, p0, Lۑ/ᥤ;->㟽:J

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
    iget-object v0, p0, Lۑ/ᥤ;->ࠀ:Lṙ/え;

    .line 23
    .line 24
    invoke-virtual {v0}, Lṙ/え;->ઔ()Lṙ/え;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    iput-object v0, p0, Lۑ/ᥤ;->ࠀ:Lṙ/え;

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

.method public 䄪(Lṙ/え;)Lṙ/え;
    .registers 2

    .line 1
    invoke-static {p1}, Lṙ/㔜;->ࠀ(Lṙ/え;)Lṙ/え;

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

.method public 䋆(JLṙ/え;)J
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
