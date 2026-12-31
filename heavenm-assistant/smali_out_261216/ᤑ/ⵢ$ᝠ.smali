.class public final Lᤑ/ⵢ$ᝠ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᤑ/ⵢ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "\u1760"
.end annotation


# instance fields
.field public final ᝠ:Lᤑ/ⵢ$ⵢ;


# direct methods
.method public constructor <init>(Landroid/content/ClipData;I)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 5
    .line 6
    const/16 v1, 0x1f

    .line 7
    .line 8
    if-lt v0, v1, :cond_11

    .line 9
    .line 10
    new-instance v0, Lᤑ/ⵢ$ܟ;

    .line 11
    .line 12
    invoke-direct {v0, p1, p2}, Lᤑ/ⵢ$ܟ;-><init>(Landroid/content/ClipData;I)V

    .line 13
    .line 14
    .line 15
    iput-object v0, p0, Lᤑ/ⵢ$ᝠ;->ᝠ:Lᤑ/ⵢ$ⵢ;

    .line 16
    .line 17
    return-void

    .line 18
    :cond_11
    new-instance v0, Lᤑ/ⵢ$䀂;

    .line 19
    .line 20
    invoke-direct {v0, p1, p2}, Lᤑ/ⵢ$䀂;-><init>(Landroid/content/ClipData;I)V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lᤑ/ⵢ$ᝠ;->ᝠ:Lᤑ/ⵢ$ⵢ;

    .line 24
    .line 25
    return-void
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
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method


# virtual methods
.method public ܟ(Landroid/os/Bundle;)Lᤑ/ⵢ$ᝠ;
    .registers 3

    .line 1
    iget-object v0, p0, Lᤑ/ⵢ$ᝠ;->ᝠ:Lᤑ/ⵢ$ⵢ;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Lᤑ/ⵢ$ⵢ;->setExtras(Landroid/os/Bundle;)V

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

.method public ᝠ()Lᤑ/ⵢ;
    .registers 2

    .line 1
    iget-object v0, p0, Lᤑ/ⵢ$ᝠ;->ᝠ:Lᤑ/ⵢ$ⵢ;

    .line 2
    .line 3
    invoke-interface {v0}, Lᤑ/ⵢ$ⵢ;->build()Lᤑ/ⵢ;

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

.method public ⵢ(I)Lᤑ/ⵢ$ᝠ;
    .registers 3

    .line 1
    iget-object v0, p0, Lᤑ/ⵢ$ᝠ;->ᝠ:Lᤑ/ⵢ$ⵢ;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Lᤑ/ⵢ$ⵢ;->ܟ(I)V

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

.method public 䀂(Landroid/net/Uri;)Lᤑ/ⵢ$ᝠ;
    .registers 3

    .line 1
    iget-object v0, p0, Lᤑ/ⵢ$ᝠ;->ᝠ:Lᤑ/ⵢ$ⵢ;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Lᤑ/ⵢ$ⵢ;->ᝠ(Landroid/net/Uri;)V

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
