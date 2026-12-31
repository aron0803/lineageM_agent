.class public Lᨈ/㷘;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public ᡋ:I

.field public ⰼ:I

.field public ⱍ:Z

.field public final Ⲩ:Landroid/view/View;

.field public 㫗:Z

.field public 㷘:I

.field public 䊌:I


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lᨈ/㷘;->ⱍ:Z

    .line 6
    .line 7
    iput-boolean v0, p0, Lᨈ/㷘;->㫗:Z

    .line 8
    .line 9
    iput-object p1, p0, Lᨈ/㷘;->Ⲩ:Landroid/view/View;

    .line 10
    .line 11
    return-void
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
.method public ᡋ()I
    .registers 2

    .line 1
    iget v0, p0, Lᨈ/㷘;->㷘:I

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

.method public ⰼ()V
    .registers 2

    .line 1
    iget-object v0, p0, Lᨈ/㷘;->Ⲩ:Landroid/view/View;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iput v0, p0, Lᨈ/㷘;->ᡋ:I

    .line 8
    .line 9
    iget-object v0, p0, Lᨈ/㷘;->Ⲩ:Landroid/view/View;

    .line 10
    .line 11
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    iput v0, p0, Lᨈ/㷘;->ⰼ:I

    .line 16
    .line 17
    return-void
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

.method public Ⲩ()V
    .registers 5

    .line 1
    iget-object v0, p0, Lᨈ/㷘;->Ⲩ:Landroid/view/View;

    .line 2
    .line 3
    iget v1, p0, Lᨈ/㷘;->㷘:I

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    iget v3, p0, Lᨈ/㷘;->ᡋ:I

    .line 10
    .line 11
    sub-int/2addr v2, v3

    .line 12
    sub-int/2addr v1, v2

    .line 13
    invoke-static {v0, v1}, L㳪/ᨅ;->ٵ(Landroid/view/View;I)V

    .line 14
    .line 15
    .line 16
    iget-object v0, p0, Lᨈ/㷘;->Ⲩ:Landroid/view/View;

    .line 17
    .line 18
    iget v1, p0, Lᨈ/㷘;->䊌:I

    .line 19
    .line 20
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    iget v3, p0, Lᨈ/㷘;->ⰼ:I

    .line 25
    .line 26
    sub-int/2addr v2, v3

    .line 27
    sub-int/2addr v1, v2

    .line 28
    invoke-static {v0, v1}, L㳪/ᨅ;->㻷(Landroid/view/View;I)V

    .line 29
    .line 30
    .line 31
    return-void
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

.method public 㷘(I)Z
    .registers 3

    .line 1
    iget-boolean v0, p0, Lᨈ/㷘;->㫗:Z

    .line 2
    .line 3
    if-eqz v0, :cond_f

    .line 4
    .line 5
    iget v0, p0, Lᨈ/㷘;->䊌:I

    .line 6
    .line 7
    if-eq v0, p1, :cond_f

    .line 8
    .line 9
    iput p1, p0, Lᨈ/㷘;->䊌:I

    .line 10
    .line 11
    invoke-virtual {p0}, Lᨈ/㷘;->Ⲩ()V

    .line 12
    .line 13
    .line 14
    const/4 p1, 0x1

    .line 15
    return p1

    .line 16
    :cond_f
    const/4 p1, 0x0

    .line 17
    return p1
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

.method public 䊌(I)Z
    .registers 3

    .line 1
    iget-boolean v0, p0, Lᨈ/㷘;->ⱍ:Z

    .line 2
    .line 3
    if-eqz v0, :cond_f

    .line 4
    .line 5
    iget v0, p0, Lᨈ/㷘;->㷘:I

    .line 6
    .line 7
    if-eq v0, p1, :cond_f

    .line 8
    .line 9
    iput p1, p0, Lᨈ/㷘;->㷘:I

    .line 10
    .line 11
    invoke-virtual {p0}, Lᨈ/㷘;->Ⲩ()V

    .line 12
    .line 13
    .line 14
    const/4 p1, 0x1

    .line 15
    return p1

    .line 16
    :cond_f
    const/4 p1, 0x0

    .line 17
    return p1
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
