.class public Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Lcom/fauth/library/core/AuthService$AuthHeartbeatCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AuthHeartBeatCall"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 345
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onExpire(Ljava/lang/String;Lcom/fauth/library/entity/AuthResult;I)V
    .locals 3

    const-string v0, "IyMSEBEdJg0="

    if-eqz p2, :cond_3

    .line 350
    instance-of v1, p2, Lcom/fauth/library/entity/AuthResult;

    if-eqz v1, :cond_2

    .line 351
    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object p2, v1, Lcom/lineagem/pronew/service/FloatingViewService;->NowAuthresult:Lcom/fauth/library/entity/AuthResult;

    .line 353
    :try_start_0
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "F2YK"

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v2, v2, Lcom/lineagem/pronew/service/FloatingViewService;->NowAuthresult:Lcom/fauth/library/entity/AuthResult;

    invoke-virtual {v2}, Lcom/fauth/library/entity/AuthResult;->getMsg()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget p2, p2, Lcom/lineagem/pronew/service/FloatingViewService;->HeartBeatTime:I

    if-le p3, p2, :cond_0

    .line 356
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const v1, 0x7f0d006c

    invoke-virtual {p3, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "YQ=="

    invoke-static {p3}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p3, p3, Lcom/lineagem/pronew/service/FloatingViewService;->NowAuthresult:Lcom/fauth/library/entity/AuthResult;

    invoke-virtual {p3}, Lcom/fauth/library/entity/AuthResult;->getMsg()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/lineagem/pronew/service/FloatingViewService;->LastExamErrorMsg:Ljava/lang/String;

    goto :goto_0

    .line 358
    :cond_0
    invoke-static {p1}, Lorg/apache/commons/lang3/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 359
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const p3, 0x7f0d008c

    invoke-virtual {p2, p3}, Lcom/lineagem/pronew/service/FloatingViewService;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/lineagem/pronew/service/FloatingViewService;->LastExamErrorMsg:Ljava/lang/String;

    goto :goto_0

    .line 361
    :cond_1
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const p3, 0x7f0d004f

    invoke-virtual {p2, p3}, Lcom/lineagem/pronew/service/FloatingViewService;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/lineagem/pronew/service/FloatingViewService;->LastExamErrorMsg:Ljava/lang/String;

    .line 364
    :goto_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->authService:Lcom/fauth/library/core/AuthService;

    invoke-virtual {p1}, Lcom/fauth/library/core/AuthService;->stopHearbeat()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 367
    :catch_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string p2, "BCg2GhU2MQkRBxQPB0krFUBfQA=="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/lineagem/pronew/service/FloatingViewService;->LastExamErrorMsg:Ljava/lang/String;

    .line 368
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "F2YKKRQAPCAAJQcXKQwPE3FRXl1sCCUaDgY="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->authService:Lcom/fauth/library/core/AuthService;

    invoke-virtual {p1}, Lcom/fauth/library/core/AuthService;->stopHearbeat()V

    goto :goto_1

    .line 372
    :cond_2
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string p2, "PigkHQ0AdB0LLxsMHAc="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/lineagem/pronew/service/FloatingViewService;->LastExamErrorMsg:Ljava/lang/String;

    .line 373
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "F2YKGgQHIQQRZAANAAcBEFw="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 377
    :cond_3
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 p2, 0x0

    iput-object p2, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NowAuthresult:Lcom/fauth/library/entity/AuthResult;

    .line 378
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$AuthHeartBeatCall;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string p2, "DTgjABMRJx0JMFVeSwcbC14="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/lineagem/pronew/service/FloatingViewService;->LastExamErrorMsg:Ljava/lang/String;

    .line 379
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "F2YKJg4DFR0RLAcGGBwCExINEl85ITs="

    invoke-static {p2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public onPoll(J)V
    .locals 0

    return-void
.end method
