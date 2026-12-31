.class public Lcom/framework/starlib/core/Request/BaseRequest;
.super Ljava/lang/Object;
.source "BaseRequest.java"


# instance fields
.field private type:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput p1, p0, Lcom/framework/starlib/core/Request/BaseRequest;->type:I

    return-void
.end method


# virtual methods
.method public getType()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/framework/starlib/core/Request/BaseRequest;->type:I

    return v0
.end method

.method public setType(I)V
    .locals 0

    .line 16
    iput p1, p0, Lcom/framework/starlib/core/Request/BaseRequest;->type:I

    return-void
.end method
