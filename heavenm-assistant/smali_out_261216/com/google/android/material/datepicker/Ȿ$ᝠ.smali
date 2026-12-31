.class public Lcom/google/android/material/datepicker/Ȿ$ᝠ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/material/datepicker/Ȿ;->ⶮ(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic ܟ:Lcom/google/android/material/datepicker/Ȿ;


# direct methods
.method public constructor <init>(Lcom/google/android/material/datepicker/Ȿ;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/google/android/material/datepicker/Ȿ$ᝠ;->ܟ:Lcom/google/android/material/datepicker/Ȿ;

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
    .registers 4

    .line 1
    iget-object p1, p0, Lcom/google/android/material/datepicker/Ȿ$ᝠ;->ܟ:Lcom/google/android/material/datepicker/Ȿ;

    .line 2
    .line 3
    invoke-static {p1}, Lcom/google/android/material/datepicker/Ȿ;->㠱(Lcom/google/android/material/datepicker/Ȿ;)Ljava/util/LinkedHashSet;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p1}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_20

    .line 16
    .line 17
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Lcom/google/android/material/datepicker/ⵁ;

    .line 22
    .line 23
    iget-object v1, p0, Lcom/google/android/material/datepicker/Ȿ$ᝠ;->ܟ:Lcom/google/android/material/datepicker/Ȿ;

    .line 24
    .line 25
    invoke-virtual {v1}, Lcom/google/android/material/datepicker/Ȿ;->㚟()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-interface {v0, v1}, Lcom/google/android/material/datepicker/ⵁ;->ᝠ(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    goto :goto_a

    .line 33
    :cond_20
    iget-object p1, p0, Lcom/google/android/material/datepicker/Ȿ$ᝠ;->ܟ:Lcom/google/android/material/datepicker/Ȿ;

    .line 34
    .line 35
    invoke-virtual {p1}, Landroidx/fragment/app/䀂;->ᜋ()V

    .line 36
    .line 37
    .line 38
    return-void
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
.end method
