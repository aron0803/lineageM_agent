.class public Landroidx/lifecycle/ฝ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/䅮;


# static fields
.field public static final 䅮:Landroidx/lifecycle/ฝ;


# instance fields
.field public Խ:Ljava/lang/Runnable;

.field public ᜩ:Landroidx/lifecycle/㧷$Ⲩ;

.field public ᡋ:I

.field public ⰼ:I

.field public ⱍ:Landroid/os/Handler;

.field public final 㫗:Landroidx/lifecycle/㭈;

.field public 㷘:Z

.field public 䊌:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroidx/lifecycle/ฝ;

    .line 2
    .line 3
    invoke-direct {v0}, Landroidx/lifecycle/ฝ;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroidx/lifecycle/ฝ;->䅮:Landroidx/lifecycle/ฝ;

    .line 7
    .line 8
    return-void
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

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Landroidx/lifecycle/ฝ;->ᡋ:I

    .line 6
    .line 7
    iput v0, p0, Landroidx/lifecycle/ฝ;->ⰼ:I

    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    iput-boolean v0, p0, Landroidx/lifecycle/ฝ;->㷘:Z

    .line 11
    .line 12
    iput-boolean v0, p0, Landroidx/lifecycle/ฝ;->䊌:Z

    .line 13
    .line 14
    new-instance v0, Landroidx/lifecycle/㭈;

    .line 15
    .line 16
    invoke-direct {v0, p0}, Landroidx/lifecycle/㭈;-><init>(Landroidx/lifecycle/䅮;)V

    .line 17
    .line 18
    .line 19
    iput-object v0, p0, Landroidx/lifecycle/ฝ;->㫗:Landroidx/lifecycle/㭈;

    .line 20
    .line 21
    new-instance v0, Landroidx/lifecycle/ฝ$Ⲩ;

    .line 22
    .line 23
    invoke-direct {v0, p0}, Landroidx/lifecycle/ฝ$Ⲩ;-><init>(Landroidx/lifecycle/ฝ;)V

    .line 24
    .line 25
    .line 26
    iput-object v0, p0, Landroidx/lifecycle/ฝ;->Խ:Ljava/lang/Runnable;

    .line 27
    .line 28
    new-instance v0, Landroidx/lifecycle/ฝ$ᡋ;

    .line 29
    .line 30
    invoke-direct {v0, p0}, Landroidx/lifecycle/ฝ$ᡋ;-><init>(Landroidx/lifecycle/ฝ;)V

    .line 31
    .line 32
    .line 33
    iput-object v0, p0, Landroidx/lifecycle/ฝ;->ᜩ:Landroidx/lifecycle/㧷$Ⲩ;

    .line 34
    .line 35
    return-void
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
.end method

.method public static 㭈()Landroidx/lifecycle/䅮;
    .registers 1

    .line 1
    sget-object v0, Landroidx/lifecycle/ฝ;->䅮:Landroidx/lifecycle/ฝ;

    .line 2
    .line 3
    return-object v0
    .line 4
    .line 5
    .line 6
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
.end method

