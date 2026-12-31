.class Lcom/lineagem/pronew/service/FloatingViewService$2;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 539
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$2;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 541
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$2;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->mopingIconType:I

    if-nez p1, :cond_0

    .line 542
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$2;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->ShowMopingStart()V

    goto :goto_0

    .line 544
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$2;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->ShowMopingStop()V

    :goto_0
    return-void
.end method
