.class public Lᤑ/㳔$䀂;
.super Lᤑ/㳔$ҝ;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᤑ/㳔;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u4002"
.end annotation


# instance fields
.field public final ⵢ:Landroid/view/WindowInsets$Builder;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lᤑ/㳔$ҝ;-><init>()V

    .line 2
    invoke-static {}, Lᤑ/ᇠ;->ᝠ()Landroid/view/WindowInsets$Builder;

    move-result-object v0

    iput-object v0, p0, Lᤑ/㳔$䀂;->ⵢ:Landroid/view/WindowInsets$Builder;

    return-void
.end method

.method public constructor <init>(Lᤑ/㳔;)V
    .registers 2

    .line 3
    invoke-direct {p0, p1}, Lᤑ/㳔$ҝ;-><init>(Lᤑ/㳔;)V

    .line 4
    invoke-virtual {p1}, Lᤑ/㳔;->₼()Landroid/view/WindowInsets;

    move-result-object p1

    if-eqz p1, :cond_e

    .line 5
    invoke-static {p1}, Lᤑ/㰀;->ᝠ(Landroid/view/WindowInsets;)Landroid/view/WindowInsets$Builder;

    move-result-object p1

    goto :goto_12

    .line 6
    :cond_e
    invoke-static {}, Lᤑ/ᇠ;->ᝠ()Landroid/view/WindowInsets$Builder;

    move-result-object p1

    :goto_12
    iput-object p1, p0, Lᤑ/㳔$䀂;->ⵢ:Landroid/view/WindowInsets$Builder;

    return-void
.end method


# virtual methods
.method public ҝ(Lᮄ/ᙝ;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lᤑ/㳔$䀂;->ⵢ:Landroid/view/WindowInsets$Builder;

    .line 2
    .line 3
    invoke-virtual {p1}, Lᮄ/ᙝ;->䊑()Landroid/graphics/Insets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {v0, p1}, Lᤑ/㸞;->ᝠ(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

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

.method public ܟ()Lᤑ/㳔;
    .registers 3

    .line 1
    invoke-virtual {p0}, Lᤑ/㳔$ҝ;->ᝠ()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lᤑ/㳔$䀂;->ⵢ:Landroid/view/WindowInsets$Builder;

    .line 5
    .line 6
    invoke-static {v0}, Lᤑ/㳟;->ᝠ(Landroid/view/WindowInsets$Builder;)Landroid/view/WindowInsets;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-static {v0}, Lᤑ/㳔;->ᵋ(Landroid/view/WindowInsets;)Lᤑ/㳔;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    iget-object v1, p0, Lᤑ/㳔$ҝ;->ܟ:[Lᮄ/ᙝ;

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Lᤑ/㳔;->ᢟ([Lᮄ/ᙝ;)V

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

.method public ᙝ(Lᮄ/ᙝ;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lᤑ/㳔$䀂;->ⵢ:Landroid/view/WindowInsets$Builder;

    .line 2
    .line 3
    invoke-virtual {p1}, Lᮄ/ᙝ;->䊑()Landroid/graphics/Insets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {v0, p1}, Lᤑ/㴠;->ᝠ(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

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

.method public ⵢ(Lᮄ/ᙝ;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lᤑ/㳔$䀂;->ⵢ:Landroid/view/WindowInsets$Builder;

    .line 2
    .line 3
    invoke-virtual {p1}, Lᮄ/ᙝ;->䊑()Landroid/graphics/Insets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {v0, p1}, Lᤑ/㘋;->ᝠ(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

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

.method public 䀂(Lᮄ/ᙝ;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lᤑ/㳔$䀂;->ⵢ:Landroid/view/WindowInsets$Builder;

    .line 2
    .line 3
    invoke-virtual {p1}, Lᮄ/ᙝ;->䊑()Landroid/graphics/Insets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {v0, p1}, Lᤑ/ᬉ;->ᝠ(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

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

.method public 䊑(Lᮄ/ᙝ;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lᤑ/㳔$䀂;->ⵢ:Landroid/view/WindowInsets$Builder;

    .line 2
    .line 3
    invoke-virtual {p1}, Lᮄ/ᙝ;->䊑()Landroid/graphics/Insets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {v0, p1}, Lᤑ/㜺;->ᝠ(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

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
