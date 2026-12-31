.class Lcom/lineagem/pronew/service/FloatingViewService$6$1;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService$6;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lineagem/pronew/service/FloatingViewService$6;

.field final synthetic val$mWM:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService$6;Landroid/view/WindowManager;)V
    .locals 0

    .line 1198
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6$1;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$6;

    iput-object p2, p0, Lcom/lineagem/pronew/service/FloatingViewService$6$1;->val$mWM:Landroid/view/WindowManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1200
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6$1;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$6;

    iget-object p1, p1, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$6$1;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$6;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_TimeSet:Landroid/view/View;

    iget-object v1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6$1;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$6;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, v1, Lcom/lineagem/pronew/service/FloatingViewService;->NowShowingViewJson:Landroid/widget/EditText;

    invoke-virtual {p1, v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService;->SavePopUpSettingJson(Landroid/view/View;Landroid/widget/EditText;)Ljava/lang/String;

    .line 1201
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$6$1;->val$mWM:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/lineagem/pronew/service/FloatingViewService$6$1;->this$1:Lcom/lineagem/pronew/service/FloatingViewService$6;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService$6;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v0, v0, Lcom/lineagem/pronew/service/FloatingViewService;->Page_TimeSet:Landroid/view/View;

    invoke-interface {p1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    return-void
.end method
