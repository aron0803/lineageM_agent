.class public L㫗/Ⲩ$Ⲩ;
.super Landroid/view/ViewGroup$MarginLayoutParams;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = L㫗/Ⲩ;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u2ca8"
.end annotation


# instance fields
.field public Ⲩ:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 6
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    const p1, 0x800013

    .line 7
    iput p1, p0, L㫗/Ⲩ$Ⲩ;->Ⲩ:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    .line 1
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, L㫗/Ⲩ$Ⲩ;->Ⲩ:I

    .line 3
    sget-object v1, Lⱍ/䅮;->㧷:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 4
    sget p2, Lⱍ/䅮;->㬸:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, L㫗/Ⲩ$Ⲩ;->Ⲩ:I

    .line 5
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
    .registers 2

    .line 11
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x0

    .line 12
    iput p1, p0, L㫗/Ⲩ$Ⲩ;->Ⲩ:I

    return-void
.end method

.method public constructor <init>(L㫗/Ⲩ$Ⲩ;)V
    .registers 3

    .line 8
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, L㫗/Ⲩ$Ⲩ;->Ⲩ:I

    .line 10
    iget p1, p1, L㫗/Ⲩ$Ⲩ;->Ⲩ:I

    iput p1, p0, L㫗/Ⲩ$Ⲩ;->Ⲩ:I

    return-void
.end method
