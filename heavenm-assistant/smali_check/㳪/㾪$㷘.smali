.class public L㳪/㾪$㷘;
.super L㳪/㾪$ⱍ;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㳪/㾪;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u3dd8"
.end annotation


# instance fields
.field public final ⰼ:Landroid/view/WindowInsets$Builder;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, L㳪/㾪$ⱍ;-><init>()V

    .line 2
    invoke-static {}, L㳪/䄒;->Ⲩ()Landroid/view/WindowInsets$Builder;

    move-result-object v0

    iput-object v0, p0, L㳪/㾪$㷘;->ⰼ:Landroid/view/WindowInsets$Builder;

    return-void
.end method

.method public constructor <init>(L㳪/㾪;)V
    .registers 2

    .line 3
    invoke-direct {p0, p1}, L㳪/㾪$ⱍ;-><init>(L㳪/㾪;)V

    .line 4
    invoke-virtual {p1}, L㳪/㾪;->㬸()Landroid/view/WindowInsets;

    move-result-object p1

    if-eqz p1, :cond_e

    .line 5
    invoke-static {p1}, L㳪/䈻;->Ⲩ(Landroid/view/WindowInsets;)Landroid/view/WindowInsets$Builder;

    move-result-object p1

    goto :goto_12

    .line 6
    :cond_e
    invoke-static {}, L㳪/䄒;->Ⲩ()Landroid/view/WindowInsets$Builder;

    move-result-object p1

    :goto_12
    iput-object p1, p0, L㳪/㾪$㷘;->ⰼ:Landroid/view/WindowInsets$Builder;

    return-void
.end method


# virtual methods
.method public ᡋ()L㳪/㾪;
    .registers 3

    .line 1
    invoke-virtual {p0}, L㳪/㾪$ⱍ;->Ⲩ()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, L㳪/㾪$㷘;->ⰼ:Landroid/view/WindowInsets$Builder;

    .line 5
    .line 6
    invoke-static {v0}, L㳪/ڙ;->Ⲩ(Landroid/view/WindowInsets$Builder;)Landroid/view/WindowInsets;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-static {v0}, L㳪/㾪;->Ṝ(Landroid/view/WindowInsets;)L㳪/㾪;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    iget-object v1, p0, L㳪/㾪$ⱍ;->ᡋ:[Lᐂ/㫗;

    .line 15
    .line 16
    invoke-virtual {v0, v1}, L㳪/㾪;->䅗([Lᐂ/㫗;)V

    .line 17
    .line 18
    .line 19
    return-object v0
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

.method public ⰼ(Lᐂ/㫗;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㳪/㾪$㷘;->ⰼ:Landroid/view/WindowInsets$Builder;

    .line 2
    .line 3
    invoke-virtual {p1}, Lᐂ/㫗;->䊌()Landroid/graphics/Insets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {v0, p1}, L㳪/㵑;->Ⲩ(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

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

.method public ⱍ(Lᐂ/㫗;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㳪/㾪$㷘;->ⰼ:Landroid/view/WindowInsets$Builder;

    .line 2
    .line 3
    invoke-virtual {p1}, Lᐂ/㫗;->䊌()Landroid/graphics/Insets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {v0, p1}, L㳪/䆚;->Ⲩ(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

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

.method public 㫗(Lᐂ/㫗;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㳪/㾪$㷘;->ⰼ:Landroid/view/WindowInsets$Builder;

    .line 2
    .line 3
    invoke-virtual {p1}, Lᐂ/㫗;->䊌()Landroid/graphics/Insets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {v0, p1}, L㳪/ᱼ;->Ⲩ(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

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

.method public 㷘(Lᐂ/㫗;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㳪/㾪$㷘;->ⰼ:Landroid/view/WindowInsets$Builder;

    .line 2
    .line 3
    invoke-virtual {p1}, Lᐂ/㫗;->䊌()Landroid/graphics/Insets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {v0, p1}, L㳪/ᑯ;->Ⲩ(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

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

.method public 䊌(Lᐂ/㫗;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㳪/㾪$㷘;->ⰼ:Landroid/view/WindowInsets$Builder;

    .line 2
    .line 3
    invoke-virtual {p1}, Lᐂ/㫗;->䊌()Landroid/graphics/Insets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {v0, p1}, L㳪/㡅;->Ⲩ(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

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
