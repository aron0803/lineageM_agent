.class Landroidx/fragment/app/FragmentManager$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/Խ;


# instance fields
.field public final synthetic ᡋ:Landroidx/lifecycle/ⱍ;

.field public final synthetic ⰼ:Landroidx/fragment/app/ᠰ;

.field public final synthetic Ⲩ:Ljava/lang/String;


# virtual methods
.method public 㫗(Landroidx/lifecycle/䅮;Landroidx/lifecycle/ⱍ$ᡋ;)V
    .registers 4

    .line 1
    sget-object p1, Landroidx/lifecycle/ⱍ$ᡋ;->ON_START:Landroidx/lifecycle/ⱍ$ᡋ;

    .line 2
    .line 3
    if-ne p2, p1, :cond_17

    .line 4
    .line 5
    iget-object p1, p0, Landroidx/fragment/app/FragmentManager$6;->ⰼ:Landroidx/fragment/app/ᠰ;

    .line 6
    .line 7
    invoke-static {p1}, Landroidx/fragment/app/ᠰ;->Ⲩ(Landroidx/fragment/app/ᠰ;)Ljava/util/Map;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager$6;->Ⲩ:Ljava/lang/String;

    .line 12
    .line 13
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    check-cast p1, Landroid/os/Bundle;

    .line 18
    .line 19
    if-nez p1, :cond_15

    .line 20
    .line 21
    goto :goto_17

    .line 22
    :cond_15
    const/4 p1, 0x0

    .line 23
    throw p1

    .line 24
    :cond_17
    :goto_17
    sget-object p1, Landroidx/lifecycle/ⱍ$ᡋ;->ON_DESTROY:Landroidx/lifecycle/ⱍ$ᡋ;

    .line 25
    .line 26
    if-ne p2, p1, :cond_2b

    .line 27
    .line 28
    iget-object p1, p0, Landroidx/fragment/app/FragmentManager$6;->ᡋ:Landroidx/lifecycle/ⱍ;

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Landroidx/lifecycle/ⱍ;->ⰼ(Landroidx/lifecycle/ᜩ;)V

    .line 31
    .line 32
    .line 33
    iget-object p1, p0, Landroidx/fragment/app/FragmentManager$6;->ⰼ:Landroidx/fragment/app/ᠰ;

    .line 34
    .line 35
    invoke-static {p1}, Landroidx/fragment/app/ᠰ;->ᡋ(Landroidx/fragment/app/ᠰ;)Ljava/util/Map;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    iget-object p2, p0, Landroidx/fragment/app/FragmentManager$6;->Ⲩ:Ljava/lang/String;

    .line 40
    .line 41
    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    :cond_2b
    return-void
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
