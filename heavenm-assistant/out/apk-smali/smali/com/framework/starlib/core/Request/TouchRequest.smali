.class public Lcom/framework/starlib/core/Request/TouchRequest;
.super Lcom/framework/starlib/core/Request/BaseRequest;
.source "TouchRequest.java"


# instance fields
.field private pointerId:I

.field private time:I

.field private x:I

.field private y:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lcom/framework/starlib/core/Request/BaseRequest;-><init>(I)V

    .line 12
    iput p2, p0, Lcom/framework/starlib/core/Request/TouchRequest;->pointerId:I

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lcom/framework/starlib/core/Request/BaseRequest;-><init>(I)V

    .line 17
    iput p2, p0, Lcom/framework/starlib/core/Request/TouchRequest;->x:I

    .line 18
    iput p3, p0, Lcom/framework/starlib/core/Request/TouchRequest;->y:I

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/framework/starlib/core/Request/BaseRequest;-><init>(I)V

    .line 23
    iput p2, p0, Lcom/framework/starlib/core/Request/TouchRequest;->x:I

    .line 24
    iput p3, p0, Lcom/framework/starlib/core/Request/TouchRequest;->y:I

    .line 25
    iput p4, p0, Lcom/framework/starlib/core/Request/TouchRequest;->pointerId:I

    return-void
.end method

.method public constructor <init>(IIIII)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/framework/starlib/core/Request/BaseRequest;-><init>(I)V

    .line 30
    iput p2, p0, Lcom/framework/starlib/core/Request/TouchRequest;->x:I

    .line 31
    iput p3, p0, Lcom/framework/starlib/core/Request/TouchRequest;->y:I

    .line 32
    iput p4, p0, Lcom/framework/starlib/core/Request/TouchRequest;->pointerId:I

    .line 33
    iput p5, p0, Lcom/framework/starlib/core/Request/TouchRequest;->time:I

    return-void
.end method


# virtual methods
.method public getPointerId()I
    .locals 1

    .line 53
    iget v0, p0, Lcom/framework/starlib/core/Request/TouchRequest;->pointerId:I

    return v0
.end method

.method public getTime()I
    .locals 1

    .line 61
    iget v0, p0, Lcom/framework/starlib/core/Request/TouchRequest;->time:I

    return v0
.end method

.method public getX()I
    .locals 1

    .line 37
    iget v0, p0, Lcom/framework/starlib/core/Request/TouchRequest;->x:I

    return v0
.end method

.method public getY()I
    .locals 1

    .line 45
    iget v0, p0, Lcom/framework/starlib/core/Request/TouchRequest;->y:I

    return v0
.end method

.method public setPointerId(I)V
    .locals 0

    .line 57
    iput p1, p0, Lcom/framework/starlib/core/Request/TouchRequest;->pointerId:I

    return-void
.end method

.method public setTime(I)V
    .locals 0

    .line 65
    iput p1, p0, Lcom/framework/starlib/core/Request/TouchRequest;->time:I

    return-void
.end method

.method public setX(I)V
    .locals 0

    .line 41
    iput p1, p0, Lcom/framework/starlib/core/Request/TouchRequest;->x:I

    return-void
.end method

.method public setY(I)V
    .locals 0

    .line 49
    iput p1, p0, Lcom/framework/starlib/core/Request/TouchRequest;->y:I

    return-void
.end method
