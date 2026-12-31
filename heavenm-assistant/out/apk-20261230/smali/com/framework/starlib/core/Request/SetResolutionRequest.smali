.class public Lcom/framework/starlib/core/Request/SetResolutionRequest;
.super Lcom/framework/starlib/core/Request/BaseRequest;
.source "SetResolutionRequest.java"


# instance fields
.field private x:I

.field private y:I


# direct methods
.method public constructor <init>(III)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Lcom/framework/starlib/core/Request/BaseRequest;-><init>(I)V

    .line 10
    iput p2, p0, Lcom/framework/starlib/core/Request/SetResolutionRequest;->x:I

    .line 11
    iput p3, p0, Lcom/framework/starlib/core/Request/SetResolutionRequest;->y:I

    return-void
.end method


# virtual methods
.method public getX()I
    .locals 1

    .line 15
    iget v0, p0, Lcom/framework/starlib/core/Request/SetResolutionRequest;->x:I

    return v0
.end method

.method public getY()I
    .locals 1

    .line 23
    iget v0, p0, Lcom/framework/starlib/core/Request/SetResolutionRequest;->y:I

    return v0
.end method

.method public setX(I)V
    .locals 0

    .line 19
    iput p1, p0, Lcom/framework/starlib/core/Request/SetResolutionRequest;->x:I

    return-void
.end method

.method public setY(I)V
    .locals 0

    .line 27
    iput p1, p0, Lcom/framework/starlib/core/Request/SetResolutionRequest;->y:I

    return-void
.end method
