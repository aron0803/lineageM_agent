.class public Lcom/lineagem/pronew/script/DThreadClass$SkillClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SkillClass"
.end annotation


# instance fields
.field public IsLearned:I

.field public Name:Ljava/lang/String;

.field public Switch:I

.field public id:I

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;

.field public type:I


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$SkillClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
