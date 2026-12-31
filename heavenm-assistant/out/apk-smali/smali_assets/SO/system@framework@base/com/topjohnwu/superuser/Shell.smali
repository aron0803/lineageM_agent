.class public abstract Lcom/topjohnwu/superuser/Shell;
.super Ljava/lang/Object;
.source "Shell.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/topjohnwu/superuser/Shell$GetShellCallback;,
        Lcom/topjohnwu/superuser/Shell$Initializer;,
        Lcom/topjohnwu/superuser/Shell$Job;,
        Lcom/topjohnwu/superuser/Shell$ResultCallback;,
        Lcom/topjohnwu/superuser/Shell$Result;,
        Lcom/topjohnwu/superuser/Shell$Task;,
        Lcom/topjohnwu/superuser/Shell$Config;
    }
.end annotation


# static fields
.field public static final EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field public static final FLAG_MOUNT_MASTER:I = 0x2

.field public static final FLAG_NON_ROOT_SHELL:I = 0x1

.field public static final FLAG_REDIRECT_STDERR:I = 0x8

.field public static final FLAG_USE_MAGISK_BUSYBOX:I = 0x10

.field public static final FLAG_VERBOSE_LOGGING:I = 0x4

.field public static final NON_ROOT_SHELL:I = 0x0

.field public static final ROOT_MOUNT_MASTER:I = 0x2

.field public static final ROOT_SHELL:I = 0x1

.field public static final UNKNOWN:I = -0x1

.field private static flags:I

.field private static globalShell:Lcom/topjohnwu/superuser/Shell;

.field private static initClasses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/topjohnwu/superuser/Shell$Initializer;",
            ">;>;"
        }
    .end annotation
.end field

.field private static isInitGlobal:Z

.field private static timeout:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 132
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/topjohnwu/superuser/Shell;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x0

    .line 134
    sput v0, Lcom/topjohnwu/superuser/Shell;->flags:I

    const-wide/16 v0, 0x14

    .line 135
    sput-wide v0, Lcom/topjohnwu/superuser/Shell;->timeout:J

    .line 137
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/topjohnwu/superuser/Shell;->initClasses:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/List;
    .locals 1

    .line 60
    sget-object v0, Lcom/topjohnwu/superuser/Shell;->initClasses:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$100()I
    .locals 1

    .line 60
    sget v0, Lcom/topjohnwu/superuser/Shell;->flags:I

    return v0
.end method

.method static synthetic access$102(I)I
    .locals 0

    .line 60
    sput p0, Lcom/topjohnwu/superuser/Shell;->flags:I

    return p0
.end method

.method static synthetic access$202(J)J
    .locals 0

    .line 60
    sput-wide p0, Lcom/topjohnwu/superuser/Shell;->timeout:J

    return-wide p0
.end method

.method public static getCachedShell()Lcom/topjohnwu/superuser/Shell;
    .locals 1

    .line 185
    sget-object v0, Lcom/topjohnwu/superuser/Shell;->globalShell:Lcom/topjohnwu/superuser/Shell;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/topjohnwu/superuser/Shell;->getStatus()I

    move-result v0

    if-gez v0, :cond_0

    const/4 v0, 0x0

    .line 186
    sput-object v0, Lcom/topjohnwu/superuser/Shell;->globalShell:Lcom/topjohnwu/superuser/Shell;

    .line 187
    :cond_0
    sget-object v0, Lcom/topjohnwu/superuser/Shell;->globalShell:Lcom/topjohnwu/superuser/Shell;

    return-object v0
.end method

