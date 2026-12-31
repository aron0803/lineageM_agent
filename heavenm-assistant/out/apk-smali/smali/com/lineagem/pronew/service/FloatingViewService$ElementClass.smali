.class public Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;
.super Ljava/lang/Object;
.source "FloatingViewService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ElementClass"
.end annotation


# instance fields
.field public Name:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Name"
    .end annotation
.end field

.field public Type:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Type"
    .end annotation
.end field

.field public Value:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Value"
    .end annotation
.end field

.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method public constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 251
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    .line 252
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Name:Ljava/lang/String;

    .line 254
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Type:Ljava/lang/String;

    .line 256
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$ElementClass;->Value:Ljava/lang/String;

    return-void
.end method
