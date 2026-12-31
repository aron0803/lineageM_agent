.class public Lcom/lineagem/pronew/script/DThreadClass$CoorClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CoorClass"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;II)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$CoorClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput p2, p0, Lcom/lineagem/pronew/script/DThreadClass$CoorClass;->x:I

    .line 43
    iput p3, p0, Lcom/lineagem/pronew/script/DThreadClass$CoorClass;->y:I

    return-void
.end method
