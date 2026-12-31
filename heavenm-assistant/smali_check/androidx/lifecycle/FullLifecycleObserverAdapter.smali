.class Landroidx/lifecycle/FullLifecycleObserverAdapter;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/Խ;


# instance fields
.field public final ᡋ:Landroidx/lifecycle/Խ;

.field public final Ⲩ:Landroidx/lifecycle/㷘;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/㷘;Landroidx/lifecycle/Խ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Landroidx/lifecycle/FullLifecycleObserverAdapter;->Ⲩ:Landroidx/lifecycle/㷘;

    .line 5
    .line 6
    iput-object p2, p0, Landroidx/lifecycle/FullLifecycleObserverAdapter;->ᡋ:Landroidx/lifecycle/Խ;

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
.method public 㫗(Landroidx/lifecycle/䅮;Landroidx/lifecycle/ⱍ$ᡋ;)V
    .registers 5

    .line 1
    sget-object v0, Landroidx/lifecycle/FullLifecycleObserverAdapter$Ⲩ;->Ⲩ:[I

    .line 2
    .line 3
    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    aget v0, v0, v1

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_40

    .line 10
    .line 11
    .line 12
    goto :goto_37

    .line 13
    :pswitch_c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 14
    .line 15
    const-string p2, "ON_ANY must not been send by anybody"

    .line 16
    .line 17
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    throw p1

    .line 21
    :pswitch_14
    iget-object v0, p0, Landroidx/lifecycle/FullLifecycleObserverAdapter;->Ⲩ:Landroidx/lifecycle/㷘;

    .line 22
    .line 23
    invoke-interface {v0, p1}, Landroidx/lifecycle/㷘;->Ⲩ(Landroidx/lifecycle/䅮;)V

    .line 24
    .line 25
    .line 26
    goto :goto_37

    .line 27
    :pswitch_1a
    iget-object v0, p0, Landroidx/lifecycle/FullLifecycleObserverAdapter;->Ⲩ:Landroidx/lifecycle/㷘;

    .line 28
    .line 29
    invoke-interface {v0, p1}, Landroidx/lifecycle/㷘;->䊌(Landroidx/lifecycle/䅮;)V

    .line 30
    .line 31
    .line 32
    goto :goto_37

    .line 33
    :pswitch_20
    iget-object v0, p0, Landroidx/lifecycle/FullLifecycleObserverAdapter;->Ⲩ:Landroidx/lifecycle/㷘;

    .line 34
    .line 35
    invoke-interface {v0, p1}, Landroidx/lifecycle/㷘;->ⰼ(Landroidx/lifecycle/䅮;)V

    .line 36
    .line 37
    .line 38
    goto :goto_37

    .line 39
    :pswitch_26
    iget-object v0, p0, Landroidx/lifecycle/FullLifecycleObserverAdapter;->Ⲩ:Landroidx/lifecycle/㷘;

    .line 40
    .line 41
    invoke-interface {v0, p1}, Landroidx/lifecycle/㷘;->ⱍ(Landroidx/lifecycle/䅮;)V

    .line 42
    .line 43
    .line 44
    goto :goto_37

    .line 45
    :pswitch_2c
    iget-object v0, p0, Landroidx/lifecycle/FullLifecycleObserverAdapter;->Ⲩ:Landroidx/lifecycle/㷘;

    .line 46
    .line 47
    invoke-interface {v0, p1}, Landroidx/lifecycle/㷘;->㷘(Landroidx/lifecycle/䅮;)V

    .line 48
    .line 49
    .line 50
    goto :goto_37

    .line 51
    :pswitch_32
    iget-object v0, p0, Landroidx/lifecycle/FullLifecycleObserverAdapter;->Ⲩ:Landroidx/lifecycle/㷘;

    .line 52
    .line 53
    invoke-interface {v0, p1}, Landroidx/lifecycle/㷘;->ᡋ(Landroidx/lifecycle/䅮;)V

    .line 54
    .line 55
    .line 56
    :goto_37
    iget-object v0, p0, Landroidx/lifecycle/FullLifecycleObserverAdapter;->ᡋ:Landroidx/lifecycle/Խ;

    .line 57
    .line 58
    if-eqz v0, :cond_3e

    .line 59
    .line 60
    invoke-interface {v0, p1, p2}, Landroidx/lifecycle/Խ;->㫗(Landroidx/lifecycle/䅮;Landroidx/lifecycle/ⱍ$ᡋ;)V

    .line 61
    .line 62
    .line 63
    :cond_3e
    return-void

    .line 64
    nop

    .line 65
    :pswitch_data_40
    .packed-switch 0x1
        :pswitch_32
        :pswitch_2c
        :pswitch_26
        :pswitch_20
        :pswitch_1a
        :pswitch_14
        :pswitch_c
    .end packed-switch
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
