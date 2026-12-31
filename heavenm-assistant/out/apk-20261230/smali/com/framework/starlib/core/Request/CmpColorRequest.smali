.class public Lcom/framework/starlib/core/Request/CmpColorRequest;
.super Lcom/framework/starlib/core/Request/BaseRequest;
.source "CmpColorRequest.java"


# instance fields
.field private colorStr:Ljava/lang/String;

.field private similarity:F

.field private x:I

.field private y:I


# direct methods
.method public constructor <init>(IIILjava/lang/String;F)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lcom/framework/starlib/core/Request/BaseRequest;-><init>(I)V

    .line 12
    iput p2, p0, Lcom/framework/starlib/core/Request/CmpColorRequest;->x:I

    .line 13
    iput p3, p0, Lcom/framework/starlib/core/Request/CmpColorRequest;->y:I

    .line 14
    iput-object p4, p0, Lcom/framework/starlib/core/Request/CmpColorRequest;->colorStr:Ljava/lang/String;

    .line 15
    iput p5, p0, Lcom/framework/starlib/core/Request/CmpColorRequest;->similarity:F

    return-void
.end method


# virtual methods
.method public getColorStr()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/framework/starlib/core/Request/CmpColorRequest;->colorStr:Ljava/lang/String;

    return-object v0
.end method

.method public getSimilarity()F
    .locals 1

    .line 43
    iget v0, p0, Lcom/framework/starlib/core/Request/CmpColorRequest;->similarity:F

    return v0
.end method

.method public getX()I
    .locals 1

    .line 19
    iget v0, p0, Lcom/framework/starlib/core/Request/CmpColorRequest;->x:I

    return v0
.end method

.method public getY()I
    .locals 1

    .line 27
    iget v0, p0, Lcom/framework/starlib/core/Request/CmpColorRequest;->y:I

    return v0
.end method

.method public setColorStr(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/framework/starlib/core/Request/CmpColorRequest;->colorStr:Ljava/lang/String;

    return-void
.end method

.method public setSimilarity(F)V
    .locals 0

    .line 47
    iput p1, p0, Lcom/framework/starlib/core/Request/CmpColorRequest;->similarity:F

    return-void
.end method

.method public setX(I)V
    .locals 0

    .line 23
    iput p1, p0, Lcom/framework/starlib/core/Request/CmpColorRequest;->x:I

    return-void
.end method

.method public setY(I)V
    .locals 0

    .line 31
    iput p1, p0, Lcom/framework/starlib/core/Request/CmpColorRequest;->y:I

    return-void
.end method
