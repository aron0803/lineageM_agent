.class Lcom/topjohnwu/superuser/internal/JobImpl;
.super Lcom/topjohnwu/superuser/Shell$Job;
.source "JobImpl.java"


# instance fields
.field private err:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private handlers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/topjohnwu/superuser/internal/InputHandler;",
            ">;"
        }
    .end annotation
.end field

.field private out:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private redirect:Z

.field protected shell:Lcom/topjohnwu/superuser/internal/ShellImpl;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Lcom/topjohnwu/superuser/Shell$Job;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->redirect:Z

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->handlers:Ljava/util/List;

    return-void
.end method

.method constructor <init>(Lcom/topjohnwu/superuser/internal/ShellImpl;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/topjohnwu/superuser/internal/JobImpl;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->shell:Lcom/topjohnwu/superuser/internal/ShellImpl;

    return-void
.end method

.method private exec0()Lcom/topjohnwu/superuser/Shell$Result;
    .locals 3

    .line 45
    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->out:Ljava/util/List;

    instance-of v0, v0, Lcom/topjohnwu/superuser/internal/NOPList;

    if-eqz v0, :cond_0

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->out:Ljava/util/List;

    .line 47
    :cond_0
    new-instance v0, Lcom/topjohnwu/superuser/internal/ResultImpl;

    invoke-direct {v0}, Lcom/topjohnwu/superuser/internal/ResultImpl;-><init>()V

    .line 48
    iget-object v1, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->out:Ljava/util/List;

    iput-object v1, v0, Lcom/topjohnwu/superuser/internal/ResultImpl;->out:Ljava/util/List;

    .line 49
    iget-boolean v1, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->redirect:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->out:Ljava/util/List;

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->err:Ljava/util/List;

    :goto_0
    iput-object v1, v0, Lcom/topjohnwu/superuser/internal/ResultImpl;->err:Ljava/util/List;

    .line 50
    iget-object v1, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->shell:Lcom/topjohnwu/superuser/internal/ShellImpl;

    iget-object v2, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->handlers:Ljava/util/List;

    invoke-virtual {v1, v2, v0}, Lcom/topjohnwu/superuser/internal/ShellImpl;->newTask(Ljava/util/List;Lcom/topjohnwu/superuser/internal/ResultImpl;)Lcom/topjohnwu/superuser/Shell$Task;

    move-result-object v1

    .line 52
    :try_start_0
    iget-object v2, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->shell:Lcom/topjohnwu/superuser/internal/ShellImpl;

    invoke-virtual {v2, v1}, Lcom/topjohnwu/superuser/internal/ShellImpl;->execTask(Lcom/topjohnwu/superuser/Shell$Task;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    iget-boolean v1, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->redirect:Z

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    .line 62
    iput-object v1, v0, Lcom/topjohnwu/superuser/internal/ResultImpl;->err:Ljava/util/List;

    :cond_2
    return-object v0

    :catch_0
    move-exception v0

    .line 54
    instance-of v1, v0, Lcom/topjohnwu/superuser/internal/ShellTerminatedException;

    if-eqz v1, :cond_3

    .line 55
    sget-object v0, Lcom/topjohnwu/superuser/internal/ResultImpl;->SHELL_ERR:Lcom/topjohnwu/superuser/Shell$Result;

    return-object v0

    .line 57
    :cond_3
    invoke-static {v0}, Lcom/topjohnwu/superuser/internal/InternalUtils;->stackTrace(Ljava/lang/Throwable;)V

    .line 58
    sget-object v0, Lcom/topjohnwu/superuser/internal/ResultImpl;->INSTANCE:Lcom/topjohnwu/superuser/Shell$Result;

    return-object v0
.end method

.method static synthetic lambda$null$0(Lcom/topjohnwu/superuser/Shell$ResultCallback;Lcom/topjohnwu/superuser/Shell$Result;)V
    .locals 0

    .line 84
    invoke-interface {p0, p1}, Lcom/topjohnwu/superuser/Shell$ResultCallback;->onResult(Lcom/topjohnwu/superuser/Shell$Result;)V

    return-void
.end method


# virtual methods
.method public add(Ljava/io/InputStream;)Lcom/topjohnwu/superuser/Shell$Job;
    .locals 1

    if-eqz p1, :cond_0

    .line 109
    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->handlers:Ljava/util/List;

    invoke-static {p1}, Lcom/topjohnwu/superuser/internal/InputHandler$-CC;->newInstance(Ljava/io/InputStream;)Lcom/topjohnwu/superuser/internal/InputHandler;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object p0
.end method

.method public varargs add([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;
    .locals 1

    if-eqz p1, :cond_0

    .line 116
    array-length v0, p1

    if-lez v0, :cond_0

    .line 117
    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->handlers:Ljava/util/List;

    invoke-static {p1}, Lcom/topjohnwu/superuser/internal/InputHandler$-CC;->newInstance([Ljava/lang/String;)Lcom/topjohnwu/superuser/internal/InputHandler;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object p0
.end method

.method public exec()Lcom/topjohnwu/superuser/Shell$Result;
    .locals 1

    .line 69
    invoke-direct {p0}, Lcom/topjohnwu/superuser/internal/JobImpl;->exec0()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object v0

    return-object v0
.end method

.method public synthetic lambda$submit$1$JobImpl(Lcom/topjohnwu/superuser/Shell$ResultCallback;)V
    .locals 2

    .line 82
    invoke-direct {p0}, Lcom/topjohnwu/superuser/internal/JobImpl;->exec0()Lcom/topjohnwu/superuser/Shell$Result;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 84
    new-instance v1, Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$WoGKucs4Spm-b1cUAe6GnLc36TY;

    invoke-direct {v1, p1, v0}, Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$WoGKucs4Spm-b1cUAe6GnLc36TY;-><init>(Lcom/topjohnwu/superuser/Shell$ResultCallback;Lcom/topjohnwu/superuser/Shell$Result;)V

    invoke-static {v1}, Lcom/topjohnwu/superuser/internal/UiThreadHandler;->run(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public submit()V
    .locals 1

    const/4 v0, 0x0

    .line 74
    invoke-virtual {p0, v0}, Lcom/topjohnwu/superuser/internal/JobImpl;->submit(Lcom/topjohnwu/superuser/Shell$ResultCallback;)V

    return-void
.end method

.method public submit(Lcom/topjohnwu/superuser/Shell$ResultCallback;)V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->out:Ljava/util/List;

    instance-of v0, v0, Lcom/topjohnwu/superuser/internal/NOPList;

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    const/4 v0, 0x0

    .line 80
    iput-object v0, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->out:Ljava/util/List;

    .line 81
    :cond_0
    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->shell:Lcom/topjohnwu/superuser/internal/ShellImpl;

    iget-object v0, v0, Lcom/topjohnwu/superuser/internal/ShellImpl;->SERIAL_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$5QvGaKwGlRyR3zJ6K0GbkeyqGhk;

    invoke-direct {v1, p0, p1}, Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$5QvGaKwGlRyR3zJ6K0GbkeyqGhk;-><init>(Lcom/topjohnwu/superuser/internal/JobImpl;Lcom/topjohnwu/superuser/Shell$ResultCallback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public to(Ljava/util/List;)Lcom/topjohnwu/superuser/Shell$Job;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/topjohnwu/superuser/Shell$Job;"
        }
    .end annotation

    .line 91
    iput-object p1, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->out:Ljava/util/List;

    const/16 p1, 0x8

    .line 92
    invoke-static {p1}, Lcom/topjohnwu/superuser/internal/InternalUtils;->hasFlag(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->redirect:Z

    return-object p0
.end method

.method public to(Ljava/util/List;Ljava/util/List;)Lcom/topjohnwu/superuser/Shell$Job;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/topjohnwu/superuser/Shell$Job;"
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->out:Ljava/util/List;

    .line 100
    iput-object p2, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->err:Ljava/util/List;

    const/4 p1, 0x0

    .line 101
    iput-boolean p1, p0, Lcom/topjohnwu/superuser/internal/JobImpl;->redirect:Z

    return-object p0
.end method
