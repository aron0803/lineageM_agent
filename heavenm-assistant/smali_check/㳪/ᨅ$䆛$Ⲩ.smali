.class public L㳪/ᨅ$䆛$Ⲩ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = L㳪/ᨅ$䆛;->㬸(Landroid/view/View;L㳪/₪;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic ᡋ:Landroid/view/View;

.field public final synthetic ⰼ:L㳪/₪;

.field public Ⲩ:L㳪/㾪;


# direct methods
.method public constructor <init>(Landroid/view/View;L㳪/₪;)V
    .registers 3

    .line 1
    iput-object p1, p0, L㳪/ᨅ$䆛$Ⲩ;->ᡋ:Landroid/view/View;

    .line 2
    .line 3
    iput-object p2, p0, L㳪/ᨅ$䆛$Ⲩ;->ⰼ:L㳪/₪;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    const/4 p1, 0x0

    .line 9
    iput-object p1, p0, L㳪/ᨅ$䆛$Ⲩ;->Ⲩ:L㳪/㾪;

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
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 7

    .line 1
    invoke-static {p2, p1}, L㳪/㾪;->ⲏ(Landroid/view/WindowInsets;Landroid/view/View;)L㳪/㾪;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v2, 0x1e

    .line 8
    .line 9
    if-ge v1, v2, :cond_22

    .line 10
    .line 11
    iget-object v3, p0, L㳪/ᨅ$䆛$Ⲩ;->ᡋ:Landroid/view/View;

    .line 12
    .line 13
    invoke-static {p2, v3}, L㳪/ᨅ$䆛;->Ⲩ(Landroid/view/WindowInsets;Landroid/view/View;)V

    .line 14
    .line 15
    .line 16
    iget-object p2, p0, L㳪/ᨅ$䆛$Ⲩ;->Ⲩ:L㳪/㾪;

    .line 17
    .line 18
    invoke-virtual {v0, p2}, L㳪/㾪;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result p2

    .line 22
    if-eqz p2, :cond_22

    .line 23
    .line 24
    iget-object p2, p0, L㳪/ᨅ$䆛$Ⲩ;->ⰼ:L㳪/₪;

    .line 25
    .line 26
    invoke-interface {p2, p1, v0}, L㳪/₪;->Ⲩ(Landroid/view/View;L㳪/㾪;)L㳪/㾪;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-virtual {p1}, L㳪/㾪;->㬸()Landroid/view/WindowInsets;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    return-object p1

    .line 35
    :cond_22
    iput-object v0, p0, L㳪/ᨅ$䆛$Ⲩ;->Ⲩ:L㳪/㾪;

    .line 36
    .line 37
    iget-object p2, p0, L㳪/ᨅ$䆛$Ⲩ;->ⰼ:L㳪/₪;

    .line 38
    .line 39
    invoke-interface {p2, p1, v0}, L㳪/₪;->Ⲩ(Landroid/view/View;L㳪/㾪;)L㳪/㾪;

    .line 40
    .line 41
    .line 42
    move-result-object p2

    .line 43
    if-lt v1, v2, :cond_31

    .line 44
    .line 45
    invoke-virtual {p2}, L㳪/㾪;->㬸()Landroid/view/WindowInsets;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    return-object p1

    .line 50
    :cond_31
    invoke-static {p1}, L㳪/ᨅ;->䆚(Landroid/view/View;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p2}, L㳪/㾪;->㬸()Landroid/view/WindowInsets;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    return-object p1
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
