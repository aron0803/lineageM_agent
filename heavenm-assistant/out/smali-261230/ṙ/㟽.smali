.class public final Lṙ/㟽;
.super Lۑ/ᥤ;
.source "SourceFile"

# interfaces
.implements Lṙ/ኑ;
.implements Ljava/io/Serializable;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Lۑ/ᥤ;-><init>()V

    return-void
.end method

.method public constructor <init>(JLṙ/え;)V
    .registers 4

    .line 3
    invoke-direct {p0, p1, p2, p3}, Lۑ/ᥤ;-><init>(JLṙ/え;)V

    return-void
.end method

.method public constructor <init>(Lṙ/ᓤ;)V
    .registers 2

    .line 2
    invoke-direct {p0, p1}, Lۑ/ᥤ;-><init>(Lṙ/ᓤ;)V

    return-void
.end method

.method public static 㛲(Lṙ/ᓤ;)Lṙ/㟽;
    .registers 2

    .line 1
    if-eqz p0, :cond_8

    .line 2
    .line 3
    new-instance v0, Lṙ/㟽;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Lṙ/㟽;-><init>(Lṙ/ᓤ;)V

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
.method public ኑ()Lṙ/㟽;
    .registers 5

    .line 1
    invoke-virtual {p0}, Lۑ/㟽;->䅓()Lṙ/ᓤ;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0}, Lۑ/ᥤ;->え()J

    .line 6
    .line 7
    .line 8
    move-result-wide v1

    .line 9
    const/4 v3, 0x0

    .line 10
    invoke-virtual {v0, v1, v2, v3}, Lṙ/ᓤ;->え(JZ)J

    .line 11
    .line 12
    .line 13
    move-result-wide v0

    .line 14
    invoke-virtual {p0, v0, v1}, Lṙ/㟽;->䀿(J)Lṙ/㟽;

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

.method public 㭋()Lṙ/㛲;
    .registers 5

    .line 1
    new-instance v0, Lṙ/㛲;

    .line 2
    .line 3
    invoke-virtual {p0}, Lۑ/ᥤ;->え()J

    .line 4
    .line 5
    .line 6
    move-result-wide v1

    .line 7
    invoke-virtual {p0}, Lۑ/ᥤ;->getChronology()Lṙ/え;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    invoke-direct {v0, v1, v2, v3}, Lṙ/㛲;-><init>(JLṙ/え;)V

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

.method public 䀿(J)Lṙ/㟽;
    .registers 5

    .line 1
    invoke-virtual {p0}, Lۑ/ᥤ;->え()J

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
    new-instance v0, Lṙ/㟽;

    .line 11
    .line 12
    invoke-virtual {p0}, Lۑ/ᥤ;->getChronology()Lṙ/え;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-direct {v0, p1, p2, v1}, Lṙ/㟽;-><init>(JLṙ/え;)V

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
