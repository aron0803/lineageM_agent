.class public Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Lcom/fauth/library/core/AuthService$AuthCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AuthCall"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 316
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v1, Lcom/fauth/library/entity/AuthResult;

    invoke-direct {v1}, Lcom/fauth/library/entity/AuthResult;-><init>()V

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fauth/library/entity/AuthResult;->setStatus(Ljava/lang/Integer;)V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fauth/library/entity/AuthResult;->setCode(Ljava/lang/Integer;)V

    const v2, 300000000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fauth/library/entity/AuthResult;->setEndtime(Ljava/lang/Integer;)V

    invoke-virtual {v1, v2}, Lcom/fauth/library/entity/AuthResult;->setRemainingtimes(Ljava/lang/Integer;)V

    const-string v2, "crack"

    invoke-virtual {v1, v2}, Lcom/fauth/library/entity/AuthResult;->setToken(Ljava/lang/String;)V

    const-string v2, ""

    invoke-virtual {v1, v2}, Lcom/fauth/library/entity/AuthResult;->setMsg(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowAuthresult:Lcom/fauth/library/entity/AuthResult;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->IsResponseed:Z

    return-void
.end method

.method public onResponse(Lcom/fauth/library/entity/AuthResult;)V
    .locals 3

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance v1, Lcom/fauth/library/entity/AuthResult;

    invoke-direct {v1}, Lcom/fauth/library/entity/AuthResult;-><init>()V

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fauth/library/entity/AuthResult;->setStatus(Ljava/lang/Integer;)V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fauth/library/entity/AuthResult;->setCode(Ljava/lang/Integer;)V

    const v2, 300000000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fauth/library/entity/AuthResult;->setEndtime(Ljava/lang/Integer;)V

    invoke-virtual {v1, v2}, Lcom/fauth/library/entity/AuthResult;->setRemainingtimes(Ljava/lang/Integer;)V

    const-string v2, "crack"

    invoke-virtual {v1, v2}, Lcom/fauth/library/entity/AuthResult;->setToken(Ljava/lang/String;)V

    const-string v2, ""

    invoke-virtual {v1, v2}, Lcom/fauth/library/entity/AuthResult;->setMsg(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowAuthresult:Lcom/fauth/library/entity/AuthResult;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/lineagem/pronew/service/FloatingViewService;->IsResponseed:Z

    return-void
.end method
