.class public final synthetic Lcom/topjohnwu/superuser/-$$Lambda$Shell$p_7swoGsNatxLyOe51rhjEJhNwA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/topjohnwu/superuser/Shell$GetShellCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/topjohnwu/superuser/Shell$GetShellCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/topjohnwu/superuser/-$$Lambda$Shell$p_7swoGsNatxLyOe51rhjEJhNwA;->f$0:Lcom/topjohnwu/superuser/Shell$GetShellCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/topjohnwu/superuser/-$$Lambda$Shell$p_7swoGsNatxLyOe51rhjEJhNwA;->f$0:Lcom/topjohnwu/superuser/Shell$GetShellCallback;

    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell;->lambda$getShell$2(Lcom/topjohnwu/superuser/Shell$GetShellCallback;)V

    return-void
.end method
