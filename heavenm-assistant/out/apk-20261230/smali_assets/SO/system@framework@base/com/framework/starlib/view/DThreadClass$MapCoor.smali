.class public Lcom/framework/starlib/view/DThreadClass$MapCoor;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MapCoor"
.end annotation


# instance fields
.field public Map:Ljava/lang/String;

.field final synthetic this$0:Lcom/framework/starlib/view/DThreadClass;

.field public x:D

.field public y:D

.field public z:D


# direct methods
.method public constructor <init>(Lcom/framework/starlib/view/DThreadClass;Ljava/lang/String;DDD)V
    .locals 0

    .line 9
    iput-object p1, p0, Lcom/framework/starlib/view/DThreadClass$MapCoor;->this$0:Lcom/framework/starlib/view/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p2, p0, Lcom/framework/starlib/view/DThreadClass$MapCoor;->Map:Ljava/lang/String;

    .line 11
    iput-wide p3, p0, Lcom/framework/starlib/view/DThreadClass$MapCoor;->x:D

    .line 12
    iput-wide p5, p0, Lcom/framework/starlib/view/DThreadClass$MapCoor;->y:D

    .line 13
    iput-wide p7, p0, Lcom/framework/starlib/view/DThreadClass$MapCoor;->z:D

    return-void
.end method
