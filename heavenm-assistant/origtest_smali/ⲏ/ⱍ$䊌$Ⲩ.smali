.class public Lⲏ/ⱍ$䊌$Ⲩ;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lⲏ/ⱍ$䊌;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "\u2ca8"
.end annotation


# static fields
.field public static ᡋ:Ljava/lang/reflect/Method;

.field public static ⰼ:Z

.field public static final Ⲩ:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lⲏ/ⱍ$䊌$Ⲩ;->Ⲩ:Ljava/lang/Object;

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

.method public static Ⲩ(Landroid/content/res/Resources$Theme;)V
    .registers 6

    .line 1
    sget-object v0, Lⲏ/ⱍ$䊌$Ⲩ;->Ⲩ:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    sget-boolean v1, Lⲏ/ⱍ$䊌$Ⲩ;->ⰼ:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_17

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    if-nez v1, :cond_1b

    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    :try_start_9
    const-class v3, Landroid/content/res/Resources$Theme;

    .line 11
    .line 12
    const-string v4, "rebase"

    .line 13
    .line 14
    invoke-virtual {v3, v4, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    sput-object v3, Lⲏ/ⱍ$䊌$Ⲩ;->ᡋ:Ljava/lang/reflect/Method;

    .line 19
    .line 20
    invoke-virtual {v3, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_16
    .catch Ljava/lang/NoSuchMethodException; {:try_start_9 .. :try_end_16} :catch_19
    .catchall {:try_start_9 .. :try_end_16} :catchall_17

    .line 21
    .line 22
    .line 23
    goto :goto_19

    .line 24
    :catchall_17
    move-exception p0

    .line 25
    goto :goto_27

    .line 26
    :catch_19
    :goto_19
    :try_start_19
    sput-boolean v1, Lⲏ/ⱍ$䊌$Ⲩ;->ⰼ:Z

    .line 27
    .line 28
    :cond_1b
    sget-object v1, Lⲏ/ⱍ$䊌$Ⲩ;->ᡋ:Ljava/lang/reflect/Method;
    :try_end_1d
    .catchall {:try_start_19 .. :try_end_1d} :catchall_17

    .line 29
    .line 30
    if-eqz v1, :cond_25

    .line 31
    .line 32
    :try_start_1f
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_22
    .catch Ljava/lang/IllegalAccessException; {:try_start_1f .. :try_end_22} :catch_23
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1f .. :try_end_22} :catch_23
    .catchall {:try_start_1f .. :try_end_22} :catchall_17

    .line 33
    .line 34
    .line 35
    goto :goto_25

    .line 36
    :catch_23
    :try_start_23
    sput-object v2, Lⲏ/ⱍ$䊌$Ⲩ;->ᡋ:Ljava/lang/reflect/Method;

    .line 37
    .line 38
    :cond_25
    :goto_25
    monitor-exit v0

    .line 39
    return-void

    .line 40
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_23 .. :try_end_28} :catchall_17

    .line 41
    throw p0
    .line 42
    .line 43
    .line 44
.end method
