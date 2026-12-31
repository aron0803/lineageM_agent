.class public Lcom/lineagem/pronew/script/DThreadClass$MapCoor;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MapCoor"
.end annotation


# instance fields
.field public DescID:I

.field public MapName:Ljava/lang/String;

.field public TerritoryID:I

.field public mapid:I

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;ILjava/lang/String;II)V
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p3, p0, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->MapName:Ljava/lang/String;

    const/4 p1, 0x0

    .line 18
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->mapid:I

    .line 19
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->DescID:I

    .line 20
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->TerritoryID:I

    .line 22
    iput p4, p0, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->x:I

    .line 23
    iput p5, p0, Lcom/lineagem/pronew/script/DThreadClass$MapCoor;->y:I

    return-void
.end method
