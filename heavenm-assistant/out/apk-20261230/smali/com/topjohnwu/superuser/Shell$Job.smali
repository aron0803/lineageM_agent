.class public abstract Lcom/topjohnwu/superuser/Shell$Job;
.super Ljava/lang/Object;
.source "Shell.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/topjohnwu/superuser/Shell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Job"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 597
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract add(Ljava/io/InputStream;)Lcom/topjohnwu/superuser/Shell$Job;
.end method

.method public varargs abstract add([Ljava/lang/String;)Lcom/topjohnwu/superuser/Shell$Job;
.end method

.method public abstract exec()Lcom/topjohnwu/superuser/Shell$Result;
.end method

.method public abstract submit()V
.end method

.method public abstract submit(Lcom/topjohnwu/superuser/Shell$ResultCallback;)V
.end method

.method public abstract to(Ljava/util/List;)Lcom/topjohnwu/superuser/Shell$Job;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/topjohnwu/superuser/Shell$Job;"
        }
    .end annotation
.end method

.method public abstract to(Ljava/util/List;Ljava/util/List;)Lcom/topjohnwu/superuser/Shell$Job;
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
.end method
