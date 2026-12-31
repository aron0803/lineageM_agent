.class public final Lຂ/え$え;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lຂ/え;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u3048"
.end annotation


# instance fields
.field public ࠀ:Lຂ/え$え;

.field public ᥤ:Ljava/lang/String;

.field public final え:J

.field public 㔜:I

.field public final 㟽:Lṙ/ᓤ;

.field public 䅓:I


# direct methods
.method public constructor <init>(Lṙ/ᓤ;J)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/high16 v0, -0x80000000

    .line 5
    .line 6
    iput v0, p0, Lຂ/え$え;->䅓:I

    .line 7
    .line 8
    iput v0, p0, Lຂ/え$え;->㔜:I

    .line 9
    .line 10
    iput-wide p2, p0, Lຂ/え$え;->え:J

    .line 11
    .line 12
    iput-object p1, p0, Lຂ/え$え;->㟽:Lṙ/ᓤ;

    .line 13
    .line 14
    return-void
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
.method public ࠀ(J)I
    .registers 6

    .line 1
    iget-object v0, p0, Lຂ/え$え;->ࠀ:Lຂ/え$え;

    .line 2
    .line 3
    if-eqz v0, :cond_10

    .line 4
    .line 5
    iget-wide v1, v0, Lຂ/え$え;->え:J

    .line 6
    .line 7
    cmp-long v1, p1, v1

    .line 8
    .line 9
    if-gez v1, :cond_b

    .line 10
    .line 11
    goto :goto_10

    .line 12
    :cond_b
    invoke-virtual {v0, p1, p2}, Lຂ/え$え;->ࠀ(J)I

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    return p1

    .line 17
    :cond_10
    :goto_10
    iget p1, p0, Lຂ/え$え;->㔜:I

    .line 18
    .line 19
    const/high16 p2, -0x80000000

    .line 20
    .line 21
    if-ne p1, p2, :cond_20

    .line 22
    .line 23
    iget-object p1, p0, Lຂ/え$え;->㟽:Lṙ/ᓤ;

    .line 24
    .line 25
    iget-wide v0, p0, Lຂ/え$え;->え:J

    .line 26
    .line 27
    invoke-virtual {p1, v0, v1}, Lṙ/ᓤ;->㒄(J)I

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    iput p1, p0, Lຂ/え$え;->㔜:I

    .line 32
    .line 33
    :cond_20
    iget p1, p0, Lຂ/え$え;->㔜:I

    .line 34
    .line 35
    return p1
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

.method public え(J)Ljava/lang/String;
    .registers 6

    .line 1
    iget-object v0, p0, Lຂ/え$え;->ࠀ:Lຂ/え$え;

    .line 2
    .line 3
    if-eqz v0, :cond_10

    .line 4
    .line 5
    iget-wide v1, v0, Lຂ/え$え;->え:J

    .line 6
    .line 7
    cmp-long v1, p1, v1

    .line 8
    .line 9
    if-gez v1, :cond_b

    .line 10
    .line 11
    goto :goto_10

    .line 12
    :cond_b
    invoke-virtual {v0, p1, p2}, Lຂ/え$え;->え(J)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    return-object p1

    .line 17
    :cond_10
    :goto_10
    iget-object p1, p0, Lຂ/え$え;->ᥤ:Ljava/lang/String;

    .line 18
    .line 19
    if-nez p1, :cond_1e

    .line 20
    .line 21
    iget-object p1, p0, Lຂ/え$え;->㟽:Lṙ/ᓤ;

    .line 22
    .line 23
    iget-wide v0, p0, Lຂ/え$え;->え:J

    .line 24
    .line 25
    invoke-virtual {p1, v0, v1}, Lṙ/ᓤ;->䀿(J)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    iput-object p1, p0, Lຂ/え$え;->ᥤ:Ljava/lang/String;

    .line 30
    .line 31
    :cond_1e
    iget-object p1, p0, Lຂ/え$え;->ᥤ:Ljava/lang/String;

    .line 32
    .line 33
    return-object p1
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

.method public 㟽(J)I
    .registers 6

    .line 1
    iget-object v0, p0, Lຂ/え$え;->ࠀ:Lຂ/え$え;

    .line 2
    .line 3
    if-eqz v0, :cond_10

    .line 4
    .line 5
    iget-wide v1, v0, Lຂ/え$え;->え:J

    .line 6
    .line 7
    cmp-long v1, p1, v1

    .line 8
    .line 9
    if-gez v1, :cond_b

    .line 10
    .line 11
    goto :goto_10

    .line 12
    :cond_b
    invoke-virtual {v0, p1, p2}, Lຂ/え$え;->㟽(J)I

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    return p1

    .line 17
    :cond_10
    :goto_10
    iget p1, p0, Lຂ/え$え;->䅓:I

    .line 18
    .line 19
    const/high16 p2, -0x80000000

    .line 20
    .line 21
    if-ne p1, p2, :cond_20

    .line 22
    .line 23
    iget-object p1, p0, Lຂ/え$え;->㟽:Lṙ/ᓤ;

    .line 24
    .line 25
    iget-wide v0, p0, Lຂ/え$え;->え:J

    .line 26
    .line 27
    invoke-virtual {p1, v0, v1}, Lṙ/ᓤ;->〇(J)I

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    iput p1, p0, Lຂ/え$え;->䅓:I

    .line 32
    .line 33
    :cond_20
    iget p1, p0, Lຂ/え$え;->䅓:I

    .line 34
    .line 35
    return p1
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
