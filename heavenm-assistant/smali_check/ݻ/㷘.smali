.class public final synthetic Lݻ/㷘;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# instance fields
.field public final synthetic ᡋ:Z

.field public final synthetic Ⲩ:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Z)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lݻ/㷘;->Ⲩ:Ljava/lang/String;

    iput-boolean p2, p0, Lݻ/㷘;->ᡋ:Z

    return-void
.end method


# virtual methods
.method public final newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4

    .line 1
    iget-object v0, p0, Lݻ/㷘;->Ⲩ:Ljava/lang/String;

    iget-boolean v1, p0, Lݻ/㷘;->ᡋ:Z

    invoke-static {v0, v1, p1}, Lݻ/䊌;->Ⲩ(Ljava/lang/String;ZLjava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p1

    return-object p1
.end method
