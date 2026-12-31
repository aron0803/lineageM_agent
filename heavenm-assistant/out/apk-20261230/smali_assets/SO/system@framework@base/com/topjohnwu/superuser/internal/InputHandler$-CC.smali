.class public final synthetic Lcom/topjohnwu/superuser/internal/InputHandler$-CC;
.super Ljava/lang/Object;
.source "InputHandler.java"


# direct methods
.method public static synthetic lambda$newInstance$0([Ljava/lang/String;Ljava/io/OutputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p0, v1

    const-string v3, "UTF-8"

    .line 34
    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/OutputStream;->write([B)V

    const/16 v3, 0xa

    .line 35
    invoke-virtual {p1, v3}, Ljava/io/OutputStream;->write(I)V

    const-string v3, "SHELL_IN"

    .line 36
    invoke-static {v3, v2}, Lcom/topjohnwu/superuser/internal/InternalUtils;->log(Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static synthetic lambda$newInstance$1(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "SHELL_IN"

    const-string v1, "<InputStream>"

    .line 43
    invoke-static {v0, v1}, Lcom/topjohnwu/superuser/internal/InternalUtils;->log(Ljava/lang/String;Ljava/lang/Object;)V

    .line 44
    invoke-static {p0, p1}, Lcom/topjohnwu/superuser/ShellUtils;->noFlushPump(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    .line 45
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    const/16 p0, 0xa

    .line 47
    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method public static newInstance(Ljava/io/InputStream;)Lcom/topjohnwu/superuser/internal/InputHandler;
    .locals 1

    .line 42
    new-instance v0, Lcom/topjohnwu/superuser/internal/-$$Lambda$InputHandler$271JOrCGjlSqXlaqYu3yIcoI6Gk;

    invoke-direct {v0, p0}, Lcom/topjohnwu/superuser/internal/-$$Lambda$InputHandler$271JOrCGjlSqXlaqYu3yIcoI6Gk;-><init>(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public static varargs newInstance([Ljava/lang/String;)Lcom/topjohnwu/superuser/internal/InputHandler;
    .locals 1

    .line 32
    new-instance v0, Lcom/topjohnwu/superuser/internal/-$$Lambda$InputHandler$J5i-hwtg-u9oOj6mnqrRuMAEmGs;

    invoke-direct {v0, p0}, Lcom/topjohnwu/superuser/internal/-$$Lambda$InputHandler$J5i-hwtg-u9oOj6mnqrRuMAEmGs;-><init>([Ljava/lang/String;)V

    return-object v0
.end method
