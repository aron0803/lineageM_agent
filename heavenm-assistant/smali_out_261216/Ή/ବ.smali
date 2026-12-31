.class public final synthetic LΉ/ବ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# instance fields
.field public final synthetic ᝠ:Lcom/lineagem/botv3/service/FloatingViewService;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/ବ;->ᝠ:Lcom/lineagem/botv3/service/FloatingViewService;

    return-void
.end method


# virtual methods
.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 4

    .line 1
    iget-object v0, p0, LΉ/ବ;->ᝠ:Lcom/lineagem/botv3/service/FloatingViewService;

    invoke-static {v0, p1, p2}, Lcom/lineagem/botv3/service/FloatingViewService;->㔞(Lcom/lineagem/botv3/service/FloatingViewService;Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method
