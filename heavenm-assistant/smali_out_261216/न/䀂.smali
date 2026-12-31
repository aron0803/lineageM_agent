.class public final synthetic Lन/䀂;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# instance fields
.field public final synthetic ܟ:Z

.field public final synthetic ᝠ:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Z)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lन/䀂;->ᝠ:Ljava/lang/String;

    iput-boolean p2, p0, Lन/䀂;->ܟ:Z

    return-void
.end method


# virtual methods
.method public final newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4

    .line 1
    iget-object v0, p0, Lन/䀂;->ᝠ:Ljava/lang/String;

    iget-boolean v1, p0, Lन/䀂;->ܟ:Z

    invoke-static {v0, v1, p1}, Lन/䊑;->ᝠ(Ljava/lang/String;ZLjava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p1

    return-object p1
.end method
