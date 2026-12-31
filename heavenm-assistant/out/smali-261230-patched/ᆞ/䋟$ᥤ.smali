.class public abstract Lᆞ/䋟$ᥤ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᆞ/䋟;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "\u1964"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public ࠀ:Lᆞ/䋟$䅓;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "L\u119e/\u42df$\u4153<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field public ᥤ:I

.field public 㟽:Lᆞ/䋟$䅓;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "L\u119e/\u42df$\u4153<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field public final synthetic 䅓:Lᆞ/䋟;


# direct methods
.method public constructor <init>(Lᆞ/䋟;)V
    .registers 3

    .line 1
    iput-object p1, p0, Lᆞ/䋟$ᥤ;->䅓:Lᆞ/䋟;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p1, Lᆞ/䋟;->ᓤ:Lᆞ/䋟$䅓;

    .line 7
    .line 8
    iget-object v0, v0, Lᆞ/䋟$䅓;->䅓:Lᆞ/䋟$䅓;

    .line 9
    .line 10
    iput-object v0, p0, Lᆞ/䋟$ᥤ;->㟽:Lᆞ/䋟$䅓;

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    iput-object v0, p0, Lᆞ/䋟$ᥤ;->ࠀ:Lᆞ/䋟$䅓;

    .line 14
    .line 15
    iget p1, p1, Lᆞ/䋟;->㔜:I

    .line 16
    .line 17
    iput p1, p0, Lᆞ/䋟$ᥤ;->ᥤ:I

    .line 18
    .line 19
    return-void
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
.method public final hasNext()Z
    .registers 3

    .line 1
    iget-object v0, p0, Lᆞ/䋟$ᥤ;->㟽:Lᆞ/䋟$䅓;

    .line 2
    .line 3
    iget-object v1, p0, Lᆞ/䋟$ᥤ;->䅓:Lᆞ/䋟;

    .line 4
    .line 5
    iget-object v1, v1, Lᆞ/䋟;->ᓤ:Lᆞ/䋟$䅓;

    .line 6
    .line 7
    if-eq v0, v1, :cond_a

    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    return v0

    .line 11
    :cond_a
    const/4 v0, 0x0

    .line 12
    return v0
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

.method public final remove()V
    .registers 4

    .line 1
    iget-object v0, p0, Lᆞ/䋟$ᥤ;->ࠀ:Lᆞ/䋟$䅓;

    .line 2
    .line 3
    if-eqz v0, :cond_14

    .line 4
    .line 5
    iget-object v1, p0, Lᆞ/䋟$ᥤ;->䅓:Lᆞ/䋟;

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    invoke-virtual {v1, v0, v2}, Lᆞ/䋟;->㔜(Lᆞ/䋟$䅓;Z)V

    .line 9
    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput-object v0, p0, Lᆞ/䋟$ᥤ;->ࠀ:Lᆞ/䋟$䅓;

    .line 13
    .line 14
    iget-object v0, p0, Lᆞ/䋟$ᥤ;->䅓:Lᆞ/䋟;

    .line 15
    .line 16
    iget v0, v0, Lᆞ/䋟;->㔜:I

    .line 17
    .line 18
    iput v0, p0, Lᆞ/䋟$ᥤ;->ᥤ:I

    .line 19
    .line 20
    return-void

    .line 21
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 22
    .line 23
    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 24
    .line 25
    .line 26
    throw v0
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

.method public final え()Lᆞ/䋟$䅓;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "L\u119e/\u42df$\u4153<",
            "TK;TV;>;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lᆞ/䋟$ᥤ;->㟽:Lᆞ/䋟$䅓;

    .line 2
    .line 3
    iget-object v1, p0, Lᆞ/䋟$ᥤ;->䅓:Lᆞ/䋟;

    .line 4
    .line 5
    iget-object v2, v1, Lᆞ/䋟;->ᓤ:Lᆞ/䋟$䅓;

    .line 6
    .line 7
    if-eq v0, v2, :cond_1b

    .line 8
    .line 9
    iget v1, v1, Lᆞ/䋟;->㔜:I

    .line 10
    .line 11
    iget v2, p0, Lᆞ/䋟$ᥤ;->ᥤ:I

    .line 12
    .line 13
    if-ne v1, v2, :cond_15

    .line 14
    .line 15
    iget-object v1, v0, Lᆞ/䋟$䅓;->䅓:Lᆞ/䋟$䅓;

    .line 16
    .line 17
    iput-object v1, p0, Lᆞ/䋟$ᥤ;->㟽:Lᆞ/䋟$䅓;

    .line 18
    .line 19
    iput-object v0, p0, Lᆞ/䋟$ᥤ;->ࠀ:Lᆞ/䋟$䅓;

    .line 20
    .line 21
    return-object v0

    .line 22
    :cond_15
    new-instance v0, Ljava/util/ConcurrentModificationException;

    .line 23
    .line 24
    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    .line 25
    .line 26
    .line 27
    throw v0

    .line 28
    :cond_1b
    new-instance v0, Ljava/util/NoSuchElementException;

    .line 29
    .line 30
    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    .line 31
    .line 32
    .line 33
    throw v0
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
