.class public Lᤑ/㳔$ढ;
.super Lᤑ/㳔$ᙝ;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᤑ/㳔;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u0922"
.end annotation


# instance fields
.field public ㅌ:Lᮄ/ᙝ;


# direct methods
.method public constructor <init>(Lᤑ/㳔;Landroid/view/WindowInsets;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lᤑ/㳔$ᙝ;-><init>(Lᤑ/㳔;Landroid/view/WindowInsets;)V

    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, Lᤑ/㳔$ढ;->ㅌ:Lᮄ/ᙝ;

    return-void
.end method

.method public constructor <init>(Lᤑ/㳔;Lᤑ/㳔$ढ;)V
    .registers 3

    .line 3
    invoke-direct {p0, p1, p2}, Lᤑ/㳔$ᙝ;-><init>(Lᤑ/㳔;Lᤑ/㳔$ᙝ;)V

    const/4 p1, 0x0

    .line 4
    iput-object p1, p0, Lᤑ/㳔$ढ;->ㅌ:Lᮄ/ᙝ;

    .line 5
    iget-object p1, p2, Lᤑ/㳔$ढ;->ㅌ:Lᮄ/ᙝ;

    iput-object p1, p0, Lᤑ/㳔$ढ;->ㅌ:Lᮄ/ᙝ;

    return-void
.end method


# virtual methods
.method public ү()Z
    .registers 2

    .line 1
    iget-object v0, p0, Lᤑ/㳔$ᙝ;->ⵢ:Landroid/view/WindowInsets;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/WindowInsets;->isConsumed()Z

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

.method public ܟ()Lᤑ/㳔;
    .registers 2

    .line 1
    iget-object v0, p0, Lᤑ/㳔$ᙝ;->ⵢ:Landroid/view/WindowInsets;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/WindowInsets;->consumeStableInsets()Landroid/view/WindowInsets;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Lᤑ/㳔;->ᵋ(Landroid/view/WindowInsets;)Lᤑ/㳔;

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

.method public final Ȿ()Lᮄ/ᙝ;
    .registers 5

    .line 1
    iget-object v0, p0, Lᤑ/㳔$ढ;->ㅌ:Lᮄ/ᙝ;

    .line 2
    .line 3
    if-nez v0, :cond_22

    .line 4
    .line 5
    iget-object v0, p0, Lᤑ/㳔$ᙝ;->ⵢ:Landroid/view/WindowInsets;

    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetLeft()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iget-object v1, p0, Lᤑ/㳔$ᙝ;->ⵢ:Landroid/view/WindowInsets;

    .line 12
    .line 13
    invoke-virtual {v1}, Landroid/view/WindowInsets;->getStableInsetTop()I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    iget-object v2, p0, Lᤑ/㳔$ᙝ;->ⵢ:Landroid/view/WindowInsets;

    .line 18
    .line 19
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getStableInsetRight()I

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    iget-object v3, p0, Lᤑ/㳔$ᙝ;->ⵢ:Landroid/view/WindowInsets;

    .line 24
    .line 25
    invoke-virtual {v3}, Landroid/view/WindowInsets;->getStableInsetBottom()I

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    invoke-static {v0, v1, v2, v3}, Lᮄ/ᙝ;->ܟ(IIII)Lᮄ/ᙝ;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    iput-object v0, p0, Lᤑ/㳔$ढ;->ㅌ:Lᮄ/ᙝ;

    .line 34
    .line 35
    :cond_22
    iget-object v0, p0, Lᤑ/㳔$ढ;->ㅌ:Lᮄ/ᙝ;

    .line 36
    .line 37
    return-object v0
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method

.method public ⵢ()Lᤑ/㳔;
    .registers 2

    .line 1
    iget-object v0, p0, Lᤑ/㳔$ᙝ;->ⵢ:Landroid/view/WindowInsets;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Lᤑ/㳔;->ᵋ(Landroid/view/WindowInsets;)Lᤑ/㳔;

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

.method public 㳰(Lᮄ/ᙝ;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lᤑ/㳔$ढ;->ㅌ:Lᮄ/ᙝ;

    .line 2
    .line 3
    return-void
    .line 4
    .line 5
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
    .line 44
.end method
