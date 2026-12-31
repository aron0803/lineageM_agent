.class public Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TargetHPInfoClass"
.end annotation


# instance fields
.field public CurSelectMonstercalssid:J

.field public DeductHP:I

.field public TargetHP:I

.field public TargetMaxHP:I

.field public TargetName:Ljava/lang/String;

.field public TargetType:I

.field public Targetid:J

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 371
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$TargetHPInfoClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
