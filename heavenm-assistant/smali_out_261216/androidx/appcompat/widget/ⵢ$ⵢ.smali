.class public Landroidx/appcompat/widget/ⵢ$ⵢ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/appcompat/widget/ⵢ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "\u2d62"
.end annotation


# instance fields
.field public final synthetic ܟ:Landroidx/appcompat/widget/ⵢ;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/ⵢ;)V
    .registers 2

    .line 1
    iput-object p1, p0, Landroidx/appcompat/widget/ⵢ$ⵢ;->ܟ:Landroidx/appcompat/widget/ⵢ;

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
.method public onClick(Landroid/view/View;)V
    .registers 7

    .line 1
    move-object v0, p1

    .line 2
    check-cast v0, Landroidx/appcompat/widget/ⵢ$䀂;

    .line 3
    .line 4
    invoke-virtual {v0}, Landroidx/appcompat/widget/ⵢ$䀂;->ܟ()Lᙝ/ᝠ$ⵢ;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {v0}, Lᙝ/ᝠ$ⵢ;->䊑()V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Landroidx/appcompat/widget/ⵢ$ⵢ;->ܟ:Landroidx/appcompat/widget/ⵢ;

    .line 12
    .line 13
    iget-object v0, v0, Landroidx/appcompat/widget/ⵢ;->䀂:Landroidx/appcompat/widget/ܟ;

    .line 14
    .line 15
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    const/4 v1, 0x0

    .line 20
    move v2, v1

    .line 21
    :goto_14
    if-ge v2, v0, :cond_29

    .line 22
    .line 23
    iget-object v3, p0, Landroidx/appcompat/widget/ⵢ$ⵢ;->ܟ:Landroidx/appcompat/widget/ⵢ;

    .line 24
    .line 25
    iget-object v3, v3, Landroidx/appcompat/widget/ⵢ;->䀂:Landroidx/appcompat/widget/ܟ;

    .line 26
    .line 27
    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    if-ne v3, p1, :cond_22

    .line 32
    .line 33
    const/4 v4, 0x1

    .line 34
    goto :goto_23

    .line 35
    :cond_22
    move v4, v1

    .line 36
    :goto_23
    invoke-virtual {v3, v4}, Landroid/view/View;->setSelected(Z)V

    .line 37
    .line 38
    .line 39
    add-int/lit8 v2, v2, 0x1

    .line 40
    .line 41
    goto :goto_14

    .line 42
    :cond_29
    return-void
    .line 43
    .line 44
.end method
