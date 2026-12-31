.class public Landroidx/appcompat/view/menu/ܟ$ⵢ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lㅌ/㒗;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/appcompat/view/menu/ܟ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic ܟ:Landroidx/appcompat/view/menu/ܟ;


# direct methods
.method public constructor <init>(Landroidx/appcompat/view/menu/ܟ;)V
    .registers 2

    .line 1
    iput-object p1, p0, Landroidx/appcompat/view/menu/ܟ$ⵢ;->ܟ:Landroidx/appcompat/view/menu/ܟ;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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
    .line 44
.end method


# virtual methods
.method public ҝ(Landroidx/appcompat/view/menu/䊑;Landroid/view/MenuItem;)V
    .registers 3

    .line 1
    iget-object p2, p0, Landroidx/appcompat/view/menu/ܟ$ⵢ;->ܟ:Landroidx/appcompat/view/menu/ܟ;

    .line 2
    .line 3
    iget-object p2, p2, Landroidx/appcompat/view/menu/ܟ;->ढ:Landroid/os/Handler;

    .line 4
    .line 5
    invoke-virtual {p2, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-void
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

.method public ᝠ(Landroidx/appcompat/view/menu/䊑;Landroid/view/MenuItem;)V
    .registers 8

    .line 1
    iget-object v0, p0, Landroidx/appcompat/view/menu/ܟ$ⵢ;->ܟ:Landroidx/appcompat/view/menu/ܟ;

    .line 2
    .line 3
    iget-object v0, v0, Landroidx/appcompat/view/menu/ܟ;->ढ:Landroid/os/Handler;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Landroidx/appcompat/view/menu/ܟ$ⵢ;->ܟ:Landroidx/appcompat/view/menu/ܟ;

    .line 10
    .line 11
    iget-object v0, v0, Landroidx/appcompat/view/menu/ܟ;->ⵁ:Ljava/util/List;

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    const/4 v2, 0x0

    .line 18
    :goto_11
    const/4 v3, -0x1

    .line 19
    if-ge v2, v0, :cond_26

    .line 20
    .line 21
    iget-object v4, p0, Landroidx/appcompat/view/menu/ܟ$ⵢ;->ܟ:Landroidx/appcompat/view/menu/ܟ;

    .line 22
    .line 23
    iget-object v4, v4, Landroidx/appcompat/view/menu/ܟ;->ⵁ:Ljava/util/List;

    .line 24
    .line 25
    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v4

    .line 29
    check-cast v4, Landroidx/appcompat/view/menu/ܟ$䀂;

    .line 30
    .line 31
    iget-object v4, v4, Landroidx/appcompat/view/menu/ܟ$䀂;->ܟ:Landroidx/appcompat/view/menu/䊑;

    .line 32
    .line 33
    if-ne p1, v4, :cond_23

    .line 34
    .line 35
    goto :goto_27

    .line 36
    :cond_23
    add-int/lit8 v2, v2, 0x1

    .line 37
    .line 38
    goto :goto_11

    .line 39
    :cond_26
    move v2, v3

    .line 40
    :goto_27
    if-ne v2, v3, :cond_2a

    .line 41
    .line 42
    return-void

    .line 43
    :cond_2a
    add-int/lit8 v2, v2, 0x1

    .line 44
    .line 45
    iget-object v0, p0, Landroidx/appcompat/view/menu/ܟ$ⵢ;->ܟ:Landroidx/appcompat/view/menu/ܟ;

    .line 46
    .line 47
    iget-object v0, v0, Landroidx/appcompat/view/menu/ܟ;->ⵁ:Ljava/util/List;

    .line 48
    .line 49
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-ge v2, v0, :cond_41

    .line 54
    .line 55
    iget-object v0, p0, Landroidx/appcompat/view/menu/ܟ$ⵢ;->ܟ:Landroidx/appcompat/view/menu/ܟ;

    .line 56
    .line 57
    iget-object v0, v0, Landroidx/appcompat/view/menu/ܟ;->ⵁ:Ljava/util/List;

    .line 58
    .line 59
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    move-object v1, v0

    .line 64
    check-cast v1, Landroidx/appcompat/view/menu/ܟ$䀂;

    .line 65
    .line 66
    :cond_41
    new-instance v0, Landroidx/appcompat/view/menu/ܟ$ⵢ$ᝠ;

    .line 67
    .line 68
    invoke-direct {v0, p0, v1, p2, p1}, Landroidx/appcompat/view/menu/ܟ$ⵢ$ᝠ;-><init>(Landroidx/appcompat/view/menu/ܟ$ⵢ;Landroidx/appcompat/view/menu/ܟ$䀂;Landroid/view/MenuItem;Landroidx/appcompat/view/menu/䊑;)V

    .line 69
    .line 70
    .line 71
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 72
    .line 73
    .line 74
    move-result-wide v1

    .line 75
    const-wide/16 v3, 0xc8

    .line 76
    .line 77
    add-long/2addr v1, v3

    .line 78
    iget-object p2, p0, Landroidx/appcompat/view/menu/ܟ$ⵢ;->ܟ:Landroidx/appcompat/view/menu/ܟ;

    .line 79
    .line 80
    iget-object p2, p2, Landroidx/appcompat/view/menu/ܟ;->ढ:Landroid/os/Handler;

    .line 81
    .line 82
    invoke-virtual {p2, v0, p1, v1, v2}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    .line 83
    .line 84
    .line 85
    return-void
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
.end method
