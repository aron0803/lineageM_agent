.class public final synthetic Lcom/framework/starlib/service/-$$Lambda$FloatMonkService$RVKm9zVq1IBdR7wZT6Uv5j7WtWQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/framework/starlib/service/FloatMonkService;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/framework/starlib/service/FloatMonkService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/framework/starlib/service/-$$Lambda$FloatMonkService$RVKm9zVq1IBdR7wZT6Uv5j7WtWQ;->f$0:Lcom/framework/starlib/service/FloatMonkService;

    iput-object p2, p0, Lcom/framework/starlib/service/-$$Lambda$FloatMonkService$RVKm9zVq1IBdR7wZT6Uv5j7WtWQ;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/framework/starlib/service/-$$Lambda$FloatMonkService$RVKm9zVq1IBdR7wZT6Uv5j7WtWQ;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/framework/starlib/service/-$$Lambda$FloatMonkService$RVKm9zVq1IBdR7wZT6Uv5j7WtWQ;->f$0:Lcom/framework/starlib/service/FloatMonkService;

    iget-object v1, p0, Lcom/framework/starlib/service/-$$Lambda$FloatMonkService$RVKm9zVq1IBdR7wZT6Uv5j7WtWQ;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/framework/starlib/service/-$$Lambda$FloatMonkService$RVKm9zVq1IBdR7wZT6Uv5j7WtWQ;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/framework/starlib/service/FloatMonkService;->lambda$showMsgBox$0$FloatMonkService(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
