.class public L㫙/〇$え;
.super Landroidx/recyclerview/widget/RecyclerView$ຟ;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㫙/〇;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u3048"
.end annotation


# instance fields
.field public ԋ:Landroid/widget/LinearLayout;

.field public ಯ:Landroid/widget/TextView;

.field public 㒄:Landroidx/appcompat/widget/AppCompatCheckBox;

.field public 㾪:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/widget/LinearLayout;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ຟ;-><init>(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, L㫙/〇$え;->ԋ:Landroid/widget/LinearLayout;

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
    iput-object v0, p0, L㫙/〇$え;->㾪:Landroid/widget/TextView;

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
    iput-object v0, p0, L㫙/〇$え;->㒄:Landroidx/appcompat/widget/AppCompatCheckBox;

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
    iput-object p1, p0, L㫙/〇$え;->ಯ:Landroid/widget/TextView;

    .line 38
    .line 39
    return-void
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method
