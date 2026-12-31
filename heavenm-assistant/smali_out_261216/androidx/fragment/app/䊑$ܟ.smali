.class public Landroidx/fragment/app/䊑$ܟ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lⵢ/ܟ;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/fragment/app/䊑;->䈕()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic ᝠ:Landroidx/fragment/app/䊑;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/䊑;)V
    .registers 2

    .line 1
    iput-object p1, p0, Landroidx/fragment/app/䊑$ܟ;->ᝠ:Landroidx/fragment/app/䊑;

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
.method public ᝠ(Landroid/content/Context;)V
    .registers 3

    .line 1
    iget-object p1, p0, Landroidx/fragment/app/䊑$ܟ;->ᝠ:Landroidx/fragment/app/䊑;

    .line 2
    .line 3
    iget-object p1, p1, Landroidx/fragment/app/䊑;->ڃ:Landroidx/fragment/app/Ȿ;

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    invoke-virtual {p1, v0}, Landroidx/fragment/app/Ȿ;->ᝠ(Landroidx/fragment/app/Fragment;)V

    .line 7
    .line 8
    .line 9
    iget-object p1, p0, Landroidx/fragment/app/䊑$ܟ;->ᝠ:Landroidx/fragment/app/䊑;

    .line 10
    .line 11
    invoke-virtual {p1}, Landroidx/activity/ComponentActivity;->䀂()Landroidx/savedstate/SavedStateRegistry;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    const-string v0, "android:support:fragments"

    .line 16
    .line 17
    invoke-virtual {p1, v0}, Landroidx/savedstate/SavedStateRegistry;->ᝠ(Ljava/lang/String;)Landroid/os/Bundle;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    if-eqz p1, :cond_21

    .line 22
    .line 23
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    iget-object v0, p0, Landroidx/fragment/app/䊑$ܟ;->ᝠ:Landroidx/fragment/app/䊑;

    .line 28
    .line 29
    iget-object v0, v0, Landroidx/fragment/app/䊑;->ڃ:Landroidx/fragment/app/Ȿ;

    .line 30
    .line 31
    invoke-virtual {v0, p1}, Landroidx/fragment/app/Ȿ;->䈕(Landroid/os/Parcelable;)V

    .line 32
    .line 33
    .line 34
    :cond_21
    return-void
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
