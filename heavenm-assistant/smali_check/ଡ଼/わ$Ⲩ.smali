.class public Lଡ଼/わ$Ⲩ;
.super Landroidx/recyclerview/widget/RecyclerView$㳪;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lଡ଼/わ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u2ca8"
.end annotation


# instance fields
.field public ᐂ:Landroid/widget/TextView;

.field public Ṝ:Landroid/widget/TextView;

.field public ⲏ:Landroidx/appcompat/widget/AppCompatCheckBox;

.field public 㬸:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/widget/LinearLayout;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$㳪;-><init>(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lଡ଼/わ$Ⲩ;->㬸:Landroid/widget/LinearLayout;

    .line 5
    .line 6
    const v0, 0x7f09030c

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    check-cast v0, Landroid/widget/TextView;

    .line 14
    .line 15
    iput-object v0, p0, Lଡ଼/わ$Ⲩ;->Ṝ:Landroid/widget/TextView;

    .line 16
    .line 17
    const v0, 0x7f0900db

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    check-cast v0, Landroidx/appcompat/widget/AppCompatCheckBox;

    .line 25
    .line 26
    iput-object v0, p0, Lଡ଼/わ$Ⲩ;->ⲏ:Landroidx/appcompat/widget/AppCompatCheckBox;

    .line 27
    .line 28
    const v0, 0x7f090316

    .line 29
    .line 30
    .line 31
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    check-cast p1, Landroid/widget/TextView;

    .line 36
    .line 37
    iput-object p1, p0, Lଡ଼/わ$Ⲩ;->ᐂ:Landroid/widget/TextView;

    .line 38
    .line 39
    return-void
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method
