.class public final Lᤑ/㳔$ܟ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᤑ/㳔;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u071f"
.end annotation


# instance fields
.field public final ᝠ:Lᤑ/㳔$ҝ;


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
    new-instance v0, Lᤑ/㳔$䊑;

    invoke-direct {v0}, Lᤑ/㳔$䊑;-><init>()V

    iput-object v0, p0, Lᤑ/㳔$ܟ;->ᝠ:Lᤑ/㳔$ҝ;

    return-void

    :cond_11
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1d

    .line 4
    new-instance v0, Lᤑ/㳔$䀂;

    invoke-direct {v0}, Lᤑ/㳔$䀂;-><init>()V

    iput-object v0, p0, Lᤑ/㳔$ܟ;->ᝠ:Lᤑ/㳔$ҝ;

    return-void

    .line 5
    :cond_1d
    new-instance v0, Lᤑ/㳔$ⵢ;

    invoke-direct {v0}, Lᤑ/㳔$ⵢ;-><init>()V

    iput-object v0, p0, Lᤑ/㳔$ܟ;->ᝠ:Lᤑ/㳔$ҝ;

    return-void
.end method

.method public constructor <init>(Lᤑ/㳔;)V
    .registers 4

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_11

    .line 8
    new-instance v0, Lᤑ/㳔$䊑;

    invoke-direct {v0, p1}, Lᤑ/㳔$䊑;-><init>(Lᤑ/㳔;)V

    iput-object v0, p0, Lᤑ/㳔$ܟ;->ᝠ:Lᤑ/㳔$ҝ;

    return-void

    :cond_11
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1d

    .line 9
    new-instance v0, Lᤑ/㳔$䀂;

    invoke-direct {v0, p1}, Lᤑ/㳔$䀂;-><init>(Lᤑ/㳔;)V

    iput-object v0, p0, Lᤑ/㳔$ܟ;->ᝠ:Lᤑ/㳔$ҝ;

    return-void

    .line 10
    :cond_1d
    new-instance v0, Lᤑ/㳔$ⵢ;

    invoke-direct {v0, p1}, Lᤑ/㳔$ⵢ;-><init>(Lᤑ/㳔;)V

    iput-object v0, p0, Lᤑ/㳔$ܟ;->ᝠ:Lᤑ/㳔$ҝ;

    return-void
.end method


# virtual methods
.method public ܟ(Lᮄ/ᙝ;)Lᤑ/㳔$ܟ;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget-object v0, p0, Lᤑ/㳔$ܟ;->ᝠ:Lᤑ/㳔$ҝ;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lᤑ/㳔$ҝ;->䀂(Lᮄ/ᙝ;)V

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

.method public ᝠ()Lᤑ/㳔;
    .registers 2

    .line 1
    iget-object v0, p0, Lᤑ/㳔$ܟ;->ᝠ:Lᤑ/㳔$ҝ;

    .line 2
    .line 3
    invoke-virtual {v0}, Lᤑ/㳔$ҝ;->ܟ()Lᤑ/㳔;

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

.method public ⵢ(Lᮄ/ᙝ;)Lᤑ/㳔$ܟ;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget-object v0, p0, Lᤑ/㳔$ܟ;->ᝠ:Lᤑ/㳔$ҝ;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lᤑ/㳔$ҝ;->ҝ(Lᮄ/ᙝ;)V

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
