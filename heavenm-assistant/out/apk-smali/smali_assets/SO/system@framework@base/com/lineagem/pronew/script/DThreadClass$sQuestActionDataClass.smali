.class public Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "sQuestActionDataClass"
.end annotation


# instance fields
.field public Column1:Ljava/lang/String;

.field public Column2:Ljava/lang/String;

.field public ID:I

.field public ItemID:I

.field public ItemName:Ljava/lang/String;

.field public MapID:I

.field public Name:Ljava/lang/String;

.field public NeedFindNPCTeleport:Z

.field public NpcName:Ljava/lang/String;

.field public Pos:Lorg/json/JSONArray;

.field public PosX:I

.field public PosY:I

.field public SpecialTag:Ljava/lang/String;

.field public TargetNpc:Ljava/lang/String;

.field public Type:Ljava/lang/String;

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 325
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    .line 327
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->SpecialTag:Ljava/lang/String;

    .line 328
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->Type:Ljava/lang/String;

    .line 330
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->Name:Ljava/lang/String;

    .line 331
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->ItemName:Ljava/lang/String;

    .line 332
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->Column1:Ljava/lang/String;

    .line 333
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->Column2:Ljava/lang/String;

    .line 336
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->NpcName:Ljava/lang/String;

    .line 338
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->TargetNpc:Ljava/lang/String;

    const/4 p1, 0x0

    .line 339
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->Pos:Lorg/json/JSONArray;

    const/4 p1, 0x0

    .line 340
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->PosX:I

    .line 341
    iput p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->PosY:I

    .line 342
    iput-boolean p1, p0, Lcom/lineagem/pronew/script/DThreadClass$sQuestActionDataClass;->NeedFindNPCTeleport:Z

    return-void
.end method
