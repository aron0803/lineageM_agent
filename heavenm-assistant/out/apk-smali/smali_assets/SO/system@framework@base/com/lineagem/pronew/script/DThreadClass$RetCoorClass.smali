.class public Lcom/lineagem/pronew/script/DThreadClass$RetCoorClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RetCoorClass"
.end annotation


# instance fields
.field public Ret:Z

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 268
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$RetCoorClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 269
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$RetCoorClass;->x:I

    .line 270
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$RetCoorClass;->y:I

    .line 271
    iput-boolean p1, p0, Lcom/lineagem/pronew/script/DThreadClass$RetCoorClass;->Ret:Z

    return-void
.end method
