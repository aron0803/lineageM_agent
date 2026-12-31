.class public Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ChooseMonsterInfoClass"
.end annotation


# instance fields
.field public GameChooseMonsterInfoOpid:I

.field public GameChooseMonsterTime:I

.field public LastChooseMonsterInfoName:Ljava/lang/String;

.field public LastChooseMonsterInfoOpid:I

.field public LastChooseMonsterInfox:I

.field public LastChooseMonsterInfoy:I

.field public LastChooseMonsterTime:I

.field public LastFilterSwitch:I

.field public LastFoundpriority:I

.field public LastReactAttackMeFirstSwitch:I

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$ChooseMonsterInfoClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
