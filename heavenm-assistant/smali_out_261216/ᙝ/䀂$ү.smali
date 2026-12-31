.class public abstract Lᙝ/䀂$ү;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lᙝ/䀂;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "\u04af"
.end annotation


# instance fields
.field public final synthetic ܟ:Lᙝ/䀂;

.field public ᝠ:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>(Lᙝ/䀂;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lᙝ/䀂$ү;->ܟ:Lᙝ/䀂;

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
.method public abstract ܟ()Landroid/content/IntentFilter;
.end method

.method public ᝠ()V
    .registers 3

    .line 1
    iget-object v0, p0, Lᙝ/䀂$ү;->ᝠ:Landroid/content/BroadcastReceiver;

    .line 2
    .line 3
    if-eqz v0, :cond_e

    .line 4
    .line 5
    :try_start_4
    iget-object v1, p0, Lᙝ/䀂$ү;->ܟ:Lᙝ/䀂;

    .line 6
    .line 7
    iget-object v1, v1, Lᙝ/䀂;->ҝ:Landroid/content/Context;

    .line 8
    .line 9
    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_b} :catch_b

    .line 10
    .line 11
    .line 12
    :catch_b
    const/4 v0, 0x0

    .line 13
    iput-object v0, p0, Lᙝ/䀂$ү;->ᝠ:Landroid/content/BroadcastReceiver;

    .line 14
    .line 15
    :cond_e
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

.method public abstract ⵢ()I
.end method

.method public abstract 䀂()V
.end method

.method public 䊑()V
    .registers 4

    .line 1
    invoke-virtual {p0}, Lᙝ/䀂$ү;->ᝠ()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lᙝ/䀂$ү;->ܟ()Landroid/content/IntentFilter;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    if-eqz v0, :cond_24

    .line 9
    .line 10
    invoke-virtual {v0}, Landroid/content/IntentFilter;->countActions()I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-nez v1, :cond_10

    .line 15
    .line 16
    goto :goto_24

    .line 17
    :cond_10
    iget-object v1, p0, Lᙝ/䀂$ү;->ᝠ:Landroid/content/BroadcastReceiver;

    .line 18
    .line 19
    if-nez v1, :cond_1b

    .line 20
    .line 21
    new-instance v1, Lᙝ/䀂$ү$ᝠ;

    .line 22
    .line 23
    invoke-direct {v1, p0}, Lᙝ/䀂$ү$ᝠ;-><init>(Lᙝ/䀂$ү;)V

    .line 24
    .line 25
    .line 26
    iput-object v1, p0, Lᙝ/䀂$ү;->ᝠ:Landroid/content/BroadcastReceiver;

    .line 27
    .line 28
    :cond_1b
    iget-object v1, p0, Lᙝ/䀂$ү;->ܟ:Lᙝ/䀂;

    .line 29
    .line 30
    iget-object v1, v1, Lᙝ/䀂;->ҝ:Landroid/content/Context;

    .line 31
    .line 32
    iget-object v2, p0, Lᙝ/䀂$ү;->ᝠ:Landroid/content/BroadcastReceiver;

    .line 33
    .line 34
    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 35
    .line 36
    .line 37
    :cond_24
    :goto_24
    return-void
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method
