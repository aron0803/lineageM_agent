.class public Lcom/lineagem/pronew/script/DThreadClass$TeamClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TeamClass"
.end annotation


# instance fields
.field public DescID:I

.field public IsMe:I

.field public Map:Ljava/lang/String;

.field public Name:Ljava/lang/String;

.field public PlayerID:J

.field public RecvAttOpid:J

.field public buff:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lineagem/pronew/script/DThreadClass$BuffClass;",
            ">;"
        }
    .end annotation
.end field

.field public curhp:J

.field public id:I

.field public leader:I

.field public mapid:I

.field public maxhp:J

.field public obj:Ljava/lang/String;

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 242
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 257
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$TeamClass;->buff:Ljava/util/List;

    return-void
.end method
