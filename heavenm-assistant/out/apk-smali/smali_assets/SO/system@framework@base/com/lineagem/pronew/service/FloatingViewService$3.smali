.class Lcom/lineagem/pronew/service/FloatingViewService$3;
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

    .line 552
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$3;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 554
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$3;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget p1, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NeedUseCombineSkill1:I

    if-nez p1, :cond_0

    .line 555
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$3;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->ShowCombineSkillStart1()V

    .line 556
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$3;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v0, 0x1

    iput v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NeedUseCombineSkill1:I

    goto :goto_0

    .line 558
    :cond_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$3;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-virtual {p1}, Lcom/lineagem/pronew/service/FloatingViewService;->ShowCombineSkillStop1()V

    .line 559
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$3;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 v0, 0x0

    iput v0, p1, Lcom/lineagem/pronew/service/FloatingViewService;->NeedUseCombineSkill1:I

    :goto_0
    return-void
.end method