.method public static 㿊(Landroid/content/Context;)V
    .registers 2

    .line 1
    sget-object v0, Landroidx/lifecycle/ฝ;->䅮:Landroidx/lifecycle/ฝ;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Landroidx/lifecycle/ฝ;->Խ(Landroid/content/Context;)V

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
.method public Խ(Landroid/content/Context;)V
    .registers 4

    .line 1
    new-instance v0, Landroid/os/Handler;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object v0, p0, Landroidx/lifecycle/ฝ;->ⱍ:Landroid/os/Handler;

    .line 7
    .line 8
    iget-object v0, p0, Landroidx/lifecycle/ฝ;->㫗:Landroidx/lifecycle/㭈;

    .line 9
    .line 10
    sget-object v1, Landroidx/lifecycle/ⱍ$ᡋ;->ON_CREATE:Landroidx/lifecycle/ⱍ$ᡋ;

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Landroidx/lifecycle/㭈;->Խ(Landroidx/lifecycle/ⱍ$ᡋ;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    check-cast p1, Landroid/app/Application;

    .line 20
    .line 21
    new-instance v0, Landroidx/lifecycle/ฝ$ⰼ;

    .line 22
    .line 23
    invoke-direct {v0, p0}, Landroidx/lifecycle/ฝ$ⰼ;-><init>(Landroidx/lifecycle/ฝ;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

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
    .line 44
.end method

.method public ᜩ()V
    .registers 3

    .line 1
    iget v0, p0, Landroidx/lifecycle/ฝ;->ⰼ:I

    .line 2
    .line 3
    if-nez v0, :cond_e

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    iput-boolean v0, p0, Landroidx/lifecycle/ฝ;->㷘:Z

    .line 7
    .line 8
    iget-object v0, p0, Landroidx/lifecycle/ฝ;->㫗:Landroidx/lifecycle/㭈;

    .line 9
    .line 10
    sget-object v1, Landroidx/lifecycle/ⱍ$ᡋ;->ON_PAUSE:Landroidx/lifecycle/ⱍ$ᡋ;

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Landroidx/lifecycle/㭈;->Խ(Landroidx/lifecycle/ⱍ$ᡋ;)V

    .line 13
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

.method public ᡋ()V
    .registers 5

    .line 1
    iget v0, p0, Landroidx/lifecycle/ฝ;->ⰼ:I

    .line 2
    .line 3
    add-int/lit8 v0, v0, -0x1

    .line 4
    .line 5
    iput v0, p0, Landroidx/lifecycle/ฝ;->ⰼ:I

    .line 6
    .line 7
    if-nez v0, :cond_11

    .line 8
    .line 9
    iget-object v0, p0, Landroidx/lifecycle/ฝ;->ⱍ:Landroid/os/Handler;

    .line 10
    .line 11
    iget-object v1, p0, Landroidx/lifecycle/ฝ;->Խ:Ljava/lang/Runnable;

    .line 12
    .line 13
    const-wide/16 v2, 0x2bc

    .line 14
    .line 15
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 16
    .line 17
    .line 18
    :cond_11
    return-void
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

.method public ⱍ()V
    .registers 3

    .line 1
    iget v0, p0, Landroidx/lifecycle/ฝ;->ᡋ:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    add-int/2addr v0, v1

    .line 5
    iput v0, p0, Landroidx/lifecycle/ฝ;->ᡋ:I

    .line 6
    .line 7
    if-ne v0, v1, :cond_16

    .line 8
    .line 9
    iget-boolean v0, p0, Landroidx/lifecycle/ฝ;->䊌:Z

    .line 10
    .line 11
    if-eqz v0, :cond_16

    .line 12
    .line 13
    iget-object v0, p0, Landroidx/lifecycle/ฝ;->㫗:Landroidx/lifecycle/㭈;

    .line 14
    .line 15
    sget-object v1, Landroidx/lifecycle/ⱍ$ᡋ;->ON_START:Landroidx/lifecycle/ⱍ$ᡋ;

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Landroidx/lifecycle/㭈;->Խ(Landroidx/lifecycle/ⱍ$ᡋ;)V

    .line 18
    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Landroidx/lifecycle/ฝ;->䊌:Z

    .line 22
    .line 23
    :cond_16
    return-void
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

.method public Ⲩ()Landroidx/lifecycle/ⱍ;
    .registers 2

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/ฝ;->㫗:Landroidx/lifecycle/㭈;

    .line 2
    .line 3
    return-object v0
    .line 4
    .line 5
    .line 6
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
.end method

.method public 㫗()V
    .registers 2

    .line 1
    iget v0, p0, Landroidx/lifecycle/ฝ;->ᡋ:I

    .line 2
    .line 3
    add-int/lit8 v0, v0, -0x1

    .line 4
    .line 5
    iput v0, p0, Landroidx/lifecycle/ฝ;->ᡋ:I

    .line 6
    .line 7
    invoke-virtual {p0}, Landroidx/lifecycle/ฝ;->䅮()V

    .line 8
    .line 9
    .line 10
    return-void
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

.method public 䅮()V
    .registers 3

    .line 1
    iget v0, p0, Landroidx/lifecycle/ฝ;->ᡋ:I

    .line 2
    .line 3
    if-nez v0, :cond_12

    .line 4
    .line 5
    iget-boolean v0, p0, Landroidx/lifecycle/ฝ;->㷘:Z

    .line 6
    .line 7
    if-eqz v0, :cond_12

    .line 8
    .line 9
    iget-object v0, p0, Landroidx/lifecycle/ฝ;->㫗:Landroidx/lifecycle/㭈;

    .line 10
    .line 11
    sget-object v1, Landroidx/lifecycle/ⱍ$ᡋ;->ON_STOP:Landroidx/lifecycle/ⱍ$ᡋ;

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Landroidx/lifecycle/㭈;->Խ(Landroidx/lifecycle/ⱍ$ᡋ;)V

    .line 14
    .line 15
    .line 16
    const/4 v0, 0x1

    .line 17
    iput-boolean v0, p0, Landroidx/lifecycle/ฝ;->䊌:Z

    .line 18
    .line 19
    :cond_12
    return-void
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

.method public 䊌()V
    .registers 3

    .line 1
    iget v0, p0, Landroidx/lifecycle/ฝ;->ⰼ:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    add-int/2addr v0, v1

    .line 5
    iput v0, p0, Landroidx/lifecycle/ฝ;->ⰼ:I

    .line 6
    .line 7
    if-ne v0, v1, :cond_1e

    .line 8
    .line 9
    iget-boolean v0, p0, Landroidx/lifecycle/ฝ;->㷘:Z

    .line 10
    .line 11
    if-eqz v0, :cond_17

    .line 12
    .line 13
    iget-object v0, p0, Landroidx/lifecycle/ฝ;->㫗:Landroidx/lifecycle/㭈;

    .line 14
    .line 15
    sget-object v1, Landroidx/lifecycle/ⱍ$ᡋ;->ON_RESUME:Landroidx/lifecycle/ⱍ$ᡋ;

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Landroidx/lifecycle/㭈;->Խ(Landroidx/lifecycle/ⱍ$ᡋ;)V

    .line 18
    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Landroidx/lifecycle/ฝ;->㷘:Z

    .line 22
    .line 23
    return-void

    .line 24
    :cond_17
    iget-object v0, p0, Landroidx/lifecycle/ฝ;->ⱍ:Landroid/os/Handler;

    .line 25
    .line 26
    iget-object v1, p0, Landroidx/lifecycle/ฝ;->Խ:Ljava/lang/Runnable;

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 29
    .line 30
    .line 31
    :cond_1e
    return-void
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
