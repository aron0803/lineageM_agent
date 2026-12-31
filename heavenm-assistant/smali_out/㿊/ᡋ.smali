.class public abstract L㿊/ᡋ;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public ᡋ:L䅗/㫗;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "L\u4157/\u3ad7<",
            "L\u03d6/\u184b;",
            "Landroid/view/MenuItem;",
            ">;"
        }
    .end annotation
.end field

.field public ⰼ:L䅗/㫗;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "L\u4157/\u3ad7<",
            "L\u03d6/\u2c3c;",
            "Landroid/view/SubMenu;",
            ">;"
        }
    .end annotation
.end field

.field public final Ⲩ:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, L㿊/ᡋ;->Ⲩ:Landroid/content/Context;

    .line 5
    .line 6
    return-void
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


# virtual methods
.method public final ⰼ(Landroid/view/MenuItem;)Landroid/view/MenuItem;
    .registers 4

    .line 1
    instance-of v0, p1, Lϖ/ᡋ;

    .line 2
    .line 3
    if-eqz v0, :cond_28

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lϖ/ᡋ;

    .line 7
    .line 8
    iget-object v1, p0, L㿊/ᡋ;->ᡋ:L䅗/㫗;

    .line 9
    .line 10
    if-nez v1, :cond_12

    .line 11
    .line 12
    new-instance v1, L䅗/㫗;

    .line 13
    .line 14
    invoke-direct {v1}, L䅗/㫗;-><init>()V

    .line 15
    .line 16
    .line 17
    iput-object v1, p0, L㿊/ᡋ;->ᡋ:L䅗/㫗;

    .line 18
    .line 19
    :cond_12
    iget-object v1, p0, L㿊/ᡋ;->ᡋ:L䅗/㫗;

    .line 20
    .line 21
    invoke-virtual {v1, p1}, L䅗/㫗;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    check-cast p1, Landroid/view/MenuItem;

    .line 26
    .line 27
    if-nez p1, :cond_28

    .line 28
    .line 29
    new-instance p1, L㿊/ⰼ;

    .line 30
    .line 31
    iget-object v1, p0, L㿊/ᡋ;->Ⲩ:Landroid/content/Context;

    .line 32
    .line 33
    invoke-direct {p1, v1, v0}, L㿊/ⰼ;-><init>(Landroid/content/Context;Lϖ/ᡋ;)V

    .line 34
    .line 35
    .line 36
    iget-object v1, p0, L㿊/ᡋ;->ᡋ:L䅗/㫗;

    .line 37
    .line 38
    invoke-virtual {v1, v0, p1}, L䅗/㫗;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    :cond_28
    return-object p1
    .line 42
    .line 43
    .line 44
.end method

