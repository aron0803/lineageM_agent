.class public Lcom/framework/starlib/core/Request/CmpColorExRequest;
.super Lcom/framework/starlib/core/Request/BaseRequest;
.source "CmpColorExRequest.java"


# instance fields
.field private colorStr:Ljava/lang/String;

.field private similarity:F


# direct methods
.method public constructor <init>(ILjava/lang/String;F)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Lcom/framework/starlib/core/Request/BaseRequest;-><init>(I)V

    .line 10
    iput-object p2, p0, Lcom/framework/starlib/core/Request/CmpColorExRequest;->colorStr:Ljava/lang/String;

    .line 11
    iput p3, p0, Lcom/framework/starlib/core/Request/CmpColorExRequest;->similarity:F

    return-void
.end method


# virtual methods
.method public getColorStr()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/framework/starlib/core/Request/CmpColorExRequest;->colorStr:Ljava/lang/String;

    return-object v0
.end method

.method public getSimilarity()F
    .locals 1

    .line 23
    iget v0, p0, Lcom/framework/starlib/core/Request/CmpColorExRequest;->similarity:F

    return v0
.end method

.method public setColorStr(Ljava/lang/String;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/framework/starlib/core/Request/CmpColorExRequest;->colorStr:Ljava/lang/String;

    return-void
.end method

.method public setSimilarity(F)V
    .locals 0

    .line 27
    iput p1, p0, Lcom/framework/starlib/core/Request/CmpColorExRequest;->similarity:F

    return-void
.end method
