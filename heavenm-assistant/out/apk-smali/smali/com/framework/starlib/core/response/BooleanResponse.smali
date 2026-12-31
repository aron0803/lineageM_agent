.class public Lcom/framework/starlib/core/response/BooleanResponse;
.super Lcom/framework/starlib/core/response/BaseResponse;
.source "BooleanResponse.java"


# instance fields
.field private result:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 7
    invoke-direct {p0, p1}, Lcom/framework/starlib/core/response/BaseResponse;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 4
    iput-boolean p1, p0, Lcom/framework/starlib/core/response/BooleanResponse;->result:Z

    .line 8
    iput-boolean p2, p0, Lcom/framework/starlib/core/response/BooleanResponse;->result:Z

    return-void
.end method


# virtual methods
.method public getResult()Z
    .locals 1

    .line 12
    iget-boolean v0, p0, Lcom/framework/starlib/core/response/BooleanResponse;->result:Z

    return v0
.end method

.method public setResult(Z)V
    .locals 0

    .line 16
    iput-boolean p1, p0, Lcom/framework/starlib/core/response/BooleanResponse;->result:Z

    return-void
.end method
