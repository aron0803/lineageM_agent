.class public Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PlayerInfoClass"
.end annotation


# instance fields
.field public AttackMyMonsterSize:I

.field public CurSelectMonsterCurhp:I

.field public CurSelectMonsterMaxhp:I

.field public CurSelectMonstercalssid:J

.field public CurSelectMonsterid:J

.field public CurSelectMonsteridtype:I

.field public IsSelf:I

.field public IsVaild:Z

.field public MaxBagCount:I

.field public MyAttackstatus:I

.field public Name:Ljava/lang/String;

.field public RecvAttack:I

.field public RecvAttackNameByTeam:Ljava/lang/String;

.field public RecvAttackname:Ljava/lang/String;

.field public RecvMyAttackByTeam:I

.field public auto:I

.field public curhp:I

.field public curmp:I

.field public exp:D

.field public lv:I

.field public maxhp:I

.field public maxmp:I

.field public serviceIP:Ljava/lang/String;

.field public skillcd:I

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;

.field public zf:I


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    .line 92
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->Name:Ljava/lang/String;

    .line 94
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$PlayerInfoClass;->serviceIP:Ljava/lang/String;

    return-void
.end method
