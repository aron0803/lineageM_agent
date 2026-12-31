.class public Landroidx/fragment/app/䊌$Ⲩ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/savedstate/SavedStateRegistry$ᡋ;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/fragment/app/䊌;->ⲏ()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic Ⲩ:Landroidx/fragment/app/䊌;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/䊌;)V
    .registers 2

    .line 1
    iput-object p1, p0, Landroidx/fragment/app/䊌$Ⲩ;->Ⲩ:Landroidx/fragment/app/䊌;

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
.method public Ⲩ()Landroid/os/Bundle;
    .registers 4

    .line 1
    new-instance v0, Landroid/os/Bundle;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Landroidx/fragment/app/䊌$Ⲩ;->Ⲩ:Landroidx/fragment/app/䊌;

    .line 7
    .line 8
    invoke-virtual {v1}, Landroidx/fragment/app/䊌;->ᐂ()V

    .line 9
    .line 10
    .line 11
    iget-object v1, p0, Landroidx/fragment/app/䊌$Ⲩ;->Ⲩ:Landroidx/fragment/app/䊌;

    .line 12
    .line 13
    iget-object v1, v1, Landroidx/fragment/app/䊌;->䆛:Landroidx/lifecycle/㭈;

    .line 14
    .line 15
    sget-object v2, Landroidx/lifecycle/ⱍ$ᡋ;->ON_STOP:Landroidx/lifecycle/ⱍ$ᡋ;

    .line 16
    .line 17
    invoke-virtual {v1, v2}, Landroidx/lifecycle/㭈;->Խ(Landroidx/lifecycle/ⱍ$ᡋ;)V

    .line 18
    .line 19
    .line 20
    iget-object v1, p0, Landroidx/fragment/app/䊌$Ⲩ;->Ⲩ:Landroidx/fragment/app/䊌;

    .line 21
    .line 22
    iget-object v1, v1, Landroidx/fragment/app/䊌;->㿊:Landroidx/fragment/app/ᜩ;

    .line 23
    .line 24
    invoke-virtual {v1}, Landroidx/fragment/app/ᜩ;->ᐂ()Landroid/os/Parcelable;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    if-eqz v1, :cond_22

    .line 29
    .line 30
    const-string v2, "android:support:fragments"

    .line 31
    .line 32
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 33
    .line 34
    .line 35
    :cond_22
    return-object v0
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method
