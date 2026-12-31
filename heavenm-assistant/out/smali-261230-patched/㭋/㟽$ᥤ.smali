.class public L㭋/㟽$ᥤ;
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
    accessFlags = 0x1
    name = "\u1964"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;",
        "L\u3b4b/\u37fd$\u351c<",
        "TK;TV;>;"
    }
.end annotation


# instance fields
.field public ࠀ:Z

.field public final synthetic ᥤ:L㭋/㟽;

.field public 㟽:L㭋/㟽$ࠀ;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "L\u3b4b/\u37fd$\u0800<",
            "TK;TV;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(L㭋/㟽;)V
    .registers 2

    .line 1
    iput-object p1, p0, L㭋/㟽$ᥤ;->ᥤ:L㭋/㟽;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 p1, 0x1

    .line 7
    iput-boolean p1, p0, L㭋/㟽$ᥤ;->ࠀ:Z

    .line 8
    .line 9
    return-void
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
.end method


# virtual methods
.method public hasNext()Z
    .registers 4

    .line 1
    iget-boolean v0, p0, L㭋/㟽$ᥤ;->ࠀ:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    if-eqz v0, :cond_e

    .line 6
    .line 7
    iget-object v0, p0, L㭋/㟽$ᥤ;->ᥤ:L㭋/㟽;

    .line 8
    .line 9
    iget-object v0, v0, L㭋/㟽;->㟽:L㭋/㟽$ࠀ;

    .line 10
    .line 11
    if-eqz v0, :cond_d

    .line 12
    .line 13
    return v2

    .line 14
    :cond_d
    return v1

    .line 15
    :cond_e
    iget-object v0, p0, L㭋/㟽$ᥤ;->㟽:L㭋/㟽$ࠀ;

    .line 16
    .line 17
    if-eqz v0, :cond_17

    .line 18
    .line 19
    iget-object v0, v0, L㭋/㟽$ࠀ;->ᥤ:L㭋/㟽$ࠀ;

    .line 20
    .line 21
    if-eqz v0, :cond_17

    .line 22
    .line 23
    return v2

    .line 24
    :cond_17
    return v1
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
    invoke-virtual {p0}, L㭋/㟽$ᥤ;->㟽()Ljava/util/Map$Entry;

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
    iget-object v0, p0, L㭋/㟽$ᥤ;->㟽:L㭋/㟽$ࠀ;

    .line 2
    .line 3
    if-ne p1, v0, :cond_f

    .line 4
    .line 5
    iget-object p1, v0, L㭋/㟽$ࠀ;->䅓:L㭋/㟽$ࠀ;

    .line 6
    .line 7
    iput-object p1, p0, L㭋/㟽$ᥤ;->㟽:L㭋/㟽$ࠀ;

    .line 8
    .line 9
    if-nez p1, :cond_c

    .line 10
    .line 11
    const/4 p1, 0x1

    .line 12
    goto :goto_d

    .line 13
    :cond_c
    const/4 p1, 0x0

    .line 14
    :goto_d
    iput-boolean p1, p0, L㭋/㟽$ᥤ;->ࠀ:Z

    .line 15
    .line 16
    :cond_f
    return-void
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

.method public 㟽()Ljava/util/Map$Entry;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;"
        }
    .end annotation

    .line 1
    iget-boolean v0, p0, L㭋/㟽$ᥤ;->ࠀ:Z

    .line 2
    .line 3
    if-eqz v0, :cond_e

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, L㭋/㟽$ᥤ;->ࠀ:Z

    .line 7
    .line 8
    iget-object v0, p0, L㭋/㟽$ᥤ;->ᥤ:L㭋/㟽;

    .line 9
    .line 10
    iget-object v0, v0, L㭋/㟽;->㟽:L㭋/㟽$ࠀ;

    .line 11
    .line 12
    iput-object v0, p0, L㭋/㟽$ᥤ;->㟽:L㭋/㟽$ࠀ;

    .line 13
    .line 14
    goto :goto_18

    .line 15
    :cond_e
    iget-object v0, p0, L㭋/㟽$ᥤ;->㟽:L㭋/㟽$ࠀ;

    .line 16
    .line 17
    if-eqz v0, :cond_15

    .line 18
    .line 19
    iget-object v0, v0, L㭋/㟽$ࠀ;->ᥤ:L㭋/㟽$ࠀ;

    .line 20
    .line 21
    goto :goto_16

    .line 22
    :cond_15
    const/4 v0, 0x0

    .line 23
    :goto_16
    iput-object v0, p0, L㭋/㟽$ᥤ;->㟽:L㭋/㟽$ࠀ;

    .line 24
    .line 25
    :goto_18
    iget-object v0, p0, L㭋/㟽$ᥤ;->㟽:L㭋/㟽$ࠀ;

    .line 26
    .line 27
    return-object v0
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
