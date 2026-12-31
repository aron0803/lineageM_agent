.class public abstract L㭋/㟽$䅓;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;
.implements L㭋/㟽$㔜;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㭋/㟽;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "\u4153"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;",
        "L\u3b4b/\u37fd$\u351c<",
        "TK;TV;>;"
    }
.end annotation


# instance fields
.field public ࠀ:L㭋/㟽$ࠀ;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "L\u3b4b/\u37fd$\u0800<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field public 㟽:L㭋/㟽$ࠀ;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "L\u3b4b/\u37fd$\u0800<",
            "TK;TV;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(L㭋/㟽$ࠀ;L㭋/㟽$ࠀ;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "L\u3b4b/\u37fd$\u0800<",
            "TK;TV;>;",
            "L\u3b4b/\u37fd$\u0800<",
            "TK;TV;>;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, L㭋/㟽$䅓;->㟽:L㭋/㟽$ࠀ;

    .line 5
    .line 6
    iput-object p1, p0, L㭋/㟽$䅓;->ࠀ:L㭋/㟽$ࠀ;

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
.method public hasNext()Z
    .registers 2

    .line 1
    iget-object v0, p0, L㭋/㟽$䅓;->ࠀ:L㭋/㟽$ࠀ;

    .line 2
    .line 3
    if-eqz v0, :cond_6

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    return v0

    .line 7
    :cond_6
    const/4 v0, 0x0

    .line 8
    return v0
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

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, L㭋/㟽$䅓;->ᥤ()Ljava/util/Map$Entry;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    return-object v0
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

.method public abstract ࠀ(L㭋/㟽$ࠀ;)L㭋/㟽$ࠀ;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "L\u3b4b/\u37fd$\u0800<",
            "TK;TV;>;)",
            "L\u3b4b/\u37fd$\u0800<",
            "TK;TV;>;"
        }
    .end annotation
.end method

.method public ᥤ()Ljava/util/Map$Entry;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, L㭋/㟽$䅓;->ࠀ:L㭋/㟽$ࠀ;

    .line 2
    .line 3
    invoke-virtual {p0}, L㭋/㟽$䅓;->䅓()L㭋/㟽$ࠀ;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    iput-object v1, p0, L㭋/㟽$䅓;->ࠀ:L㭋/㟽$ࠀ;

    .line 8
    .line 9
    return-object v0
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

.method public え(L㭋/㟽$ࠀ;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "L\u3b4b/\u37fd$\u0800<",
            "TK;TV;>;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, L㭋/㟽$䅓;->㟽:L㭋/㟽$ࠀ;

    .line 2
    .line 3
    if-ne v0, p1, :cond_d

    .line 4
    .line 5
    iget-object v0, p0, L㭋/㟽$䅓;->ࠀ:L㭋/㟽$ࠀ;

    .line 6
    .line 7
    if-ne p1, v0, :cond_d

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    iput-object v0, p0, L㭋/㟽$䅓;->ࠀ:L㭋/㟽$ࠀ;

    .line 11
    .line 12
    iput-object v0, p0, L㭋/㟽$䅓;->㟽:L㭋/㟽$ࠀ;

    .line 13
    .line 14
    :cond_d
    iget-object v0, p0, L㭋/㟽$䅓;->㟽:L㭋/㟽$ࠀ;

    .line 15
    .line 16
    if-ne v0, p1, :cond_17

    .line 17
    .line 18
    invoke-virtual {p0, v0}, L㭋/㟽$䅓;->㟽(L㭋/㟽$ࠀ;)L㭋/㟽$ࠀ;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    iput-object v0, p0, L㭋/㟽$䅓;->㟽:L㭋/㟽$ࠀ;

    .line 23
    .line 24
    :cond_17
    iget-object v0, p0, L㭋/㟽$䅓;->ࠀ:L㭋/㟽$ࠀ;

    .line 25
    .line 26
    if-ne v0, p1, :cond_21

    .line 27
    .line 28
    invoke-virtual {p0}, L㭋/㟽$䅓;->䅓()L㭋/㟽$ࠀ;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    iput-object p1, p0, L㭋/㟽$䅓;->ࠀ:L㭋/㟽$ࠀ;

    .line 33
    .line 34
    :cond_21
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

.method public abstract 㟽(L㭋/㟽$ࠀ;)L㭋/㟽$ࠀ;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "L\u3b4b/\u37fd$\u0800<",
            "TK;TV;>;)",
            "L\u3b4b/\u37fd$\u0800<",
            "TK;TV;>;"
        }
    .end annotation
.end method

.method public final 䅓()L㭋/㟽$ࠀ;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "L\u3b4b/\u37fd$\u0800<",
            "TK;TV;>;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, L㭋/㟽$䅓;->ࠀ:L㭋/㟽$ࠀ;

    .line 2
    .line 3
    iget-object v1, p0, L㭋/㟽$䅓;->㟽:L㭋/㟽$ࠀ;

    .line 4
    .line 5
    if-eq v0, v1, :cond_e

    .line 6
    .line 7
    if-nez v1, :cond_9

    .line 8
    .line 9
    goto :goto_e

    .line 10
    :cond_9
    invoke-virtual {p0, v0}, L㭋/㟽$䅓;->ࠀ(L㭋/㟽$ࠀ;)L㭋/㟽$ࠀ;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    return-object v0

    .line 15
    :cond_e
    :goto_e
    const/4 v0, 0x0

    .line 16
    return-object v0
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
