.class public final synthetic Lcom/topjohnwu/superuser/internal/-$$Lambda$InputHandler$271JOrCGjlSqXlaqYu3yIcoI6Gk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/topjohnwu/superuser/internal/InputHandler;


# instance fields
.field public final synthetic f$0:Ljava/io/InputStream;


# direct methods
.method public synthetic constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$InputHandler$271JOrCGjlSqXlaqYu3yIcoI6Gk;->f$0:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public final handleInput(Ljava/io/OutputStream;)V
    .locals 1

    iget-object v0, p0, Lcom/topjohnwu/superuser/internal/-$$Lambda$InputHandler$271JOrCGjlSqXlaqYu3yIcoI6Gk;->f$0:Ljava/io/InputStream;

    invoke-static {v0, p1}, Lcom/topjohnwu/superuser/internal/InputHandler$-CC;->lambda$newInstance$1(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    return-void
.end method
