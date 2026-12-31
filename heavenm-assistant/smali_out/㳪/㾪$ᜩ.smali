.class public L㳪/㾪$ᜩ;
.super L㳪/㾪$Խ;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㳪/㾪;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u1729"
.end annotation


# direct methods
.method public constructor <init>(L㳪/㾪;Landroid/view/WindowInsets;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, L㳪/㾪$Խ;-><init>(L㳪/㾪;Landroid/view/WindowInsets;)V

    return-void
.end method

.method public constructor <init>(L㳪/㾪;L㳪/㾪$ᜩ;)V
    .registers 3

    .line 2
    invoke-direct {p0, p1, p2}, L㳪/㾪$Խ;-><init>(L㳪/㾪;L㳪/㾪$Խ;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_4

    .line 3
    .line 4
    return v0

    .line 5
    :cond_4
    instance-of v1, p1, L㳪/㾪$ᜩ;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_a

    .line 9
    .line 10
    return v2

    .line 11
    :cond_a
    check-cast p1, L㳪/㾪$ᜩ;

    .line 12
    .line 13
    iget-object v1, p0, L㳪/㾪$㫗;->ⰼ:Landroid/view/WindowInsets;

    .line 14
    .line 15
    iget-object v3, p1, L㳪/㾪$㫗;->ⰼ:Landroid/view/WindowInsets;

    .line 16
    .line 17
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    if-eqz v1, :cond_21

    .line 22
    .line 23
    iget-object v1, p0, L㳪/㾪$㫗;->㫗:Lᐂ/㫗;

    .line 24
    .line 25
    iget-object p1, p1, L㳪/㾪$㫗;->㫗:Lᐂ/㫗;

    .line 26
    .line 27
    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    if-eqz p1, :cond_21

    .line 32
    .line 33
    return v0

    .line 34
    :cond_21
    return v2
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

.method public hashCode()I
    .registers 2

    .line 1
    iget-object v0, p0, L㳪/㾪$㫗;->ⰼ:Landroid/view/WindowInsets;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/WindowInsets;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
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

.method public ⱍ()L㳪/ฝ;
    .registers 2

    .line 1
    iget-object v0, p0, L㳪/㾪$㫗;->ⰼ:Landroid/view/WindowInsets;

    .line 2
    .line 3
    invoke-static {v0}, L㳪/Ⲵ;->Ⲩ(Landroid/view/WindowInsets;)Landroid/view/DisplayCutout;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, L㳪/ฝ;->䊌(Ljava/lang/Object;)L㳪/ฝ;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    return-object v0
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

.method public Ⲩ()L㳪/㾪;
    .registers 2

    .line 1
    iget-object v0, p0, L㳪/㾪$㫗;->ⰼ:Landroid/view/WindowInsets;

    .line 2
    .line 3
    invoke-static {v0}, L㳪/ⷞ;->Ⲩ(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, L㳪/㾪;->Ṝ(Landroid/view/WindowInsets;)L㳪/㾪;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    return-object v0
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
