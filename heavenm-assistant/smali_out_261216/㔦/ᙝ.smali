.class public L㔦/ᙝ;
.super L㔦/䀂;
.source "SourceFile"


# instance fields
.field public Ȿ:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, L㔦/䀂;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, L㔦/䀂;->ҝ:Ljava/util/List;

    .line 5
    .line 6
    invoke-virtual {p0, v0}, L㔦/䀂;->ढ(Ljava/util/List;)L䈐/ܟ$ⵢ;

    .line 7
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
.end method

.method public static synthetic Ȿ(L㔦/ᙝ;)V
    .registers 1

    .line 1
    invoke-virtual {p0}, L㔦/ᙝ;->ⵁ()V

    return-void
.end method


# virtual methods
.method public ᝠ()V
    .registers 3

    .line 1
    iget-object v0, p0, L㔦/ᙝ;->Ȿ:Ljava/lang/Runnable;

    .line 2
    .line 3
    if-eqz v0, :cond_b

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    iput-object v1, p0, L㔦/ᙝ;->Ȿ:Ljava/lang/Runnable;

    .line 7
    .line 8
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :cond_b
    invoke-super {p0}, L㔦/䀂;->ᝠ()V

    .line 13
    .line 14
    .line 15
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

.method public final ⵁ()V
    .registers 2

    .line 1
    :try_start_0
    invoke-static {}, L㔦/䊑;->ᝠ()L㔦/ڃ;

    .line 2
    .line 3
    .line 4
    move-result-object v0
    :try_end_4
    .catch L䈐/ᝠ; {:try_start_0 .. :try_end_4} :catch_8

    .line 5
    :try_start_4
    invoke-virtual {v0, p0}, L㔦/ڃ;->ᱭ(L䈐/ܟ$ҝ;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_7} :catch_7

    .line 6
    .line 7
    .line 8
    :catch_7
    return-void

    .line 9
    :catch_8
    invoke-super {p0}, L㔦/䀂;->ᝠ()V

    .line 10
    .line 11
    .line 12
    return-void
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

.method public ⵢ()L䈐/ܟ$䀂;
    .registers 3

    .line 1
    new-instance v0, L㔦/ҝ;

    .line 2
    .line 3
    invoke-direct {v0, p0}, L㔦/ҝ;-><init>(L㔦/ᙝ;)V

    .line 4
    .line 5
    .line 6
    iput-object v0, p0, L㔦/ᙝ;->Ȿ:Ljava/lang/Runnable;

    .line 7
    .line 8
    new-instance v0, L㔦/ढ;

    .line 9
    .line 10
    invoke-direct {v0}, L㔦/ढ;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, L㔦/䀂;->䊑:L䈐/ܟ$䊑;

    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    iput-object v1, p0, L㔦/䀂;->䀂:Ljava/util/concurrent/Executor;

    .line 17
    .line 18
    invoke-virtual {p0}, L㔦/ᙝ;->ⵁ()V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, L㔦/ढ;->ܟ()L䈐/ܟ$䀂;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    return-object v0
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
