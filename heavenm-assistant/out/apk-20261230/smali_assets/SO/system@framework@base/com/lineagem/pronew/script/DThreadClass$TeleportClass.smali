.class public Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/script/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TeleportClass"
.end annotation


# instance fields
.field public Name:Ljava/lang/String;

.field public TeleportID:I

.field public id:I

.field public isAllow:I

.field final synthetic this$0:Lcom/lineagem/pronew/script/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/script/DThreadClass;)V
    .locals 0

    .line 219
    iput-object p1, p0, Lcom/lineagem/pronew/script/DThreadClass$TeleportClass;->this$0:Lcom/lineagem/pronew/script/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
