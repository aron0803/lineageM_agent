.class public Lଡ଼/ᓶ$Ⲩ;
.super Landroidx/recyclerview/widget/RecyclerView$㳪;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lଡ଼/ᓶ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u2ca8"
.end annotation


# instance fields
.field public Ṝ:Landroid/widget/TextView;

.field public 㬸:Landroidx/appcompat/widget/AppCompatCheckBox;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$㳪;-><init>(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    const v0, 0x7f09011a

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Landroidx/appcompat/widget/AppCompatCheckBox;

    .line 12
    .line 13
    iput-object v0, p0, Lଡ଼/ᓶ$Ⲩ;->㬸:Landroidx/appcompat/widget/AppCompatCheckBox;

    .line 14
    .line 15
    const v0, 0x7f090321

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    check-cast p1, Landroid/widget/TextView;

    .line 23
    .line 24
    iput-object p1, p0, Lଡ଼/ᓶ$Ⲩ;->Ṝ:Landroid/widget/TextView;

    .line 25
    .line 26
    return-void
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

.method public static bridge synthetic ܟ(Lଡ଼/ᓶ$Ⲩ;)Landroid/widget/TextView;
    .registers 1

    .line 1
    iget-object p0, p0, Lଡ଼/ᓶ$Ⲩ;->Ṝ:Landroid/widget/TextView;

    return-object p0
.end method

.method public static bridge synthetic 䆺(Lଡ଼/ᓶ$Ⲩ;)Landroidx/appcompat/widget/AppCompatCheckBox;
    .registers 1

    .line 1
    iget-object p0, p0, Lଡ଼/ᓶ$Ⲩ;->㬸:Landroidx/appcompat/widget/AppCompatCheckBox;

    return-object p0
.end method
