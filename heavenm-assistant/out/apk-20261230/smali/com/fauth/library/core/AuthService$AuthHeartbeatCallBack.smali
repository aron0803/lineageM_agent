.class public interface abstract Lcom/fauth/library/core/AuthService$AuthHeartbeatCallBack;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fauth/library/core/AuthService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AuthHeartbeatCallBack"
.end annotation


# virtual methods
.method public abstract onExpire(Ljava/lang/String;Lcom/fauth/library/entity/AuthResult;I)V
.end method

.method public abstract onPoll(J)V
.end method
