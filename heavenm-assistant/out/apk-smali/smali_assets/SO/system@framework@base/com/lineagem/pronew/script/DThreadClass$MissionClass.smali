.class public Lcom/lineagem/pronew/script/DThreadClass$MissionClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MissionClass"
.end annotation


# instance fields
.field public id:I

.field public status:I

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;

.field public type:I


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$MissionClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
