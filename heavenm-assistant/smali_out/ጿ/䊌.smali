.class public Lጿ/䊌;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lጿ/䊌$ⰼ;,
        Lጿ/䊌$ᡋ;
    }
.end annotation


# static fields
.field public static 䊌:Lጿ/䊌;


# instance fields
.field public final ᡋ:Landroid/os/Handler;

.field public ⰼ:Lጿ/䊌$ⰼ;

.field public final Ⲩ:Ljava/lang/Object;

.field public 㷘:Lጿ/䊌$ⰼ;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/Object;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lጿ/䊌;->Ⲩ:Ljava/lang/Object;

    .line 10
    .line 11
    new-instance v0, Landroid/os/Handler;

    .line 12
    .line 13
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    new-instance v2, Lጿ/䊌$Ⲩ;

    .line 18
    .line 19
    invoke-direct {v2, p0}, Lጿ/䊌$Ⲩ;-><init>(Lጿ/䊌;)V

    .line 20
    .line 21
    .line 22
    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    .line 23
    .line 24
    .line 25
    iput-object v0, p0, Lጿ/䊌;->ᡋ:Landroid/os/Handler;

    .line 26
    .line 27
    return-void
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

.method public static ᡋ()Lጿ/䊌;
    .registers 1

    .line 1
    sget-object v0, Lጿ/䊌;->䊌:Lጿ/䊌;

    .line 2
    .line 3
    if-nez v0, :cond_b

    .line 4
    .line 5
    new-instance v0, Lጿ/䊌;

    .line 6
    .line 7
    invoke-direct {v0}, Lጿ/䊌;-><init>()V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lጿ/䊌;->䊌:Lጿ/䊌;

    .line 11
    .line 12
    :cond_b
    sget-object v0, Lጿ/䊌;->䊌:Lጿ/䊌;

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


