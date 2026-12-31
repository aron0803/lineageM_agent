.class public L㫙/㙩$え;
.super Landroidx/recyclerview/widget/RecyclerView$ຟ;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㫙/㙩;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u3048"
.end annotation


# instance fields
.field public ԋ:Landroidx/appcompat/widget/AppCompatCheckBox;

.field public 㾪:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ຟ;-><init>(Landroid/view/View;)V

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
    iput-object v0, p0, L㫙/㙩$え;->ԋ:Landroidx/appcompat/widget/AppCompatCheckBox;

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
    iput-object p1, p0, L㫙/㙩$え;->㾪:Landroid/widget/TextView;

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

.method public static bridge synthetic 㴟(L㫙/㙩$え;)Landroid/widget/TextView;
    .registers 1

    .line 1
    iget-object p0, p0, L㫙/㙩$え;->㾪:Landroid/widget/TextView;

    return-object p0
.end method

.method public static bridge synthetic 䅈(L㫙/㙩$え;)Landroidx/appcompat/widget/AppCompatCheckBox;
    .registers 1

    .line 1
    iget-object p0, p0, L㫙/㙩$え;->ԋ:Landroidx/appcompat/widget/AppCompatCheckBox;

    return-object p0
.end method
