.class public Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;
.super Ljava/lang/Object;
.source "FloatingViewService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DescriptionClass"
.end annotation


# instance fields
.field public Description:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Description"
    .end annotation
.end field

.field public ID:I
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Name"
    .end annotation
.end field

.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 270
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 272
    iput p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;->ID:I

    const-string p1, ""

    .line 274
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$DescriptionClass;->Description:Ljava/lang/String;

    return-void
.end method
