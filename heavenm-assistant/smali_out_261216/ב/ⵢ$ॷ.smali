.class public Lב/ⵢ$ॷ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lב/ⵢ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u0977"
.end annotation


# instance fields
.field public ҝ:I

.field public ܟ:I

.field public ᙝ:I

.field public ᝠ:I

.field public ⵢ:I

.field public 䀂:I

.field public 䊑:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lב/ⵢ$ॷ;->䊑:Landroid/view/View;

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
.method public final ܟ()V
    .registers 6

    .line 1
    iget-object v0, p0, Lב/ⵢ$ॷ;->䊑:Landroid/view/View;

    .line 2
    .line 3
    iget v1, p0, Lב/ⵢ$ॷ;->ᝠ:I

    .line 4
    .line 5
    iget v2, p0, Lב/ⵢ$ॷ;->ܟ:I

    .line 6
    .line 7
    iget v3, p0, Lב/ⵢ$ॷ;->ⵢ:I

    .line 8
    .line 9
    iget v4, p0, Lב/ⵢ$ॷ;->䀂:I

    .line 10
    .line 11
    invoke-static {v0, v1, v2, v3, v4}, Lב/ܥ;->ҝ(Landroid/view/View;IIII)V

    .line 12
    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    iput v0, p0, Lב/ⵢ$ॷ;->ҝ:I

    .line 16
    .line 17
    iput v0, p0, Lב/ⵢ$ॷ;->ᙝ:I

    .line 18
    .line 19
    return-void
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

.method public ᝠ(Landroid/graphics/PointF;)V
    .registers 3

    .line 1
    iget v0, p1, Landroid/graphics/PointF;->x:F

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iput v0, p0, Lב/ⵢ$ॷ;->ⵢ:I

    .line 8
    .line 9
    iget p1, p1, Landroid/graphics/PointF;->y:F

    .line 10
    .line 11
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    iput p1, p0, Lב/ⵢ$ॷ;->䀂:I

    .line 16
    .line 17
    iget p1, p0, Lב/ⵢ$ॷ;->ᙝ:I

    .line 18
    .line 19
    add-int/lit8 p1, p1, 0x1

    .line 20
    .line 21
    iput p1, p0, Lב/ⵢ$ॷ;->ᙝ:I

    .line 22
    .line 23
    iget v0, p0, Lב/ⵢ$ॷ;->ҝ:I

    .line 24
    .line 25
    if-ne v0, p1, :cond_1d

    .line 26
    .line 27
    invoke-virtual {p0}, Lב/ⵢ$ॷ;->ܟ()V

    .line 28
    .line 29
    .line 30
    :cond_1d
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

.method public ⵢ(Landroid/graphics/PointF;)V
    .registers 3

    .line 1
    iget v0, p1, Landroid/graphics/PointF;->x:F

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iput v0, p0, Lב/ⵢ$ॷ;->ᝠ:I

    .line 8
    .line 9
    iget p1, p1, Landroid/graphics/PointF;->y:F

    .line 10
    .line 11
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    iput p1, p0, Lב/ⵢ$ॷ;->ܟ:I

    .line 16
    .line 17
    iget p1, p0, Lב/ⵢ$ॷ;->ҝ:I

    .line 18
    .line 19
    add-int/lit8 p1, p1, 0x1

    .line 20
    .line 21
    iput p1, p0, Lב/ⵢ$ॷ;->ҝ:I

    .line 22
    .line 23
    iget v0, p0, Lב/ⵢ$ॷ;->ᙝ:I

    .line 24
    .line 25
    if-ne p1, v0, :cond_1d

    .line 26
    .line 27
    invoke-virtual {p0}, Lב/ⵢ$ॷ;->ܟ()V

    .line 28
    .line 29
    .line 30
    :cond_1d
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
