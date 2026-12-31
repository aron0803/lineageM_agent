.class public final synthetic Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$WoGKucs4Spm-b1cUAe6GnLc36TY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/topjohnwu/superuser/Shell$ResultCallback;

.field public final synthetic f$1:Lcom/topjohnwu/superuser/Shell$Result;


# direct methods
.method public synthetic constructor <init>(Lcom/topjohnwu/superuser/Shell$ResultCallback;Lcom/topjohnwu/superuser/Shell$Result;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$WoGKucs4Spm-b1cUAe6GnLc36TY;->f$0:Lcom/topjohnwu/superuser/Shell$ResultCallback;

    iput-object p2, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$WoGKucs4Spm-b1cUAe6GnLc36TY;->f$1:Lcom/topjohnwu/superuser/Shell$Result;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$WoGKucs4Spm-b1cUAe6GnLc36TY;->f$0:Lcom/topjohnwu/superuser/Shell$ResultCallback;

    iget-object v1, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$WoGKucs4Spm-b1cUAe6GnLc36TY;->f$1:Lcom/topjohnwu/superuser/Shell$Result;

    invoke-static {v0, v1}, Lcom/topjohnwu/superuser/internal/JobImpl;->lambda$null$0(Lcom/topjohnwu/superuser/Shell$ResultCallback;Lcom/topjohnwu/superuser/Shell$Result;)V

    return-void
.end method
