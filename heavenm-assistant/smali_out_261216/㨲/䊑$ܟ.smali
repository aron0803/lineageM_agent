.class public L㨲/䊑$ܟ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㨲/䊑;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "\u071f"
.end annotation


# instance fields
.field public final ܟ:Ljava/lang/Integer;

.field public final ᝠ:L䋾/ᙝ;

.field public final ⵢ:[L㨲/䊑$ᝠ;

.field public final 䀂:I

.field public final synthetic 䊑:L㨲/䊑;


# direct methods
.method public constructor <init>(L㨲/䊑;)V
    .registers 3

    .line 1
    iput-object p1, p0, L㨲/䊑$ܟ;->䊑:L㨲/䊑;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {p1}, L㨲/䊑;->ᝠ(L㨲/䊑;)L䋾/ᙝ;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    iput-object v0, p0, L㨲/䊑$ܟ;->ᝠ:L䋾/ᙝ;

    .line 11
    .line 12
    invoke-static {p1}, L㨲/䊑;->ⵢ(L㨲/䊑;)Ljava/lang/Integer;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iput-object v0, p0, L㨲/䊑$ܟ;->ܟ:Ljava/lang/Integer;

    .line 17
    .line 18
    invoke-static {p1}, L㨲/䊑;->䊑(L㨲/䊑;)[L㨲/䊑$ᝠ;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    iput-object v0, p0, L㨲/䊑$ܟ;->ⵢ:[L㨲/䊑$ᝠ;

    .line 23
    .line 24
    invoke-static {p1}, L㨲/䊑;->ᙝ(L㨲/䊑;)I

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    iput p1, p0, L㨲/䊑$ܟ;->䀂:I

    .line 29
    .line 30
    return-void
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
.method public ᝠ(L㨲/䊑;)Z
    .registers 5

    .line 1
    iget-object v0, p0, L㨲/䊑$ܟ;->䊑:L㨲/䊑;

    .line 2
    .line 3
    if-eq p1, v0, :cond_6

    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    return p1

    .line 7
    :cond_6
    iget-object v0, p0, L㨲/䊑$ܟ;->ᝠ:L䋾/ᙝ;

    .line 8
    .line 9
    invoke-static {p1, v0}, L㨲/䊑;->ܟ(L㨲/䊑;L䋾/ᙝ;)L䋾/ᙝ;

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, L㨲/䊑$ܟ;->ܟ:Ljava/lang/Integer;

    .line 13
    .line 14
    invoke-static {p1, v0}, L㨲/䊑;->䀂(L㨲/䊑;Ljava/lang/Integer;)Ljava/lang/Integer;

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, L㨲/䊑$ܟ;->ⵢ:[L㨲/䊑$ᝠ;

    .line 18
    .line 19
    invoke-static {p1, v0}, L㨲/䊑;->ҝ(L㨲/䊑;[L㨲/䊑$ᝠ;)[L㨲/䊑$ᝠ;

    .line 20
    .line 21
    .line 22
    iget v0, p0, L㨲/䊑$ܟ;->䀂:I

    .line 23
    .line 24
    invoke-static {p1}, L㨲/䊑;->ᙝ(L㨲/䊑;)I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    const/4 v2, 0x1

    .line 29
    if-ge v0, v1, :cond_21

    .line 30
    .line 31
    invoke-static {p1, v2}, L㨲/䊑;->Ȿ(L㨲/䊑;Z)Z

    .line 32
    .line 33
    .line 34
    :cond_21
    iget v0, p0, L㨲/䊑$ܟ;->䀂:I

    .line 35
    .line 36
    invoke-static {p1, v0}, L㨲/䊑;->ढ(L㨲/䊑;I)I

    .line 37
    .line 38
    .line 39
    return v2
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method
