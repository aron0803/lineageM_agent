.class public final synthetic Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$5QvGaKwGlRyR3zJ6K0GbkeyqGhk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/topjohnwu/superuser/internal/JobImpl;

.field public final synthetic f$1:Lcom/topjohnwu/superuser/Shell$ResultCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/topjohnwu/superuser/internal/JobImpl;Lcom/topjohnwu/superuser/Shell$ResultCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$5QvGaKwGlRyR3zJ6K0GbkeyqGhk;->f$0:Lcom/topjohnwu/superuser/internal/JobImpl;

    iput-object p2, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$5QvGaKwGlRyR3zJ6K0GbkeyqGhk;->f$1:Lcom/topjohnwu/superuser/Shell$ResultCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$5QvGaKwGlRyR3zJ6K0GbkeyqGhk;->f$0:Lcom/topjohnwu/superuser/internal/JobImpl;

    iget-object v1, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$JobImpl$5QvGaKwGlRyR3zJ6K0GbkeyqGhk;->f$1:Lcom/topjohnwu/superuser/Shell$ResultCallback;

    invoke-virtual {v0, v1}, Lcom/topjohnwu/superuser/internal/JobImpl;->lambda$submit$1$JobImpl(Lcom/topjohnwu/superuser/Shell$ResultCallback;)V

    return-void
.end method
