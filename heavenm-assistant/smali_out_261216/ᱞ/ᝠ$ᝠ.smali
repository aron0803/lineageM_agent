.class public final Lᱞ/ᝠ$ᝠ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᱞ/ᝠ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u1760"
.end annotation


# instance fields
.field public ܟ:I

.field public ᝠ:Z

.field public ⵢ:Lᱞ/ᬈ;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-static {v0}, Lᱞ/ᝠ;->䊑(Ljava/util/Locale;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-virtual {p0, v0}, Lᱞ/ᝠ$ᝠ;->ⵢ(Z)V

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

.method public static ܟ(Z)Lᱞ/ᝠ;
    .registers 1

    .line 1
    if-eqz p0, :cond_5

    .line 2
    .line 3
    sget-object p0, Lᱞ/ᝠ;->ढ:Lᱞ/ᝠ;

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_5
    sget-object p0, Lᱞ/ᝠ;->ᙝ:Lᱞ/ᝠ;

    .line 7
    .line 8
    return-object p0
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
.method public ᝠ()Lᱞ/ᝠ;
    .registers 5

    .line 1
    iget v0, p0, Lᱞ/ᝠ$ᝠ;->ܟ:I

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    if-ne v0, v1, :cond_12

    .line 5
    .line 6
    iget-object v0, p0, Lᱞ/ᝠ$ᝠ;->ⵢ:Lᱞ/ᬈ;

    .line 7
    .line 8
    sget-object v1, Lᱞ/ᝠ;->䀂:Lᱞ/ᬈ;

    .line 9
    .line 10
    if-ne v0, v1, :cond_12

    .line 11
    .line 12
    iget-boolean v0, p0, Lᱞ/ᝠ$ᝠ;->ᝠ:Z

    .line 13
    .line 14
    invoke-static {v0}, Lᱞ/ᝠ$ᝠ;->ܟ(Z)Lᱞ/ᝠ;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    return-object v0

    .line 19
    :cond_12
    new-instance v0, Lᱞ/ᝠ;

    .line 20
    .line 21
    iget-boolean v1, p0, Lᱞ/ᝠ$ᝠ;->ᝠ:Z

    .line 22
    .line 23
    iget v2, p0, Lᱞ/ᝠ$ᝠ;->ܟ:I

    .line 24
    .line 25
    iget-object v3, p0, Lᱞ/ᝠ$ᝠ;->ⵢ:Lᱞ/ᬈ;

    .line 26
    .line 27
    invoke-direct {v0, v1, v2, v3}, Lᱞ/ᝠ;-><init>(ZILᱞ/ᬈ;)V

    .line 28
    .line 29
    .line 30
    return-object v0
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

.method public final ⵢ(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Lᱞ/ᝠ$ᝠ;->ᝠ:Z

    .line 2
    .line 3
    sget-object p1, Lᱞ/ᝠ;->䀂:Lᱞ/ᬈ;

    .line 4
    .line 5
    iput-object p1, p0, Lᱞ/ᝠ$ᝠ;->ⵢ:Lᱞ/ᬈ;

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    iput p1, p0, Lᱞ/ᝠ$ᝠ;->ܟ:I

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
