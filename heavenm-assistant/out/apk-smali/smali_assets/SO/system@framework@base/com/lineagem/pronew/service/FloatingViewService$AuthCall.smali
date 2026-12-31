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
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 328
    instance-of v1, p1, Lcom/fauth/library/entity/AuthResult;

    if-eqz v1, :cond_0

    .line 329
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    check-cast p1, Lcom/fauth/library/entity/AuthResult;

    iput-object p1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowAuthresult:Lcom/fauth/library/entity/AuthResult;

    goto :goto_0

    .line 332
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NowAuthresult:Lcom/fauth/library/entity/AuthResult;

    goto :goto_0

    .line 336
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NowAuthresult:Lcom/fauth/library/entity/AuthResult;

    .line 339
    :goto_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->IsResponseed:Z

    return-void
.end method

.method public onResponse(Lcom/fauth/library/entity/AuthResult;)V
    .locals 1

    .line 319
    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object p1, v0, Lcom/lineagem/pronew/service/FloatingViewService;->NowAuthresult:Lcom/fauth/library/entity/AuthResult;

    .line 321
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->IsResponseed:Z

    return-void
.end method
