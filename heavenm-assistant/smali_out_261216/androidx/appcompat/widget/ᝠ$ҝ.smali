.class public Landroidx/appcompat/widget/ᝠ$ҝ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/appcompat/view/menu/Ȿ$ᝠ;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/appcompat/widget/ᝠ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "\u049d"
.end annotation


# instance fields
.field public final synthetic ܟ:Landroidx/appcompat/widget/ᝠ;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/ᝠ;)V
    .registers 2

    .line 1
    iput-object p1, p0, Landroidx/appcompat/widget/ᝠ$ҝ;->ܟ:Landroidx/appcompat/widget/ᝠ;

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
.method public ܟ(Landroidx/appcompat/view/menu/䊑;)Z
    .registers 5

    .line 1
    iget-object v0, p0, Landroidx/appcompat/widget/ᝠ$ҝ;->ܟ:Landroidx/appcompat/widget/ᝠ;

    .line 2
    .line 3
    invoke-static {v0}, Landroidx/appcompat/widget/ᝠ;->₼(Landroidx/appcompat/widget/ᝠ;)Landroidx/appcompat/view/menu/䊑;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-ne p1, v0, :cond_a

    .line 9
    .line 10
    return v1

    .line 11
    :cond_a
    iget-object v0, p0, Landroidx/appcompat/widget/ᝠ$ҝ;->ܟ:Landroidx/appcompat/widget/ᝠ;

    .line 12
    .line 13
    move-object v2, p1

    .line 14
    check-cast v2, Landroidx/appcompat/view/menu/ڃ;

    .line 15
    .line 16
    invoke-virtual {v2}, Landroidx/appcompat/view/menu/ڃ;->getItem()Landroid/view/MenuItem;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-interface {v2}, Landroid/view/MenuItem;->getItemId()I

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    iput v2, v0, Landroidx/appcompat/widget/ᝠ;->ᱭ:I

    .line 25
    .line 26
    iget-object v0, p0, Landroidx/appcompat/widget/ᝠ$ҝ;->ܟ:Landroidx/appcompat/widget/ᝠ;

    .line 27
    .line 28
    invoke-virtual {v0}, Landroidx/appcompat/view/menu/ᝠ;->ㅌ()Landroidx/appcompat/view/menu/Ȿ$ᝠ;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    if-eqz v0, :cond_26

    .line 33
    .line 34
    invoke-interface {v0, p1}, Landroidx/appcompat/view/menu/Ȿ$ᝠ;->ܟ(Landroidx/appcompat/view/menu/䊑;)Z

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    return p1

    .line 39
    :cond_26
    return v1
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method

.method public ᝠ(Landroidx/appcompat/view/menu/䊑;Z)V
    .registers 5

    .line 1
    instance-of v0, p1, Landroidx/appcompat/view/menu/ڃ;

    .line 2
    .line 3
    if-eqz v0, :cond_c

    .line 4
    .line 5
    invoke-virtual {p1}, Landroidx/appcompat/view/menu/䊑;->ᱞ()Landroidx/appcompat/view/menu/䊑;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-virtual {v0, v1}, Landroidx/appcompat/view/menu/䊑;->䊑(Z)V

    .line 11
    .line 12
    .line 13
    :cond_c
    iget-object v0, p0, Landroidx/appcompat/widget/ᝠ$ҝ;->ܟ:Landroidx/appcompat/widget/ᝠ;

    .line 14
    .line 15
    invoke-virtual {v0}, Landroidx/appcompat/view/menu/ᝠ;->ㅌ()Landroidx/appcompat/view/menu/Ȿ$ᝠ;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    if-eqz v0, :cond_17

    .line 20
    .line 21
    invoke-interface {v0, p1, p2}, Landroidx/appcompat/view/menu/Ȿ$ᝠ;->ᝠ(Landroidx/appcompat/view/menu/䊑;Z)V

    .line 22
    .line 23
    .line 24
    :cond_17
    return-void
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
