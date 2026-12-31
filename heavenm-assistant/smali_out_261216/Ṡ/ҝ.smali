.class public final LṠ/ҝ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LṠ/ҝ$ᝠ;,
        LṠ/ҝ$ܟ;,
        LṠ/ҝ$ⵢ;
    }
.end annotation


# instance fields
.field public final ᝠ:LṠ/ҝ$ⵢ;


# direct methods
.method public constructor <init>(Landroid/net/Uri;Landroid/content/ClipDescription;Landroid/net/Uri;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-lt v0, v1, :cond_11

    .line 3
    new-instance v0, LṠ/ҝ$ᝠ;

    invoke-direct {v0, p1, p2, p3}, LṠ/ҝ$ᝠ;-><init>(Landroid/net/Uri;Landroid/content/ClipDescription;Landroid/net/Uri;)V

    iput-object v0, p0, LṠ/ҝ;->ᝠ:LṠ/ҝ$ⵢ;

    return-void

    .line 4
    :cond_11
    new-instance v0, LṠ/ҝ$ܟ;

    invoke-direct {v0, p1, p2, p3}, LṠ/ҝ$ܟ;-><init>(Landroid/net/Uri;Landroid/content/ClipDescription;Landroid/net/Uri;)V

    iput-object v0, p0, LṠ/ҝ;->ᝠ:LṠ/ҝ$ⵢ;

    return-void
.end method

.method public constructor <init>(LṠ/ҝ$ⵢ;)V
    .registers 2

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-object p1, p0, LṠ/ҝ;->ᝠ:LṠ/ҝ$ⵢ;

    return-void
.end method

.method public static ҝ(Ljava/lang/Object;)LṠ/ҝ;
    .registers 4

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_4

    .line 3
    .line 4
    return-object v0

    .line 5
    :cond_4
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v2, 0x19

    .line 8
    .line 9
    if-ge v1, v2, :cond_b

    .line 10
    .line 11
    return-object v0

    .line 12
    :cond_b
    new-instance v0, LṠ/ҝ;

    .line 13
    .line 14
    new-instance v1, LṠ/ҝ$ᝠ;

    .line 15
    .line 16
    invoke-direct {v1, p0}, LṠ/ҝ$ᝠ;-><init>(Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    invoke-direct {v0, v1}, LṠ/ҝ;-><init>(LṠ/ҝ$ⵢ;)V

    .line 20
    .line 21
    .line 22
    return-object v0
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
.method public ܟ()Landroid/content/ClipDescription;
    .registers 2

    .line 1
    iget-object v0, p0, LṠ/ҝ;->ᝠ:LṠ/ҝ$ⵢ;

    .line 2
    .line 3
    invoke-interface {v0}, LṠ/ҝ$ⵢ;->ᝠ()Landroid/content/ClipDescription;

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

.method public ᝠ()Landroid/net/Uri;
    .registers 2

    .line 1
    iget-object v0, p0, LṠ/ҝ;->ᝠ:LṠ/ҝ$ⵢ;

    .line 2
    .line 3
    invoke-interface {v0}, LṠ/ҝ$ⵢ;->ⵢ()Landroid/net/Uri;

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

.method public ⵢ()Landroid/net/Uri;
    .registers 2

    .line 1
    iget-object v0, p0, LṠ/ҝ;->ᝠ:LṠ/ҝ$ⵢ;

    .line 2
    .line 3
    invoke-interface {v0}, LṠ/ҝ$ⵢ;->䊑()Landroid/net/Uri;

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

.method public 䀂()V
    .registers 2

    .line 1
    iget-object v0, p0, LṠ/ҝ;->ᝠ:LṠ/ҝ$ⵢ;

    .line 2
    .line 3
    invoke-interface {v0}, LṠ/ҝ$ⵢ;->䀂()V

    .line 4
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
.end method

.method public 䊑()Ljava/lang/Object;
    .registers 2

    .line 1
    iget-object v0, p0, LṠ/ҝ;->ᝠ:LṠ/ҝ$ⵢ;

    .line 2
    .line 3
    invoke-interface {v0}, LṠ/ҝ$ⵢ;->ܟ()Ljava/lang/Object;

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
