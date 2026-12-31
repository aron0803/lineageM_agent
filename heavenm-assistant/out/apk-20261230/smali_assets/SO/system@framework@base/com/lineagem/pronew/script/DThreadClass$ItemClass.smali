.class public Lcom/lineagem/pronew/script/DThreadClass$ItemClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ItemClass"
.end annotation


# instance fields
.field public BuffID:I

.field public BuffName:Ljava/lang/String;

.field public CanJobUse:I

.field public CategoryID:I

.field public GradeID:I

.field public HasBuff:I

.field public IsCool:I

.field public Name:Ljava/lang/String;

.field public descid:I

.field public dwqhlv:I

.field public dwszf:I

.field public equipinedx:I

.field public id:I

.field public inedx:I

.field public lock:I

.field public num:J

.field public obj:Ljava/lang/String;

.field public repair:I

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 2

    .line 51
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 52
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->id:I

    const-wide/16 v0, 0x0

    .line 53
    iput-wide v0, p0, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->num:J

    .line 54
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->descid:I

    .line 55
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwqhlv:I

    .line 56
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->dwszf:I

    .line 57
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->inedx:I

    .line 58
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->equipinedx:I

    .line 59
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->repair:I

    const-string v0, ""

    .line 60
    iput-object v0, p0, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->obj:Ljava/lang/String;

    .line 61
    iput-object v0, p0, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->Name:Ljava/lang/String;

    .line 62
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$ItemClass;->lock:I

    return-void
.end method
