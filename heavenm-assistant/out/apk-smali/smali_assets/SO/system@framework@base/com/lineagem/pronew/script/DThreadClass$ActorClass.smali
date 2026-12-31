.class public Lcom/lineagem/pronew/script/DThreadClass$ActorClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ActorClass"
.end annotation


# instance fields
.field public IsAtk:I

.field public MaxHP:J

.field public Name:Ljava/lang/String;

.field public NowHP:J

.field public RType:I

.field public id:I

.field public key:I

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;

.field public x:D

.field public y:D

.field public z:D


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 226
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$ActorClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