# virtual methods
.method public ⰼ(Lጿ/䊌$ⰼ;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lጿ/䊌;->Ⲩ:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lጿ/䊌;->ⰼ:Lጿ/䊌$ⰼ;

    .line 5
    .line 6
    if-eq v1, p1, :cond_e

    .line 7
    .line 8
    iget-object v1, p0, Lጿ/䊌;->㷘:Lጿ/䊌$ⰼ;

    .line 9
    .line 10
    if-ne v1, p1, :cond_12

    .line 11
    .line 12
    goto :goto_e

    .line 13
    :catchall_c
    move-exception p1

    .line 14
    goto :goto_14

    .line 15
    :cond_e
    :goto_e
    const/4 v1, 0x2

    .line 16
    invoke-virtual {p0, p1, v1}, Lጿ/䊌;->Ⲩ(Lጿ/䊌$ⰼ;I)Z

    .line 17
    .line 18
    .line 19
    :cond_12
    monitor-exit v0

    .line 20
    return-void

    .line 21
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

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

.method public ⱍ(Lጿ/䊌$ᡋ;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lጿ/䊌;->Ⲩ:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0, p1}, Lጿ/䊌;->㷘(Lጿ/䊌$ᡋ;)Z

    .line 5
    .line 6
    .line 7
    move-result p1

    .line 8
    if-eqz p1, :cond_18

    .line 9
    .line 10
    iget-object p1, p0, Lጿ/䊌;->ⰼ:Lጿ/䊌$ⰼ;

    .line 11
    .line 12
    iget-boolean v1, p1, Lጿ/䊌$ⰼ;->ⰼ:Z

    .line 13
    .line 14
    if-eqz v1, :cond_18

    .line 15
    .line 16
    const/4 v1, 0x0

    .line 17
    iput-boolean v1, p1, Lጿ/䊌$ⰼ;->ⰼ:Z

    .line 18
    .line 19
    invoke-virtual {p0, p1}, Lጿ/䊌;->㫗(Lጿ/䊌$ⰼ;)V

    .line 20
    .line 21
    .line 22
    goto :goto_18

    .line 23
    :catchall_16
    move-exception p1

    .line 24
    goto :goto_1a

    .line 25
    :cond_18
    :goto_18
    monitor-exit v0

    .line 26
    return-void

    .line 27
    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_16

    .line 28
    throw p1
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

.method public final Ⲩ(Lጿ/䊌$ⰼ;I)Z
    .registers 5

    .line 1
    iget-object v0, p1, Lጿ/䊌$ⰼ;->Ⲩ:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lጿ/䊌$ᡋ;

    .line 8
    .line 9
    if-eqz v0, :cond_14

    .line 10
    .line 11
    iget-object v1, p0, Lጿ/䊌;->ᡋ:Landroid/os/Handler;

    .line 12
    .line 13
    invoke-virtual {v1, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    invoke-interface {v0, p2}, Lጿ/䊌$ᡋ;->Ⲩ(I)V

    .line 17
    .line 18
    .line 19
    const/4 p1, 0x1

    .line 20
    return p1

    .line 21
    :cond_14
    const/4 p1, 0x0

    .line 22
    return p1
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

.method public final 㫗(Lጿ/䊌$ⰼ;)V
    .registers 6

    .line 1
    iget v0, p1, Lጿ/䊌$ⰼ;->ᡋ:I

    .line 2
    .line 3
    const/4 v1, -0x2

    .line 4
    if-ne v0, v1, :cond_6

    .line 5
    .line 6
    return-void

    .line 7
    :cond_6
    if-lez v0, :cond_9

    .line 8
    .line 9
    goto :goto_11

    .line 10
    :cond_9
    const/4 v1, -0x1

    .line 11
    if-ne v0, v1, :cond_f

    .line 12
    .line 13
    const/16 v0, 0x5dc

    .line 14
    .line 15
    goto :goto_11

    .line 16
    :cond_f
    const/16 v0, 0xabe

    .line 17
    .line 18
    :goto_11
    iget-object v1, p0, Lጿ/䊌;->ᡋ:Landroid/os/Handler;

    .line 19
    .line 20
    invoke-virtual {v1, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    iget-object v1, p0, Lጿ/䊌;->ᡋ:Landroid/os/Handler;

    .line 24
    .line 25
    const/4 v2, 0x0

    .line 26
    invoke-static {v1, v2, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    int-to-long v2, v0

    .line 31
    invoke-virtual {v1, p1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 32
    .line 33
    .line 34
    return-void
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

.method public final 㷘(Lጿ/䊌$ᡋ;)Z
    .registers 3

    .line 1
    iget-object v0, p0, Lጿ/䊌;->ⰼ:Lጿ/䊌$ⰼ;

    .line 2
    .line 3
    if-eqz v0, :cond_c

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lጿ/䊌$ⰼ;->Ⲩ(Lጿ/䊌$ᡋ;)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-eqz p1, :cond_c

    .line 10
    .line 11
    const/4 p1, 0x1

    .line 12
    return p1

    .line 13
    :cond_c
    const/4 p1, 0x0

    .line 14
    return p1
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

.method public 䊌(Lጿ/䊌$ᡋ;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lጿ/䊌;->Ⲩ:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0, p1}, Lጿ/䊌;->㷘(Lጿ/䊌$ᡋ;)Z

    .line 5
    .line 6
    .line 7
    move-result p1

    .line 8
    if-eqz p1, :cond_1a

    .line 9
    .line 10
    iget-object p1, p0, Lጿ/䊌;->ⰼ:Lጿ/䊌$ⰼ;

    .line 11
    .line 12
    iget-boolean v1, p1, Lጿ/䊌$ⰼ;->ⰼ:Z

    .line 13
    .line 14
    if-nez v1, :cond_1a

    .line 15
    .line 16
    const/4 v1, 0x1

    .line 17
    iput-boolean v1, p1, Lጿ/䊌$ⰼ;->ⰼ:Z

    .line 18
    .line 19
    iget-object v1, p0, Lጿ/䊌;->ᡋ:Landroid/os/Handler;

    .line 20
    .line 21
    invoke-virtual {v1, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    goto :goto_1a

    .line 25
    :catchall_18
    move-exception p1

    .line 26
    goto :goto_1c

    .line 27
    :cond_1a
    :goto_1a
    monitor-exit v0

    .line 28
    return-void

    .line 29
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_18

    .line 30
    throw p1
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
