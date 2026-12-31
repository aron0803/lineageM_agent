.class public Lcom/framework/starlib/view/DThreadClass$TeamClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TeamClass"
.end annotation


# instance fields
.field public IsLeader:I

.field public IsMe:I

.field public Map:Ljava/lang/String;

.field public MaxHP:J

.field public Name:Ljava/lang/String;

.field public NowHP:J

.field public PlayerID:J

.field public id:I

.field final synthetic this$0:Lcom/framework/starlib/view/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/framework/starlib/view/DThreadClass;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/framework/starlib/view/DThreadClass$TeamClass;->this$0:Lcom/framework/starlib/view/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
