.class public L㥎/え;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final え:L㥎/㔜$ࠀ;

.field public final 㟽:Landroid/os/Handler;


# direct methods
.method public constructor <init>(L㥎/㔜$ࠀ;Landroid/os/Handler;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, L㥎/え;->え:L㥎/㔜$ࠀ;

    .line 5
    .line 6
    iput-object p2, p0, L㥎/え;->㟽:Landroid/os/Handler;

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
.method public final ࠀ(Landroid/graphics/Typeface;)V
    .registers 5

    .line 1
    iget-object v0, p0, L㥎/え;->え:L㥎/㔜$ࠀ;

    .line 2
    .line 3
    iget-object v1, p0, L㥎/え;->㟽:Landroid/os/Handler;

    .line 4
    .line 5
    new-instance v2, L㥎/え$え;

    .line 6
    .line 7
    invoke-direct {v2, p0, v0, p1}, L㥎/え$え;-><init>(L㥎/え;L㥎/㔜$ࠀ;Landroid/graphics/Typeface;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 11
    .line 12
    .line 13
    return-void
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

.method public final え(I)V
    .registers 5

    .line 1
    iget-object v0, p0, L㥎/え;->え:L㥎/㔜$ࠀ;

    .line 2
    .line 3
    iget-object v1, p0, L㥎/え;->㟽:Landroid/os/Handler;

    .line 4
    .line 5
    new-instance v2, L㥎/え$㟽;

    .line 6
    .line 7
    invoke-direct {v2, p0, v0, p1}, L㥎/え$㟽;-><init>(L㥎/え;L㥎/㔜$ࠀ;I)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 11
    .line 12
    .line 13
    return-void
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

.method public 㟽(L㥎/䅓$䅓;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, L㥎/䅓$䅓;->え()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_c

    .line 6
    .line 7
    iget-object p1, p1, L㥎/䅓$䅓;->え:Landroid/graphics/Typeface;

    .line 8
    .line 9
    invoke-virtual {p0, p1}, L㥎/え;->ࠀ(Landroid/graphics/Typeface;)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_c
    iget p1, p1, L㥎/䅓$䅓;->㟽:I

    .line 14
    .line 15
    invoke-virtual {p0, p1}, L㥎/え;->え(I)V

    .line 16
    .line 17
    .line 18
    return-void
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
