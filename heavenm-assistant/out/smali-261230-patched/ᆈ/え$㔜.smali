.class public final Lᆈ/え$㔜;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements L㙵/〇;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᆈ/え;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "\u351c"
.end annotation


# instance fields
.field public ࠀ:Z

.field public final synthetic ᥤ:Lᆈ/え;

.field public final 㟽:L㙵/㪷;


# direct methods
.method public constructor <init>(Lᆈ/え;)V
    .registers 3

    .line 1
    iput-object p1, p0, Lᆈ/え$㔜;->ᥤ:Lᆈ/え;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, L㙵/㪷;

    invoke-static {p1}, Lᆈ/え;->㥃(Lᆈ/え;)L㙵/ᥤ;

    move-result-object p1

    invoke-interface {p1}, L㙵/〇;->㟽()L㙵/ԋ;

    move-result-object p1

    invoke-direct {v0, p1}, L㙵/㪷;-><init>(L㙵/ԋ;)V

    iput-object v0, p0, Lᆈ/え$㔜;->㟽:L㙵/㪷;

    return-void
.end method

.method public synthetic constructor <init>(Lᆈ/え;Lᆈ/え$え;)V
    .registers 3

    .line 3
    invoke-direct {p0, p1}, Lᆈ/え$㔜;-><init>(Lᆈ/え;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 1
    iget-boolean v0, p0, Lᆈ/え$㔜;->ࠀ:Z

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lᆈ/え$㔜;->ࠀ:Z

    .line 8
    .line 9
    iget-object v0, p0, Lᆈ/え$㔜;->ᥤ:Lᆈ/え;

    .line 10
    .line 11
    iget-object v1, p0, Lᆈ/え$㔜;->㟽:L㙵/㪷;

    .line 12
    .line 13
    invoke-static {v0, v1}, Lᆈ/え;->䄪(Lᆈ/え;L㙵/㪷;)V

    .line 14
    .line 15
    .line 16
    iget-object v0, p0, Lᆈ/え$㔜;->ᥤ:Lᆈ/え;

    .line 17
    .line 18
    const/4 v1, 0x3

    .line 19
    invoke-static {v0, v1}, Lᆈ/え;->ಏ(Lᆈ/え;I)I

    .line 20
    .line 21
    .line 22
    return-void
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

.method public flush()V
    .registers 2

    .line 1
    iget-boolean v0, p0, Lᆈ/え$㔜;->ࠀ:Z

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    iget-object v0, p0, Lᆈ/え$㔜;->ᥤ:Lᆈ/え;

    .line 7
    .line 8
    invoke-static {v0}, Lᆈ/え;->㥃(Lᆈ/え;)L㙵/ᥤ;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-interface {v0}, L㙵/ᥤ;->flush()V

    .line 13
    .line 14
    .line 15
    return-void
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

.method public ኑ(L㙵/ࠀ;J)V
    .registers 11

    .line 1
    iget-boolean v0, p0, Lᆈ/え$㔜;->ࠀ:Z

    .line 2
    .line 3
    if-nez v0, :cond_18

    .line 4
    .line 5
    invoke-virtual {p1}, L㙵/ࠀ;->size()J

    .line 6
    .line 7
    .line 8
    move-result-wide v1

    .line 9
    const-wide/16 v3, 0x0

    .line 10
    .line 11
    move-wide v5, p2

    .line 12
    invoke-static/range {v1 .. v6}, Lᐮ/䅓;->㔜(JJJ)V

    .line 13
    .line 14
    .line 15
    iget-object p2, p0, Lᆈ/え$㔜;->ᥤ:Lᆈ/え;

    .line 16
    .line 17
    invoke-static {p2}, Lᆈ/え;->㥃(Lᆈ/え;)L㙵/ᥤ;

    .line 18
    .line 19
    .line 20
    move-result-object p2

    .line 21
    invoke-interface {p2, p1, v5, v6}, L㙵/〇;->ኑ(L㙵/ࠀ;J)V

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :cond_18
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 26
    .line 27
    const-string p2, "closed"

    .line 28
    .line 29
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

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

.method public 㟽()L㙵/ԋ;
    .registers 2

    .line 1
    iget-object v0, p0, Lᆈ/え$㔜;->㟽:L㙵/㪷;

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
