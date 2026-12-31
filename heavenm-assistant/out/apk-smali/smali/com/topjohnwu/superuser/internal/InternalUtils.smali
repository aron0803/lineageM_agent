.class public final Lcom/topjohnwu/superuser/internal/InternalUtils;
.super Ljava/lang/Object;
.source "InternalUtils.java"


# static fields
.field private static currentApplication:Ljava/lang/reflect/Method;

.field private static mBaseContext:Ljava/lang/reflect/Field;

.field private static weakContext:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 37
    :try_start_0
    const-class v0, Landroid/content/ContextWrapper;

    const-string v1, "mBase"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/topjohnwu/superuser/internal/InternalUtils;->mBaseContext:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    .line 38
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const-string v0, "android.app.ActivityThread"

    .line 39
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "currentApplication"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    .line 40
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/topjohnwu/superuser/internal/InternalUtils;->currentApplication:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getContext()Landroid/content/Context;
    .locals 1

    .line 65
    sget-object v0, Lcom/topjohnwu/superuser/internal/InternalUtils;->weakContext:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    .line 66
    :cond_0
    sget-object v0, Lcom/topjohnwu/superuser/internal/-$$Lambda$InternalUtils$EVfSvl67XN44sQBAXrRCg91llVg;->INSTANCE:Lcom/topjohnwu/superuser/internal/-$$Lambda$InternalUtils$EVfSvl67XN44sQBAXrRCg91llVg;

    invoke-static {v0}, Lcom/topjohnwu/superuser/internal/UiThreadHandler;->runAndWait(Ljava/lang/Runnable;)V

    .line 74
    :cond_1
    sget-object v0, Lcom/topjohnwu/superuser/internal/InternalUtils;->weakContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    return-object v0
.end method

.method public static hasFlag(I)Z
    .locals 1

    .line 57
    invoke-static {}, Lcom/topjohnwu/superuser/Shell$Config;->getFlags()I

    move-result v0

    invoke-static {v0, p0}, Lcom/topjohnwu/superuser/internal/InternalUtils;->hasFlag(II)Z

    move-result p0

    return p0
.end method

.method public static hasFlag(II)Z
    .locals 0

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$getContext$0()V
    .locals 4

    const/4 v0, 0x0

    .line 68
    :try_start_0
    new-instance v1, Ljava/lang/ref/WeakReference;

    sget-object v2, Lcom/topjohnwu/superuser/internal/InternalUtils;->currentApplication:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/topjohnwu/superuser/internal/InternalUtils;->weakContext:Ljava/lang/ref/WeakReference;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 70
    :catch_0
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/topjohnwu/superuser/internal/InternalUtils;->weakContext:Ljava/lang/ref/WeakReference;

    :goto_0
    return-void
.end method

.method public static log(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x4

    .line 47
    invoke-static {v0}, Lcom/topjohnwu/superuser/internal/InternalUtils;->hasFlag(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static replaceBaseContext(Landroid/content/ContextWrapper;Landroid/content/Context;)V
    .locals 1

    .line 79
    :try_start_0
    sget-object v0, Lcom/topjohnwu/superuser/internal/InternalUtils;->mBaseContext:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static stackTrace(Ljava/lang/Throwable;)V
    .locals 2

    const/4 v0, 0x4

    .line 52
    invoke-static {v0}, Lcom/topjohnwu/superuser/internal/InternalUtils;->hasFlag(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "LIBSU"

    const-string v1, "Internal Error"

    .line 53
    invoke-static {v0, v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    return-void
.end method
