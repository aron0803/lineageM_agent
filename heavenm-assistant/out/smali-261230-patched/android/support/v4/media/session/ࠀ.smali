.class public abstract Landroid/support/v4/media/session/ࠀ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/support/v4/media/session/ࠀ$㟽;,
        Landroid/support/v4/media/session/ࠀ$え;
    }
.end annotation


# instance fields
.field public final え:Ljava/lang/Object;

.field public 㟽:Landroid/support/v4/media/session/え;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/support/v4/media/session/ࠀ$え;

    .line 5
    .line 6
    invoke-direct {v0, p0}, Landroid/support/v4/media/session/ࠀ$え;-><init>(Landroid/support/v4/media/session/ࠀ;)V

    .line 7
    .line 8
    .line 9
    invoke-static {v0}, Landroid/support/v4/media/session/䅓;->え(Landroid/support/v4/media/session/䅓$え;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    iput-object v0, p0, Landroid/support/v4/media/session/ࠀ;->え:Ljava/lang/Object;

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
    invoke-virtual {p0, v0, v1, v1}, Landroid/support/v4/media/session/ࠀ;->㪷(ILjava/lang/Object;Landroid/os/Bundle;)V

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

.method public ࠀ(Landroid/support/v4/media/MediaMetadataCompat;)V
    .registers 2

    .line 1
    return-void
.end method

.method public ᓤ()V
    .registers 1

    .line 1
    return-void
.end method

.method public ᥤ(Landroid/support/v4/media/session/PlaybackStateCompat;)V
    .registers 2

    .line 1
    return-void
.end method

.method public え(Landroid/support/v4/media/session/ᥤ;)V
    .registers 2

    .line 1
    return-void
.end method

.method public 㔜(Ljava/lang/CharSequence;)V
    .registers 2

    .line 1
    return-void
.end method

.method public 㟽(Landroid/os/Bundle;)V
    .registers 2

    .line 1
    return-void
.end method

.method public 㪷(ILjava/lang/Object;Landroid/os/Bundle;)V
    .registers 4

    .line 1
    return-void
.end method

.method public 䅓(Ljava/util/List;)V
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

.method public 䋟(Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 3

    .line 1
    return-void
.end method
