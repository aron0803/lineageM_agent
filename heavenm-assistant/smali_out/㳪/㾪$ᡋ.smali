.class public final L㳪/㾪$ᡋ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㳪/㾪;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u184b"
.end annotation


# instance fields
.field public final Ⲩ:L㳪/㾪$ⱍ;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_11

    .line 3
    new-instance v0, L㳪/㾪$䊌;

    invoke-direct {v0}, L㳪/㾪$䊌;-><init>()V

    iput-object v0, p0, L㳪/㾪$ᡋ;->Ⲩ:L㳪/㾪$ⱍ;

    return-void

    :cond_11
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1d

    .line 4
    new-instance v0, L㳪/㾪$㷘;

    invoke-direct {v0}, L㳪/㾪$㷘;-><init>()V

    iput-object v0, p0, L㳪/㾪$ᡋ;->Ⲩ:L㳪/㾪$ⱍ;

    return-void

    .line 5
    :cond_1d
    new-instance v0, L㳪/㾪$ⰼ;

    invoke-direct {v0}, L㳪/㾪$ⰼ;-><init>()V

    iput-object v0, p0, L㳪/㾪$ᡋ;->Ⲩ:L㳪/㾪$ⱍ;

    return-void
.end method

.method public constructor <init>(L㳪/㾪;)V
    .registers 4

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_11

    .line 8
    new-instance v0, L㳪/㾪$䊌;

    invoke-direct {v0, p1}, L㳪/㾪$䊌;-><init>(L㳪/㾪;)V

    iput-object v0, p0, L㳪/㾪$ᡋ;->Ⲩ:L㳪/㾪$ⱍ;

    return-void

    :cond_11
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1d

    .line 9
    new-instance v0, L㳪/㾪$㷘;

    invoke-direct {v0, p1}, L㳪/㾪$㷘;-><init>(L㳪/㾪;)V

    iput-object v0, p0, L㳪/㾪$ᡋ;->Ⲩ:L㳪/㾪$ⱍ;

    return-void

    .line 10
    :cond_1d
    new-instance v0, L㳪/㾪$ⰼ;

    invoke-direct {v0, p1}, L㳪/㾪$ⰼ;-><init>(L㳪/㾪;)V

    iput-object v0, p0, L㳪/㾪$ᡋ;->Ⲩ:L㳪/㾪$ⱍ;

    return-void
.end method


# virtual methods
.method public ᡋ(Lᐂ/㫗;)L㳪/㾪$ᡋ;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget-object v0, p0, L㳪/㾪$ᡋ;->Ⲩ:L㳪/㾪$ⱍ;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, L㳪/㾪$ⱍ;->㷘(Lᐂ/㫗;)V

    .line 4
    .line 5
    .line 6
    return-object p0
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
    .line 44
.end method

.method public ⰼ(Lᐂ/㫗;)L㳪/㾪$ᡋ;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget-object v0, p0, L㳪/㾪$ᡋ;->Ⲩ:L㳪/㾪$ⱍ;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, L㳪/㾪$ⱍ;->ⱍ(Lᐂ/㫗;)V

    .line 4
    .line 5
    .line 6
    return-object p0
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
    .line 44
.end method

.method public Ⲩ()L㳪/㾪;
    .registers 2

    .line 1
    iget-object v0, p0, L㳪/㾪$ᡋ;->Ⲩ:L㳪/㾪$ⱍ;

    .line 2
    .line 3
    invoke-virtual {v0}, L㳪/㾪$ⱍ;->ᡋ()L㳪/㾪;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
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