.method public static declared-synchronized getShell()Lcom/topjohnwu/superuser/Shell;
    .locals 3

    const-class v0, Lcom/topjohnwu/superuser/Shell;

    monitor-enter v0

    .line 149
    :try_start_0
    invoke-static {}, Lcom/topjohnwu/superuser/Shell;->getCachedShell()Lcom/topjohnwu/superuser/Shell;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 151
    sput-boolean v1, Lcom/topjohnwu/superuser/Shell;->isInitGlobal:Z

    .line 152
    invoke-static {}, Lcom/topjohnwu/superuser/Shell;->newInstance()Lcom/topjohnwu/superuser/Shell;

    move-result-object v1

    const/4 v2, 0x0

    .line 153
    sput-boolean v2, Lcom/topjohnwu/superuser/Shell;->isInitGlobal:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 155
    :cond_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getShell(Lcom/topjohnwu/superuser/Shell$GetShellCallback;)V
    .locals 2

    .line 166
    invoke-static {}, Lcom/topjohnwu/superuser/Shell;->getCachedShell()Lcom/topjohnwu/superuser/Shell;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 169
    new-instance v1, Lcom/topjohnwu/superuser/-$$Lambda$Shell$I9SbZmUu_sLyr2y1_hBHbLCpde0;

    invoke-direct {v1, p0, v0}, Lcom/topjohnwu/superuser/-$$Lambda$Shell$I9SbZmUu_sLyr2y1_hBHbLCpde0;-><init>(Lcom/topjohnwu/superuser/Shell$GetShellCallback;Lcom/topjohnwu/superuser/Shell;)V

    invoke-static {v1}, Lcom/topjohnwu/superuser/internal/UiThreadHandler;->run(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 172
    :cond_0
    sget-object v0, Lcom/topjohnwu/superuser/Shell;->EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/topjohnwu/superuser/-$$Lambda$Shell$p_7swoGsNatxLyOe51rhjEJhNwA;

    invoke-direct {v1, p0}, Lcom/topjohnwu/superuser/-$$Lambda$Shell$p_7swoGsNatxLyOe51rhjEJhNwA;-><init>(Lcom/topjohnwu/superuser/Shell$GetShellCallback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :goto_0
    return-void
.end method

.method static synthetic lambda$getShell$0(Lcom/topjohnwu/superuser/Shell$GetShellCallback;Lcom/topjohnwu/superuser/Shell;)V
    .locals 0

    .line 169
    invoke-interface {p0, p1}, Lcom/topjohnwu/superuser/Shell$GetShellCallback;->onShell(Lcom/topjohnwu/superuser/Shell;)V

    return-void
.end method

.method static synthetic lambda$getShell$2(Lcom/topjohnwu/superuser/Shell$GetShellCallback;)V
    .locals 2

    .line 173
    invoke-static {}, Lcom/topjohnwu/superuser/Shell;->getShell()Lcom/topjohnwu/superuser/Shell;

    move-result-object v0

    .line 174
    new-instance v1, Lcom/topjohnwu/superuser/-$$Lambda$Shell$H8etEBQbOacZ7x2siqeEpU2VdQA;

    invoke-direct {v1, p0, v0}, Lcom/topjohnwu/superuser/-$$Lambda$Shell$H8etEBQbOacZ7x2siqeEpU2VdQA;-><init>(Lcom/topjohnwu/superuser/Shell$GetShellCallback;Lcom/topjohnwu/superuser/Shell;)V

    invoke-static {v1}, Lcom/topjohnwu/superuser/internal/UiThreadHandler;->run(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$null$1(Lcom/topjohnwu/superuser/Shell$GetShellCallback;Lcom/topjohnwu/superuser/Shell;)V
    .locals 0

    .line 174
    invoke-interface {p0, p1}, Lcom/topjohnwu/superuser/Shell$GetShellCallback;->onShell(Lcom/topjohnwu/superuser/Shell;)V

    return-void
.end method

.method public static newInstance()Lcom/topjohnwu/superuser/Shell;
    .locals 6

    const/4 v0, 0x1

    .line 222
    invoke-static {v0}, Lcom/topjohnwu/superuser/internal/InternalUtils;->hasFlag(I)Z

    move-result v1

    const-string v2, "su"

    const/4 v3, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x2

    invoke-static {v1}, Lcom/topjohnwu/superuser/internal/InternalUtils;->hasFlag(I)Z

    move-result v4

    if-eqz v4, :cond_0

    :try_start_0
    const-string v4, "--mount-master"

    .line 224
    filled-new-array {v2, v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/topjohnwu/superuser/Shell;->newInstance([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell;

    move-result-object v4
    :try_end_0
    .catch Lcom/topjohnwu/superuser/NoShellException; {:try_start_0 .. :try_end_0} :catch_1

    .line 225
    :try_start_1
    invoke-virtual {v4}, Lcom/topjohnwu/superuser/Shell;->getStatus()I

    move-result v5
    :try_end_1
    .catch Lcom/topjohnwu/superuser/NoShellException; {:try_start_1 .. :try_end_1} :catch_0

    if-eq v5, v1, :cond_1

    goto :goto_0

    :catch_0
    nop

    goto :goto_1

    :catch_1
    :cond_0
    :goto_0
    move-object v4, v3

    :cond_1
    :goto_1
    if-nez v4, :cond_3

    .line 231
    invoke-static {v0}, Lcom/topjohnwu/superuser/internal/InternalUtils;->hasFlag(I)Z

    move-result v1

    if-nez v1, :cond_3

    .line 233
    :try_start_2
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/topjohnwu/superuser/Shell;->newInstance([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell;

    move-result-object v4

    .line 234
    invoke-virtual {v4}, Lcom/topjohnwu/superuser/Shell;->getStatus()I

    move-result v1
    :try_end_2
    .catch Lcom/topjohnwu/superuser/NoShellException; {:try_start_2 .. :try_end_2} :catch_2

    if-eq v1, v0, :cond_2

    goto :goto_2

    :cond_2
    move-object v3, v4

    :goto_2
    move-object v4, v3

    goto :goto_3

    :catch_2
    nop

    :cond_3
    :goto_3
    if-nez v4, :cond_4

    const-string v0, "sh"

    .line 241
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->newInstance([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell;

    move-result-object v4

    :cond_4
    return-object v4
.end method

.method public static varargs newInstance([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell;
    .locals 5

    .line 257
    :try_start_0
    sget-wide v0, Lcom/topjohnwu/superuser/Shell;->timeout:J

    invoke-static {v0, v1, p0}, Lcom/topjohnwu/superuser/internal/Factory;->createShell(J[Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell;

    move-result-object p0

    const/16 v0, 0x10

    .line 258
    invoke-static {v0}, Lcom/topjohnwu/superuser/internal/InternalUtils;->hasFlag(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 259
    invoke-virtual {p0}, Lcom/topjohnwu/superuser/Shell;->newJob()Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object v0

    const-string v1, "export PATH=/sbin/.magisk/busybox:$PATH"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/topjohnwu/superuser/Shell$Job;->add([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object v0

    invoke-virtual {v0}, Lcom/topjohnwu/superuser/Shell$Job;->exec()Lcom/topjohnwu/superuser/Shell$Result;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 261
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/topjohnwu/superuser/internal/InternalUtils;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 262
    invoke-static {p0}, Lcom/topjohnwu/superuser/Shell;->setCachedShell(Lcom/topjohnwu/superuser/Shell;)V

    .line 263
    sget-object v1, Lcom/topjohnwu/superuser/Shell;->initClasses:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    .line 264
    invoke-virtual {v2, v4}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    const/4 v4, 0x1

    .line 265
    invoke-virtual {v2, v4}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    new-array v3, v3, [Ljava/lang/Object;

    .line 266
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/topjohnwu/superuser/Shell$Initializer;

    .line 267
    invoke-virtual {v2, v0, p0}, Lcom/topjohnwu/superuser/Shell$Initializer;->onInit(Landroid/content/Context;Lcom/topjohnwu/superuser/Shell;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 268
    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->setCachedShell(Lcom/topjohnwu/superuser/Shell;)V

    .line 269
    new-instance v0, Lcom/topjohnwu/superuser/NoShellException;

    const-string v1, "Unable to init shell"

    invoke-direct {v0, v1}, Lcom/topjohnwu/superuser/NoShellException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_0
    move-exception v0

    .line 273
    :try_start_2
    instance-of v1, v0, Ljava/lang/RuntimeException;

    if-nez v1, :cond_3

    .line 275
    invoke-static {v0}, Lcom/topjohnwu/superuser/internal/InternalUtils;->stackTrace(Ljava/lang/Throwable;)V

    :cond_2
    return-object p0

    .line 274
    :cond_3
    check-cast v0, Ljava/lang/RuntimeException;

    throw v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception p0

    .line 279
    invoke-static {p0}, Lcom/topjohnwu/superuser/internal/InternalUtils;->stackTrace(Ljava/lang/Throwable;)V

    .line 280
    new-instance v0, Lcom/topjohnwu/superuser/NoShellException;

    const-string v1, "Unable to create a shell!"

    invoke-direct {v0, v1, p0}, Lcom/topjohnwu/superuser/NoShellException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static rootAccess()Z
    .locals 1

    .line 290
    :try_start_0
    invoke-static {}, Lcom/topjohnwu/superuser/Shell;->getShell()Lcom/topjohnwu/superuser/Shell;

    move-result-object v0

    invoke-virtual {v0}, Lcom/topjohnwu/superuser/Shell;->isRoot()Z

    move-result v0
    :try_end_0
    .catch Lcom/topjohnwu/superuser/NoShellException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method private static setCachedShell(Lcom/topjohnwu/superuser/Shell;)V
    .locals 1

    .line 191
    sget-boolean v0, Lcom/topjohnwu/superuser/Shell;->isInitGlobal:Z

    if-eqz v0, :cond_0

    .line 193
    sput-object p0, Lcom/topjohnwu/superuser/Shell;->globalShell:Lcom/topjohnwu/superuser/Shell;

    :cond_0
    return-void
.end method

.method public static sh(Ljava/io/InputStream;)Lcom/topjohnwu/superuser/Shell$Job;
    .locals 1

    const/4 v0, 0x0

    .line 352
    invoke-static {v0, p0}, Lcom/topjohnwu/superuser/internal/Factory;->createJob(ZLjava/io/InputStream;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p0

    return-object p0
.end method

.method public static varargs sh([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;
    .locals 1

    const/4 v0, 0x0

    .line 333
    invoke-static {v0, p0}, Lcom/topjohnwu/superuser/internal/Factory;->createJob(Z[Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p0

    return-object p0
.end method

.method public static su(Ljava/io/InputStream;)Lcom/topjohnwu/superuser/Shell$Job;
    .locals 1

    const/4 v0, 0x1

    .line 341
    invoke-static {v0, p0}, Lcom/topjohnwu/superuser/internal/Factory;->createJob(ZLjava/io/InputStream;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p0

    return-object p0
.end method

.method public static varargs su([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;
    .locals 1

    const/4 v0, 0x1

    .line 306
    invoke-static {v0, p0}, Lcom/topjohnwu/superuser/internal/Factory;->createJob(Z[Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract execTask(Lcom/topjohnwu/superuser/Shell$Task;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getStatus()I
.end method

.method public abstract isAlive()Z
.end method

.method public isRoot()Z
    .locals 2

    .line 406
    invoke-virtual {p0}, Lcom/topjohnwu/superuser/Shell;->getStatus()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public abstract newJob()Lcom/topjohnwu/superuser/Shell$Job;
.end method

.method public waitAndClose()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :catch_0
    :cond_0
    const-wide v0, 0x7fffffffffffffffL

    .line 435
    :try_start_0
    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0, v1, v2}, Lcom/topjohnwu/superuser/Shell;->waitAndClose(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    return-void
.end method

.method public abstract waitAndClose(JLjava/util/concurrent/TimeUnit;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation
.end method
