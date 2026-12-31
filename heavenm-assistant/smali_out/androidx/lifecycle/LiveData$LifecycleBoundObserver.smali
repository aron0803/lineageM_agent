.class Landroidx/lifecycle/LiveData$LifecycleBoundObserver;
.super Landroidx/lifecycle/LiveData$ⰼ;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/Խ;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/lifecycle/LiveData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LifecycleBoundObserver"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/lifecycle/LiveData<",
        "TT;>.\u2c3c;",
        "Landroidx/lifecycle/\u053d;"
    }
.end annotation


# instance fields
.field public final synthetic ⱍ:Landroidx/lifecycle/LiveData;

.field public final 䊌:Landroidx/lifecycle/䅮;


# virtual methods
.method public ᜩ()V
    .registers 2

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->䊌:Landroidx/lifecycle/䅮;

    .line 2
    .line 3
    invoke-interface {v0}, Landroidx/lifecycle/䅮;->Ⲩ()Landroidx/lifecycle/ⱍ;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0, p0}, Landroidx/lifecycle/ⱍ;->ⰼ(Landroidx/lifecycle/ᜩ;)V

    .line 8
    .line 9
    .line 10
    return-void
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

.method public 㫗(Landroidx/lifecycle/䅮;Landroidx/lifecycle/ⱍ$ᡋ;)V
    .registers 4

    .line 1
    iget-object p1, p0, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->䊌:Landroidx/lifecycle/䅮;

    .line 2
    .line 3
    invoke-interface {p1}, Landroidx/lifecycle/䅮;->Ⲩ()Landroidx/lifecycle/ⱍ;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p1}, Landroidx/lifecycle/ⱍ;->ᡋ()Landroidx/lifecycle/ⱍ$ⰼ;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    sget-object p2, Landroidx/lifecycle/ⱍ$ⰼ;->ᡋ:Landroidx/lifecycle/ⱍ$ⰼ;

    .line 12
    .line 13
    if-ne p1, p2, :cond_16

    .line 14
    .line 15
    iget-object p1, p0, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->ⱍ:Landroidx/lifecycle/LiveData;

    .line 16
    .line 17
    iget-object p2, p0, Landroidx/lifecycle/LiveData$ⰼ;->Ⲩ:Landroidx/lifecycle/ܓ;

    .line 18
    .line 19
    invoke-virtual {p1, p2}, Landroidx/lifecycle/LiveData;->Խ(Landroidx/lifecycle/ܓ;)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :cond_16
    const/4 p2, 0x0

    .line 24
    :goto_17
    if-eq p2, p1, :cond_2e

    .line 25
    .line 26
    invoke-virtual {p0}, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->䅮()Z

    .line 27
    .line 28
    .line 29
    move-result p2

    .line 30
    invoke-virtual {p0, p2}, Landroidx/lifecycle/LiveData$ⰼ;->Խ(Z)V

    .line 31
    .line 32
    .line 33
    iget-object p2, p0, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->䊌:Landroidx/lifecycle/䅮;

    .line 34
    .line 35
    invoke-interface {p2}, Landroidx/lifecycle/䅮;->Ⲩ()Landroidx/lifecycle/ⱍ;

    .line 36
    .line 37
    .line 38
    move-result-object p2

    .line 39
    invoke-virtual {p2}, Landroidx/lifecycle/ⱍ;->ᡋ()Landroidx/lifecycle/ⱍ$ⰼ;

    .line 40
    .line 41
    .line 42
    move-result-object p2

    .line 43
    move-object v0, p2

    .line 44
    move-object p2, p1

    .line 45
    move-object p1, v0

    .line 46
    goto :goto_17

    .line 47
    :cond_2e
    return-void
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

.method public 䅮()Z
    .registers 3

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/LiveData$LifecycleBoundObserver;->䊌:Landroidx/lifecycle/䅮;

    .line 2
    .line 3
    invoke-interface {v0}, Landroidx/lifecycle/䅮;->Ⲩ()Landroidx/lifecycle/ⱍ;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Landroidx/lifecycle/ⱍ;->ᡋ()Landroidx/lifecycle/ⱍ$ⰼ;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sget-object v1, Landroidx/lifecycle/ⱍ$ⰼ;->䊌:Landroidx/lifecycle/ⱍ$ⰼ;

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Landroidx/lifecycle/ⱍ$ⰼ;->ᡋ(Landroidx/lifecycle/ⱍ$ⰼ;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    return v0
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