.method public final ⱍ(I)V
    .registers 4

    .line 1
    iget-object v0, p0, L㿊/ᡋ;->ᡋ:L䅗/㫗;

    .line 2
    .line 3
    if-nez v0, :cond_5

    .line 4
    .line 5
    goto :goto_26

    .line 6
    :cond_5
    const/4 v0, 0x0

    .line 7
    :goto_6
    iget-object v1, p0, L㿊/ᡋ;->ᡋ:L䅗/㫗;

    .line 8
    .line 9
    invoke-virtual {v1}, L䅗/㫗;->size()I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-ge v0, v1, :cond_26

    .line 14
    .line 15
    iget-object v1, p0, L㿊/ᡋ;->ᡋ:L䅗/㫗;

    .line 16
    .line 17
    invoke-virtual {v1, v0}, L䅗/㫗;->ᜩ(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Lϖ/ᡋ;

    .line 22
    .line 23
    invoke-interface {v1}, Landroid/view/MenuItem;->getGroupId()I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-ne v1, p1, :cond_23

    .line 28
    .line 29
    iget-object v1, p0, L㿊/ᡋ;->ᡋ:L䅗/㫗;

    .line 30
    .line 31
    invoke-virtual {v1, v0}, L䅗/㫗;->㭈(I)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    add-int/lit8 v0, v0, -0x1

    .line 35
    .line 36
    :cond_23
    add-int/lit8 v0, v0, 0x1

    .line 37
    .line 38
    goto :goto_6

    .line 39
    :cond_26
    :goto_26
    return-void
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method

.method public final 㫗(I)V
    .registers 4

    .line 1
    iget-object v0, p0, L㿊/ᡋ;->ᡋ:L䅗/㫗;

    .line 2
    .line 3
    if-nez v0, :cond_5

    .line 4
    .line 5
    goto :goto_25

    .line 6
    :cond_5
    const/4 v0, 0x0

    .line 7
    :goto_6
    iget-object v1, p0, L㿊/ᡋ;->ᡋ:L䅗/㫗;

    .line 8
    .line 9
    invoke-virtual {v1}, L䅗/㫗;->size()I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-ge v0, v1, :cond_25

    .line 14
    .line 15
    iget-object v1, p0, L㿊/ᡋ;->ᡋ:L䅗/㫗;

    .line 16
    .line 17
    invoke-virtual {v1, v0}, L䅗/㫗;->ᜩ(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Lϖ/ᡋ;

    .line 22
    .line 23
    invoke-interface {v1}, Landroid/view/MenuItem;->getItemId()I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-ne v1, p1, :cond_22

    .line 28
    .line 29
    iget-object p1, p0, L㿊/ᡋ;->ᡋ:L䅗/㫗;

    .line 30
    .line 31
    invoke-virtual {p1, v0}, L䅗/㫗;->㭈(I)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :cond_22
    add-int/lit8 v0, v0, 0x1

    .line 36
    .line 37
    goto :goto_6

    .line 38
    :cond_25
    :goto_25
    return-void
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method

.method public final 㷘(Landroid/view/SubMenu;)Landroid/view/SubMenu;
    .registers 4

    .line 1
    instance-of v0, p1, Lϖ/ⰼ;

    .line 2
    .line 3
    if-eqz v0, :cond_28

    .line 4
    .line 5
    check-cast p1, Lϖ/ⰼ;

    .line 6
    .line 7
    iget-object v0, p0, L㿊/ᡋ;->ⰼ:L䅗/㫗;

    .line 8
    .line 9
    if-nez v0, :cond_11

    .line 10
    .line 11
    new-instance v0, L䅗/㫗;

    .line 12
    .line 13
    invoke-direct {v0}, L䅗/㫗;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, L㿊/ᡋ;->ⰼ:L䅗/㫗;

    .line 17
    .line 18
    :cond_11
    iget-object v0, p0, L㿊/ᡋ;->ⰼ:L䅗/㫗;

    .line 19
    .line 20
    invoke-virtual {v0, p1}, L䅗/㫗;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    check-cast v0, Landroid/view/SubMenu;

    .line 25
    .line 26
    if-nez v0, :cond_27

    .line 27
    .line 28
    new-instance v0, L㿊/㫗;

    .line 29
    .line 30
    iget-object v1, p0, L㿊/ᡋ;->Ⲩ:Landroid/content/Context;

    .line 31
    .line 32
    invoke-direct {v0, v1, p1}, L㿊/㫗;-><init>(Landroid/content/Context;Lϖ/ⰼ;)V

    .line 33
    .line 34
    .line 35
    iget-object v1, p0, L㿊/ᡋ;->ⰼ:L䅗/㫗;

    .line 36
    .line 37
    invoke-virtual {v1, p1, v0}, L䅗/㫗;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    :cond_27
    return-object v0

    .line 41
    :cond_28
    return-object p1
    .line 42
    .line 43
    .line 44
.end method

.method public final 䊌()V
    .registers 2

    .line 1
    iget-object v0, p0, L㿊/ᡋ;->ᡋ:L䅗/㫗;

    .line 2
    .line 3
    if-eqz v0, :cond_7

    .line 4
    .line 5
    invoke-virtual {v0}, L䅗/㫗;->clear()V

    .line 6
    .line 7
    .line 8
    :cond_7
    iget-object v0, p0, L㿊/ᡋ;->ⰼ:L䅗/㫗;

    .line 9
    .line 10
    if-eqz v0, :cond_e

    .line 11
    .line 12
    invoke-virtual {v0}, L䅗/㫗;->clear()V

    .line 13
    .line 14
    .line 15
    :cond_e
    return-void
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
