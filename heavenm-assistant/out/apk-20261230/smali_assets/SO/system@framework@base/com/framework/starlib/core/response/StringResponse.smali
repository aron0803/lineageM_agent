.class public Lcom/framework/starlib/core/response/StringResponse;
.super Lcom/framework/starlib/core/response/BaseResponse;
.source "StringResponse.java"


# instance fields
.field private result:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0, p1}, Lcom/framework/starlib/core/response/BaseResponse;-><init>(Ljava/lang/String;)V

    .line 8
    iput-object p2, p0, Lcom/framework/starlib/core/response/StringResponse;->result:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getResult()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/framework/starlib/core/response/StringResponse;->result:Ljava/lang/String;

    return-object v0
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/framework/starlib/core/response/StringResponse;->result:Ljava/lang/String;

    return-void
.end method
