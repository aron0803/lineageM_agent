.class public Landroidx/lifecycle/㾪;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/lifecycle/㾪$㟽;,
        Landroidx/lifecycle/㾪$ࠀ;,
        Landroidx/lifecycle/㾪$え;
    }
.end annotation


# instance fields
.field public final え:Landroidx/lifecycle/㾪$え;

.field public final 㟽:Landroidx/lifecycle/㒄;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/㒄;Landroidx/lifecycle/㾪$え;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Landroidx/lifecycle/㾪;->え:Landroidx/lifecycle/㾪$え;

    .line 5
    .line 6
    iput-object p1, p0, Landroidx/lifecycle/㾪;->㟽:Landroidx/lifecycle/㒄;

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
.method public え(Ljava/lang/Class;)Landroidx/lifecycle/ԋ;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroidx/lifecycle/\u050b;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_1c

    .line 6
    .line 7
    new-instance v1, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 10
    .line 11
    .line 12
    const-string v2, "androidx.lifecycle.ViewModelProvider.DefaultKey:"

    .line 13
    .line 14
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-virtual {p0, v0, p1}, Landroidx/lifecycle/㾪;->㟽(Ljava/lang/String;Ljava/lang/Class;)Landroidx/lifecycle/ԋ;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    return-object p1

    .line 29
    :cond_1c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 30
    .line 31
    const-string v0, "Local and anonymous classes can not be ViewModels"

    .line 32
    .line 33
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    throw p1
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method

.method public 㟽(Ljava/lang/String;Ljava/lang/Class;)Landroidx/lifecycle/ԋ;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroidx/lifecycle/\u050b;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/㾪;->㟽:Landroidx/lifecycle/㒄;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Landroidx/lifecycle/㒄;->㟽(Ljava/lang/String;)Landroidx/lifecycle/ԋ;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {p2, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_18

    .line 12
    .line 13
    iget-object p1, p0, Landroidx/lifecycle/㾪;->え:Landroidx/lifecycle/㾪$え;

    .line 14
    .line 15
    instance-of p2, p1, Landroidx/lifecycle/㾪$ࠀ;

    .line 16
    .line 17
    if-eqz p2, :cond_17

    .line 18
    .line 19
    check-cast p1, Landroidx/lifecycle/㾪$ࠀ;

    .line 20
    .line 21
    invoke-virtual {p1, v0}, Landroidx/lifecycle/㾪$ࠀ;->㟽(Landroidx/lifecycle/ԋ;)V

    .line 22
    .line 23
    .line 24
    :cond_17
    return-object v0

    .line 25
    :cond_18
    iget-object v0, p0, Landroidx/lifecycle/㾪;->え:Landroidx/lifecycle/㾪$え;

    .line 26
    .line 27
    instance-of v1, v0, Landroidx/lifecycle/㾪$㟽;

    .line 28
    .line 29
    if-eqz v1, :cond_25

    .line 30
    .line 31
    check-cast v0, Landroidx/lifecycle/㾪$㟽;

    .line 32
    .line 33
    invoke-virtual {v0, p1, p2}, Landroidx/lifecycle/㾪$㟽;->ࠀ(Ljava/lang/String;Ljava/lang/Class;)Landroidx/lifecycle/ԋ;

    .line 34
    .line 35
    .line 36
    move-result-object p2

    .line 37
    goto :goto_29

    .line 38
    :cond_25
    invoke-interface {v0, p2}, Landroidx/lifecycle/㾪$え;->え(Ljava/lang/Class;)Landroidx/lifecycle/ԋ;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    :goto_29
    iget-object v0, p0, Landroidx/lifecycle/㾪;->㟽:Landroidx/lifecycle/㒄;

    .line 43
    .line 44
    invoke-virtual {v0, p1, p2}, Landroidx/lifecycle/㒄;->ᥤ(Ljava/lang/String;Landroidx/lifecycle/ԋ;)V

    .line 45
    .line 46
    .line 47
    return-object p2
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
