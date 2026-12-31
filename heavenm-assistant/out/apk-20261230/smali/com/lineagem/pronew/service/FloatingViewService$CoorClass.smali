.class public Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;
.super Ljava/lang/Object;
.source "FloatingViewService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CoorClass"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;II)V
    .locals 0

    .line 261
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 262
    iput p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->x:I

    .line 263
    iput p3, p0, Lcom/lineagem/pronew/service/FloatingViewService$CoorClass;->y:I

    return-void
.end method
