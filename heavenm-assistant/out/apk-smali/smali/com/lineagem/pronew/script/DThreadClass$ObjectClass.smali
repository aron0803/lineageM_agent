.class public Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ObjectClass"
.end annotation


# instance fields
.field public ServerName:Ljava/lang/String;

.field public WorldNo:I

.field public binid:J

.field public dwopenid:Ljava/lang/String;

.field public gildname:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public npcid:J

.field public obj:Ljava/lang/String;

.field public palyerid:J

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;

.field public type:I

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 194
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$ObjectClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
