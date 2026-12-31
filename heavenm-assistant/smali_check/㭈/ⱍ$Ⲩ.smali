.class public L㭈/ⱍ$Ⲩ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements L㭈/ᡋ$Ⲩ;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㭈/ⱍ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u2ca8"
.end annotation


# instance fields
.field public final ᡋ:Landroid/content/Context;

.field public final ⰼ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "L\u3b48/\u2c4d;",
            ">;"
        }
    .end annotation
.end field

.field public final Ⲩ:Landroid/view/ActionMode$Callback;

.field public final 㷘:L䅗/㫗;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "L\u4157/\u3ad7<",
            "Landroid/view/Menu;",
            "Landroid/view/Menu;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ActionMode$Callback;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, L㭈/ⱍ$Ⲩ;->ᡋ:Landroid/content/Context;

    .line 5
    .line 6
    iput-object p2, p0, L㭈/ⱍ$Ⲩ;->Ⲩ:Landroid/view/ActionMode$Callback;

    .line 7
    .line 8
    new-instance p1, Ljava/util/ArrayList;

    .line 9
    .line 10
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p1, p0, L㭈/ⱍ$Ⲩ;->ⰼ:Ljava/util/ArrayList;

    .line 14
    .line 15
    new-instance p1, L䅗/㫗;

    .line 16
    .line 17
    invoke-direct {p1}, L䅗/㫗;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object p1, p0, L㭈/ⱍ$Ⲩ;->㷘:L䅗/㫗;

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
.method public ᡋ(L㭈/ᡋ;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㭈/ⱍ$Ⲩ;->Ⲩ:Landroid/view/ActionMode$Callback;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, L㭈/ⱍ$Ⲩ;->䊌(L㭈/ᡋ;)Landroid/view/ActionMode;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-interface {v0, p1}, Landroid/view/ActionMode$Callback;->onDestroyActionMode(Landroid/view/ActionMode;)V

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
    .line 44
.end method

.method public ⰼ(L㭈/ᡋ;Landroid/view/Menu;)Z
    .registers 4

    .line 1
    iget-object v0, p0, L㭈/ⱍ$Ⲩ;->Ⲩ:Landroid/view/ActionMode$Callback;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, L㭈/ⱍ$Ⲩ;->䊌(L㭈/ᡋ;)Landroid/view/ActionMode;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p2}, L㭈/ⱍ$Ⲩ;->ⱍ(Landroid/view/Menu;)Landroid/view/Menu;

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    invoke-interface {v0, p1, p2}, Landroid/view/ActionMode$Callback;->onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    return p1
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

.method public final ⱍ(Landroid/view/Menu;)Landroid/view/Menu;
    .registers 5

    .line 1
    iget-object v0, p0, L㭈/ⱍ$Ⲩ;->㷘:L䅗/㫗;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, L䅗/㫗;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Landroid/view/Menu;

    .line 8
    .line 9
    if-nez v0, :cond_19

    .line 10
    .line 11
    new-instance v0, L㿊/䊌;

    .line 12
    .line 13
    iget-object v1, p0, L㭈/ⱍ$Ⲩ;->ᡋ:Landroid/content/Context;

    .line 14
    .line 15
    move-object v2, p1

    .line 16
    check-cast v2, Lϖ/Ⲩ;

    .line 17
    .line 18
    invoke-direct {v0, v1, v2}, L㿊/䊌;-><init>(Landroid/content/Context;Lϖ/Ⲩ;)V

    .line 19
    .line 20
    .line 21
    iget-object v1, p0, L㭈/ⱍ$Ⲩ;->㷘:L䅗/㫗;

    .line 22
    .line 23
    invoke-virtual {v1, p1, v0}, L䅗/㫗;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    :cond_19
    return-object v0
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

.method public Ⲩ(L㭈/ᡋ;Landroid/view/Menu;)Z
    .registers 4

    .line 1
    iget-object v0, p0, L㭈/ⱍ$Ⲩ;->Ⲩ:Landroid/view/ActionMode$Callback;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, L㭈/ⱍ$Ⲩ;->䊌(L㭈/ᡋ;)Landroid/view/ActionMode;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p2}, L㭈/ⱍ$Ⲩ;->ⱍ(Landroid/view/Menu;)Landroid/view/Menu;

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    invoke-interface {v0, p1, p2}, Landroid/view/ActionMode$Callback;->onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    return p1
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

.method public 㷘(L㭈/ᡋ;Landroid/view/MenuItem;)Z
    .registers 6

    .line 1
    iget-object v0, p0, L㭈/ⱍ$Ⲩ;->Ⲩ:Landroid/view/ActionMode$Callback;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, L㭈/ⱍ$Ⲩ;->䊌(L㭈/ᡋ;)Landroid/view/ActionMode;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    new-instance v1, L㿊/ⰼ;

    .line 8
    .line 9
    iget-object v2, p0, L㭈/ⱍ$Ⲩ;->ᡋ:Landroid/content/Context;

    .line 10
    .line 11
    check-cast p2, Lϖ/ᡋ;

    .line 12
    .line 13
    invoke-direct {v1, v2, p2}, L㿊/ⰼ;-><init>(Landroid/content/Context;Lϖ/ᡋ;)V

    .line 14
    .line 15
    .line 16
    invoke-interface {v0, p1, v1}, Landroid/view/ActionMode$Callback;->onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    return p1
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

.method public 䊌(L㭈/ᡋ;)Landroid/view/ActionMode;
    .registers 6

    .line 1
    iget-object v0, p0, L㭈/ⱍ$Ⲩ;->ⰼ:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    :goto_7
    if-ge v1, v0, :cond_1b

    .line 9
    .line 10
    iget-object v2, p0, L㭈/ⱍ$Ⲩ;->ⰼ:Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    check-cast v2, L㭈/ⱍ;

    .line 17
    .line 18
    if-eqz v2, :cond_18

    .line 19
    .line 20
    iget-object v3, v2, L㭈/ⱍ;->ᡋ:L㭈/ᡋ;

    .line 21
    .line 22
    if-ne v3, p1, :cond_18

    .line 23
    .line 24
    return-object v2

    .line 25
    :cond_18
    add-int/lit8 v1, v1, 0x1

    .line 26
    .line 27
    goto :goto_7

    .line 28
    :cond_1b
    new-instance v0, L㭈/ⱍ;

    .line 29
    .line 30
    iget-object v1, p0, L㭈/ⱍ$Ⲩ;->ᡋ:Landroid/content/Context;

    .line 31
    .line 32
    invoke-direct {v0, v1, p1}, L㭈/ⱍ;-><init>(Landroid/content/Context;L㭈/ᡋ;)V

    .line 33
    .line 34
    .line 35
    iget-object p1, p0, L㭈/ⱍ$Ⲩ;->ⰼ:Ljava/util/ArrayList;

    .line 36
    .line 37
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    return-object v0
    .line 41
    .line 42
    .line 43
    .line 44
.end method
