.class public Landroidx/activity/result/䀂$ⵢ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/activity/result/䀂;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u2d62"
.end annotation


# instance fields
.field public final ܟ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/lifecycle/\u0922;",
            ">;"
        }
    .end annotation
.end field

.field public final ᝠ:Landroidx/lifecycle/ҝ;


# virtual methods
.method public ᝠ()V
    .registers 6

    .line 1
    iget-object v0, p0, Landroidx/activity/result/䀂$ⵢ;->ܟ:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    :goto_7
    if-ge v2, v1, :cond_17

    .line 9
    .line 10
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    add-int/lit8 v2, v2, 0x1

    .line 15
    .line 16
    check-cast v3, Landroidx/lifecycle/ढ;

    .line 17
    .line 18
    iget-object v4, p0, Landroidx/activity/result/䀂$ⵢ;->ᝠ:Landroidx/lifecycle/ҝ;

    .line 19
    .line 20
    invoke-virtual {v4, v3}, Landroidx/lifecycle/ҝ;->ⵢ(Landroidx/lifecycle/Ȿ;)V

    .line 21
    .line 22
    .line 23
    goto :goto_7

    .line 24
    :cond_17
    iget-object v0, p0, Landroidx/activity/result/䀂$ⵢ;->ܟ:Ljava/util/ArrayList;

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 27
    .line 28
    .line 29
    return-void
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
.end method
