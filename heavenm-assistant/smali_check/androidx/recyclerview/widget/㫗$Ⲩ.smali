.class public Landroidx/recyclerview/widget/㫗$Ⲩ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/recyclerview/widget/㫗;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic ᡋ:Landroidx/recyclerview/widget/㫗;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/㫗;)V
    .registers 2

    .line 1
    iput-object p1, p0, Landroidx/recyclerview/widget/㫗$Ⲩ;->ᡋ:Landroidx/recyclerview/widget/㫗;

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
.method public run()V
    .registers 3

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/㫗$Ⲩ;->ᡋ:Landroidx/recyclerview/widget/㫗;

    .line 2
    .line 3
    iget-object v1, v0, Landroidx/recyclerview/widget/㫗;->ⰼ:Landroidx/recyclerview/widget/RecyclerView$㳪;

    .line 4
    .line 5
    if-eqz v1, :cond_25

    .line 6
    .line 7
    invoke-virtual {v0}, Landroidx/recyclerview/widget/㫗;->䀻()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_25

    .line 12
    .line 13
    iget-object v0, p0, Landroidx/recyclerview/widget/㫗$Ⲩ;->ᡋ:Landroidx/recyclerview/widget/㫗;

    .line 14
    .line 15
    iget-object v1, v0, Landroidx/recyclerview/widget/㫗;->ⰼ:Landroidx/recyclerview/widget/RecyclerView$㳪;

    .line 16
    .line 17
    if-eqz v1, :cond_15

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/㫗;->ϖ(Landroidx/recyclerview/widget/RecyclerView$㳪;)V

    .line 20
    .line 21
    .line 22
    :cond_15
    iget-object v0, p0, Landroidx/recyclerview/widget/㫗$Ⲩ;->ᡋ:Landroidx/recyclerview/widget/㫗;

    .line 23
    .line 24
    iget-object v1, v0, Landroidx/recyclerview/widget/㫗;->ฝ:Landroidx/recyclerview/widget/RecyclerView;

    .line 25
    .line 26
    iget-object v0, v0, Landroidx/recyclerview/widget/㫗;->わ:Ljava/lang/Runnable;

    .line 27
    .line 28
    invoke-virtual {v1, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 29
    .line 30
    .line 31
    iget-object v0, p0, Landroidx/recyclerview/widget/㫗$Ⲩ;->ᡋ:Landroidx/recyclerview/widget/㫗;

    .line 32
    .line 33
    iget-object v0, v0, Landroidx/recyclerview/widget/㫗;->ฝ:Landroidx/recyclerview/widget/RecyclerView;

    .line 34
    .line 35
    invoke-static {v0, p0}, L㳪/ᨅ;->㜿(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 36
    .line 37
    .line 38
    :cond_25
    return-void
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method
