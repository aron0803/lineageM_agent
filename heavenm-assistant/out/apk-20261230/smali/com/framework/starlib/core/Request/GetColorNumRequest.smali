.class public Lcom/framework/starlib/core/Request/GetColorNumRequest;
.super Lcom/framework/starlib/core/Request/BaseRequest;
.source "GetColorNumRequest.java"


# instance fields
.field private colorStr:Ljava/lang/String;

.field private similarity:F

.field private x1:I

.field private x2:I

.field private y1:I

.field private y2:I


# direct methods
.method public constructor <init>(IIIIILjava/lang/String;F)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lcom/framework/starlib/core/Request/BaseRequest;-><init>(I)V

    .line 14
    iput p2, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->x1:I

    .line 15
    iput p3, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->y1:I

    .line 16
    iput p4, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->x2:I

    .line 17
    iput p5, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->y2:I

    .line 18
    iput-object p6, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->colorStr:Ljava/lang/String;

    .line 19
    iput p7, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->similarity:F

    return-void
.end method


# virtual methods
.method public getColorStr()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->colorStr:Ljava/lang/String;

    return-object v0
.end method

.method public getSimilarity()F
    .locals 1

    .line 63
    iget v0, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->similarity:F

    return v0
.end method

.method public getX1()I
    .locals 1

    .line 23
    iget v0, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->x1:I

    return v0
.end method

.method public getX2()I
    .locals 1

    .line 39
    iget v0, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->x2:I

    return v0
.end method

.method public getY1()I
    .locals 1

    .line 31
    iget v0, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->y1:I

    return v0
.end method

.method public getY2()I
    .locals 1

    .line 47
    iget v0, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->y2:I

    return v0
.end method

.method public setColorStr(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->colorStr:Ljava/lang/String;

    return-void
.end method

.method public setSimilarity(F)V
    .locals 0

    .line 67
    iput p1, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->similarity:F

    return-void
.end method

.method public setX1(I)V
    .locals 0

    .line 27
    iput p1, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->x1:I

    return-void
.end method

.method public setX2(I)V
    .locals 0

    .line 43
    iput p1, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->x2:I

    return-void
.end method

.method public setY1(I)V
    .locals 0

    .line 35
    iput p1, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->y1:I

    return-void
.end method

.method public setY2(I)V
    .locals 0

    .line 51
    iput p1, p0, Lcom/framework/starlib/core/Request/GetColorNumRequest;->y2:I

    return-void
.end method
