.class public abstract Landroid/support/v4/media/session/ⰼ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/v4/media/session/ⰼ$ᡋ;,
        Landroid/support/v4/media/session/ⰼ$Ⲩ;
    }
.end annotation


# instance fields
.field public ᡋ:Landroid/support/v4/media/session/Ⲩ;

.field public final Ⲩ:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/support/v4/media/session/ⰼ$Ⲩ;

    .line 5
    .line 6
    invoke-direct {v0, p0}, Landroid/support/v4/media/session/ⰼ$Ⲩ;-><init>(Landroid/support/v4/media/session/ⰼ;)V

    .line 7
    .line 8
    .line 9
    invoke-static {v0}, Landroid/support/v4/media/session/䊌;->Ⲩ(Landroid/support/v4/media/session/䊌$Ⲩ;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    iput-object v0, p0, Landroid/support/v4/media/session/ⰼ;->Ⲩ:Ljava/lang/Object;

    .line 14
    .line 15
    return-void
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
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, v0, v1, v1}, Landroid/support/v4/media/session/ⰼ;->ᜩ(ILjava/lang/Object;Landroid/os/Bundle;)V

    .line 5
    .line 6
    .line 7
    return-void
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
.end method

.method public Խ(Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 3

    .line 1
    return-void
.end method

.method public ᜩ(ILjava/lang/Object;Landroid/os/Bundle;)V
    .registers 4

    .line 1
    return-void
.end method

.method public ᡋ(Landroid/os/Bundle;)V
    .registers 2

    .line 1
    return-void
.end method

.method public ⰼ(Landroid/support/v4/media/MediaMetadataCompat;)V
    .registers 2

    .line 1
    return-void
.end method

.method public ⱍ(Ljava/lang/CharSequence;)V
    .registers 2

    .line 1
    return-void
.end method

.method public Ⲩ(Landroid/support/v4/media/session/㷘;)V
    .registers 2

    .line 1
    return-void
.end method

.method public 㫗()V
    .registers 1

    .line 1
    return-void
.end method

.method public 㷘(Landroid/support/v4/media/session/PlaybackStateCompat;)V
    .registers 2

    .line 1
    return-void
.end method

.method public 䊌(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/support/v4/media/session/MediaSessionCompat$QueueItem;",
            ">;)V"
        }
    .end annotation

    .line 1
    return-void
.end method
