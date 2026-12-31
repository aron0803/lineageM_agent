.class public Lcom/framework/starlib/view/DThreadClass$MentalPointClass;
.super Ljava/lang/Object;
.source "DThreadClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/DThreadClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MentalPointClass"
.end annotation


# instance fields
.field public MaxMentalPoint:D

.field public MentalPointRatio:D

.field public NowMentalPoint:D

.field final synthetic this$0:Lcom/framework/starlib/view/DThreadClass;


# direct methods
.method public constructor <init>(Lcom/framework/starlib/view/DThreadClass;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/framework/starlib/view/DThreadClass$MentalPointClass;->this$0:Lcom/framework/starlib/view/DThreadClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
