.class public Lᔁ/ᢟ$ᝠ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᔁ/ᢟ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u1760"
.end annotation


# instance fields
.field public ܟ:Ljava/lang/String;

.field public ᝠ:I

.field public ⵢ:I

.field public 䀂:[Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .registers 4

    const/4 v0, -0x1

    .line 1
    invoke-direct {p0, p1, p2, v0}, Lᔁ/ᢟ$ᝠ;-><init>(ILjava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;I)V
    .registers 5

    .line 2
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, p3, v0}, Lᔁ/ᢟ$ᝠ;-><init>(ILjava/lang/String;I[Ljava/lang/String;)V

    return-void
.end method

.method public varargs constructor <init>(ILjava/lang/String;I[Ljava/lang/String;)V
    .registers 5

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    iput p1, p0, Lᔁ/ᢟ$ᝠ;->ᝠ:I

    .line 6
    iput-object p2, p0, Lᔁ/ᢟ$ᝠ;->ܟ:Ljava/lang/String;

    .line 7
    iput p3, p0, Lᔁ/ᢟ$ᝠ;->ⵢ:I

    .line 8
    iput-object p4, p0, Lᔁ/ᢟ$ᝠ;->䀂:[Ljava/lang/String;

    return-void
.end method

.method public varargs constructor <init>(ILjava/lang/String;[Ljava/lang/String;)V
    .registers 5

    const/4 v0, -0x1

    .line 3
    invoke-direct {p0, p1, p2, v0, p3}, Lᔁ/ᢟ$ᝠ;-><init>(ILjava/lang/String;I[Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public ܟ()I
    .registers 2

    .line 1
    iget v0, p0, Lᔁ/ᢟ$ᝠ;->ᝠ:I

    .line 2
    .line 3
    return v0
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
.end method

.method public ᝠ()[Ljava/lang/String;
    .registers 2

    .line 1
    iget-object v0, p0, Lᔁ/ᢟ$ᝠ;->䀂:[Ljava/lang/String;

    .line 2
    .line 3
    return-object v0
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
.end method

.method public ⵢ()Ljava/lang/String;
    .registers 2

    .line 1
    iget-object v0, p0, Lᔁ/ᢟ$ᝠ;->ܟ:Ljava/lang/String;

    .line 2
    .line 3
    return-object v0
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
.end method
