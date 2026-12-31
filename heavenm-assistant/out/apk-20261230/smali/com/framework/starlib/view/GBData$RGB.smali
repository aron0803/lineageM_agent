.class public Lcom/framework/starlib/view/GBData$RGB;
.super Ljava/lang/Object;
.source "GBData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/GBData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RGB"
.end annotation


# instance fields
.field B:I

.field G:I

.field R:I

.field final synthetic this$0:Lcom/framework/starlib/view/GBData;


# direct methods
.method public constructor <init>(Lcom/framework/starlib/view/GBData;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/framework/starlib/view/GBData$RGB;->this$0:Lcom/framework/starlib/view/GBData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
