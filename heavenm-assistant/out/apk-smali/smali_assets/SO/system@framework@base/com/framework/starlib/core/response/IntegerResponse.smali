.class public Lcom/framework/starlib/core/response/IntegerResponse;
.super Lcom/framework/starlib/core/response/BaseResponse;
.source "IntegerResponse.java"


# instance fields
.field private result:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 7
    invoke-direct {p0, p1}, Lcom/framework/starlib/core/response/BaseResponse;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 4
    iput p1, p0, Lcom/framework/starlib/core/response/IntegerResponse;->result:I

    .line 8
    iput p2, p0, Lcom/framework/starlib/core/response/IntegerResponse;->result:I

    return-void
.end method


# virtual methods
.method public getResult()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/framework/starlib/core/response/IntegerResponse;->result:I

    return v0
.end method

.method public setResult(I)V
    .locals 0

    .line 16
    iput p1, p0, Lcom/framework/starlib/core/response/IntegerResponse;->result:I

    return-void
.end method
